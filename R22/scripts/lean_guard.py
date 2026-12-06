"""Serialize Green28 compiler invocations across checkouts. Windows builds also have a hard commit limit."""
from contextlib import contextmanager
import os
from pathlib import Path
import shutil
import subprocess
import sys

GIB = 1024 ** 3
MAX_COMMIT = 12 * GIB


class VerificationBusy(RuntimeError):
    """A compiler is active or the machine has insufficient headroom."""


def memory_budget(total, free, commit_free):
    # The larger Windows job is available only while both memory pools can spare 16 GiB.
    if total >= 48 * GIB and min(free, commit_free) >= MAX_COMMIT + 16 * GIB:
        return MAX_COMMIT, 16 * GIB
    reserve = min(8 * GIB, total // 4)
    budget = min(8 * GIB, free - reserve, commit_free - reserve)
    if budget < 512 * 1024 ** 2:
        raise VerificationBusy("Insufficient physical memory or system commit headroom for verification.")
    return budget, reserve


if os.name == "nt":
    import ctypes as C
    from ctypes import wintypes as W

    kernel = C.WinDLL("kernel32", use_last_error=True)
    psapi = C.WinDLL("psapi", use_last_error=True)
    size_t = C.c_size_t

    def winfun(dll, name, result, *args):
        fn = getattr(dll, name)
        fn.restype, fn.argtypes = result, args
        return fn

    class Performance(C.Structure):
        _fields_ = [("cb", W.DWORD)] + [(k, size_t) for k in (
            "CommitTotal", "CommitLimit", "CommitPeak", "PhysicalTotal", "PhysicalAvailable",
            "SystemCache", "KernelTotal", "KernelPaged", "KernelNonpaged", "PageSize"
        )] + [(k, W.DWORD) for k in ("HandleCount", "ProcessCount", "ThreadCount")]

    class ProcessEntry(C.Structure):
        _fields_ = [
            ("dwSize", W.DWORD), ("cntUsage", W.DWORD), ("pid", W.DWORD),
            ("th32DefaultHeapID", size_t), ("th32ModuleID", W.DWORD), ("cntThreads", W.DWORD),
            ("parent", W.DWORD), ("pcPriClassBase", W.LONG), ("dwFlags", W.DWORD),
            ("exe", W.WCHAR * 260),
        ]

    class BasicLimits(C.Structure):
        _fields_ = [
            ("PerProcessUserTimeLimit", C.c_int64), ("PerJobUserTimeLimit", C.c_int64),
            ("LimitFlags", W.DWORD), ("MinimumWorkingSetSize", size_t), ("MaximumWorkingSetSize", size_t),
            ("ActiveProcessLimit", W.DWORD), ("Affinity", size_t), ("PriorityClass", W.DWORD),
            ("SchedulingClass", W.DWORD),
        ]

    class ExtendedLimits(C.Structure):
        _fields_ = [("BasicLimitInformation", BasicLimits), ("IoInfo", C.c_uint64 * 6)] + [
            (k, size_t) for k in ("ProcessMemoryLimit", "JobMemoryLimit", "PeakProcessMemoryUsed", "PeakJobMemoryUsed")
        ]

    make_mutex = winfun(kernel, "CreateMutexW", W.HANDLE, C.c_void_p, W.BOOL, W.LPCWSTR)
    wait_mutex = winfun(kernel, "WaitForSingleObject", W.DWORD, W.HANDLE, W.DWORD)
    release_mutex = winfun(kernel, "ReleaseMutex", W.BOOL, W.HANDLE)
    close = winfun(kernel, "CloseHandle", W.BOOL, W.HANDLE)
    make_job = winfun(kernel, "CreateJobObjectW", W.HANDLE, C.c_void_p, W.LPCWSTR)
    set_job = winfun(kernel, "SetInformationJobObject", W.BOOL, W.HANDLE, C.c_int, C.c_void_p, W.DWORD)
    assign_job = winfun(kernel, "AssignProcessToJobObject", W.BOOL, W.HANDLE, W.HANDLE)
    current_process = winfun(kernel, "GetCurrentProcess", W.HANDLE)
    perf_info = winfun(psapi, "GetPerformanceInfo", W.BOOL, C.POINTER(Performance), W.DWORD)
    snapshot = winfun(kernel, "CreateToolhelp32Snapshot", W.HANDLE, W.DWORD, W.DWORD)
    first = winfun(kernel, "Process32FirstW", W.BOOL, W.HANDLE, C.POINTER(ProcessEntry))
    following = winfun(kernel, "Process32NextW", W.BOOL, W.HANDLE, C.POINTER(ProcessEntry))

    def require(value):
        if not value:
            raise C.WinError(C.get_last_error())
        return value

    def system_memory():
        info = Performance()
        info.cb = C.sizeof(info)
        require(perf_info(C.byref(info), info.cb))
        page = info.PageSize
        return info.PhysicalTotal * page, info.PhysicalAvailable * page, (info.CommitLimit - info.CommitTotal) * page

    def compiler_pids():
        handle = snapshot(2, 0)  # TH32CS_SNAPPROCESS
        if handle == W.HANDLE(-1).value:
            raise C.WinError(C.get_last_error())
        active = set()
        try:
            entry = ProcessEntry()
            entry.dwSize = C.sizeof(entry)
            require(first(handle, C.byref(entry)))
            while True:
                if entry.exe.casefold() == "lean.exe":
                    active.add(entry.pid)
                if not following(handle, C.byref(entry)):
                    if C.get_last_error() != 18:  # ERROR_NO_MORE_FILES
                        raise C.WinError(C.get_last_error())
                    break
        finally:
            close(handle)
        return active

    @contextmanager
    def slot():
        mutex = require(make_mutex(None, False, r"Global\Green28.LeanVerification.v1"))
        try:
            status = wait_mutex(mutex, 0)
            if status == 258:  # WAIT_TIMEOUT
                raise VerificationBusy("Another Green28 verification owns the machine slot.")
            if status not in (0, 128):  # Acquired, including after an abandoned owner.
                raise C.WinError(C.get_last_error())
            try:
                ensure_idle()
                cap, reserve = memory_budget(*system_memory())
                job = require(make_job(None, None))
                try:
                    limits = ExtendedLimits()
                    limits.BasicLimitInformation.LimitFlags = 0x200  # JOB_OBJECT_LIMIT_JOB_MEMORY
                    limits.JobMemoryLimit = cap
                    require(set_job(job, 9, C.byref(limits), C.sizeof(limits)))
                    # Bind this CLI before it starts any helpers. Descendants inherit its commit ceiling.
                    require(assign_job(job, current_process()))
                    yield reserve
                finally:
                    close(job)
            finally:
                release_mutex(mutex)
        finally:
            close(mutex)

else:
    import fcntl

    def compiler_pids():
        listing = subprocess.check_output(["ps", "-A", "-o", "pid=", "-o", "comm="], text=True)
        rows = (line.strip().split(None, 1) for line in listing.splitlines())
        return {int(pid) for pid, command in rows if Path(command).name == "lean"}

    @contextmanager
    def slot():
        path = Path("/tmp") / f"green28-lean-verification-{os.getuid()}.lock"
        fd = os.open(path, os.O_CREAT | os.O_RDWR | os.O_NOFOLLOW, 0o600)
        try:
            try:
                fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError as err:
                raise VerificationBusy("Another Green28 verification owns the user slot.") from err
            ensure_idle()
            yield None
        finally:
            os.close(fd)


def ensure_idle(own_pid=None):
    others = compiler_pids() - {own_pid}
    if others:
        raise VerificationBusy("Another Lean process is active (PID " + ", ".join(map(str, sorted(others))) + ").")


def check_headroom(reserve):
    if reserve is not None:
        _, physical, commit = system_memory()
        if min(physical, commit) < reserve:
            raise VerificationBusy("System memory reserve reached. Verification stopped.")


def compiler_binary(binary):
    """Resolve an Elan proxy without starting the proxy and a second compiler process."""
    resolved = shutil.which(str(binary))
    lean = Path(resolved or binary).resolve(strict=True)
    elan = lean.with_name("elan.exe" if os.name == "nt" else "elan")
    if elan.is_file():
        variables = dict(os.environ, ELAN_TOOLCHAIN="leanprover/lean4:v4.12.0")
        actual = subprocess.check_output([str(elan), "which", "lean"], env=variables, text=True, timeout=30)
        target = Path(actual.strip()).resolve(strict=True)
        if target == lean:
            raise ValueError("Supply the Lean 4.12.0 toolchain binary directly.")
        return target
    return lean


def run_compiler(command, reserve, *, cwd=None, env=None, source=None):
    """Run one compiler under an acquired slot. Terminate only this child on interruption or memory pressure."""
    ensure_idle()
    check_headroom(reserve)
    variables = dict(os.environ if env is None else env, LEAN_NUM_THREADS="1")
    with subprocess.Popen(command, cwd=cwd, env=variables, encoding="utf-8",
                          stdin=None if source is None else subprocess.PIPE,
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT) as child:
        try:
            while True:
                try:
                    output, _ = child.communicate(input=source, timeout=1)
                    return child.returncode, output
                except subprocess.TimeoutExpired:
                    source = None  # communicate has already accepted the input.
                    ensure_idle(child.pid)
                    check_headroom(reserve)
        finally:
            if child.poll() is None:
                child.kill()
                child.communicate()


if __name__ == "__main__":
    if len(sys.argv) < 2 or Path(sys.argv[1]).name.casefold() not in {"lean", "lean.exe"}:
        sys.exit("Usage: python lean_guard.py PATH_TO_LEAN [compiler arguments]")
    try:
        with slot() as reserve:
            rc, output = run_compiler([str(compiler_binary(sys.argv[1])), *sys.argv[2:]], reserve)
            sys.stdout.write(output)
            sys.exit(rc)
    except (VerificationBusy, OSError) as err:
        sys.exit(str(err))
