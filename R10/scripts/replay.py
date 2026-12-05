"""Check the frozen evidence, or explicitly rebuild the fourteen gap cases in Lean."""
import argparse
from graphlib import TopologicalSorter
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
from generate import APPENDIX, CERT, PIN, ROOT, WITNESS, generate, write
from lean_guard import VerificationBusy, compiler_binary, run_compiler, slot
from package import inputs, manifest as manifest_bytes

AXIOMS = re.compile(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$", re.M)
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
FORBIDDEN = re.compile(r"\b(sorry|sorryAx|admit|axiom|unsafe|ofReduceBool|native_decide|run_cmd|implemented_by|extern)\b")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def git(base, *args):
    return subprocess.check_output(["git", "--no-optional-locks", "-C", str(base), *args])


def check_pinned_file(base, path):
    rel = path.relative_to(base).as_posix()
    raw = git(base, "show", PIN + ":" + rel)
    if raw.replace(b"\r\n", b"\n") != path.read_bytes().replace(b"\r\n", b"\n"):
        raise ValueError(f"Source differs from the pinned Git object: {rel}")


def sources(base, generated):
    roots = [(base / "lean", "baseline")]
    roots += [(base / sub, "baseline") for sub in (
        "R02/lean", "R03/lean", "R04/lean", "R05/review", "R05/lean",
        "R06/lean", "R06/generated", "R08/review", "R08/lean", "R09/lean")]
    roots += [(ROOT / "review", "review"), (ROOT / "lean", "r10"), (generated, "generated")]
    table = {}
    for root, origin in roots:
        paths = list(root.glob("*.lean"))
        if root == base / "lean":
            paths.extend(root.glob("Green28/*.lean"))
        for path in paths:
            name = ".".join(path.relative_to(root).with_suffix("").parts)
            if origin == "baseline" and name in {"Audit", "AuditAll"}:
                continue
            if name in table:
                raise ValueError(f"Ambiguous module name {name}")
            table[name] = (root, path, origin)
    return table


def closure(table, root):
    deps = {}
    def visit(name):
        if name in deps:
            return
        source = table[name][1].read_text(encoding="utf-8-sig")
        imports = {mod for row in re.findall(r"^import\s+([^\n]+)", source, re.M)
                   for mod in row.partition("--")[0].split() if mod in table}
        deps[name] = imports
        for mod in imports:
            visit(mod)
    visit(root)
    return deps


def checked_axioms(raw, expected):
    rows = AXIOMS.findall(raw)
    if [name for name, _ in rows] != expected or len(set(expected)) != len(expected):
        raise ValueError("Missing, duplicate or displaced axiom query")
    for name, ax in rows:
        if ax and not set(ax.split(", ")) <= ALLOWED:
            raise ValueError(f"Unexpected transitive axioms for {name}: {ax}")
    return rows


def exercise_controls(invoke):
    witness = (ROOT / "checks/Witness.lean").read_text(encoding="utf-8")
    mutation = "= false := rfl"
    if witness.count(mutation) != 1:
        raise ValueError("Expected one corrupted-table test")
    positive_rc, output = invoke("--stdin", stdin=witness)
    if output.strip():
        raise ValueError(output)
    bad_rc, error = invoke("--stdin", stdin=witness.replace(mutation, "= true := rfl"), check=False)
    if not bad_rc or "error:" not in error or "rfl" not in error:
        raise ValueError("The deliberately corrupted witness was not rejected as expected")
    _, window = invoke("--stdin", stdin=(ROOT / "checks/ZeroWindow.lean").read_text(encoding="utf-8"))
    checked_axioms(window, ["Green28R10Checks.zero_start_example"])
    negative = (f"Kernel proved the mutated table evaluates to false (exit {positive_rc}).\n"
                f"Kernel rejected the claim that it evaluates to true (exit {bad_rc}).\n" + error)
    return positive_rc, bad_rc, negative, window


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--rebuild", action="store_true", help="Start a clean Lean build. The default checks archived evidence.")
    cli.add_argument("--baseline", type=Path, default=ROOT.parent,
                     help="R09 checkout, or a descendant containing its unchanged proof sources")
    cli.add_argument("--lean", type=Path, default=shutil.which("lean"), help="Pinned Lean 4.12.0 executable")
    cli.add_argument("--packages", type=Path, help="Directory of the pinned Lake package checkouts and objects")
    cli.add_argument("--jobs", type=int, default=1, choices=[1], help="One compiler per verification machine")
    args = cli.parse_args()
    if not args.rebuild:
        check_archived_records()
        return
    if args.lean is None:
        cli.error("Place Lean 4.12.0 on PATH or supply --lean")
    try:
        with slot() as reserve:
            replay(args, reserve)
    except (VerificationBusy, OSError) as err:
        cli.exit(1, str(err) + "\n")


def check_archived_records():
    files = inputs()
    if manifest_bytes(files) != (ROOT / "SHA256SUMS").read_bytes():
        raise ValueError("Archive file set or SHA-256 values differ from the release manifest.")
    expected = re.findall(r"^#print axioms (\S+)$", files["lean/AuditR10.lean"].decode("utf-8"), re.M)
    audit = files["logs/audit.txt"].decode("utf-8")
    rows = checked_axioms(audit, expected)
    saved = files["logs/axioms.txt"].decode("utf-8").splitlines()
    if saved != [line for line in audit.splitlines() if AXIOMS.fullmatch(line)]:
        raise ValueError("Archived axiom records differ from the audit transcript.")
    print(f"Checked {len(files)} archive entries and {len(rows)} recorded axiom queries. No compiler started.")


def replay(args, reserve):
    base = args.baseline.resolve()
    packages = (args.packages or base / "lean/.lake/packages").resolve()
    lean = compiler_binary(args.lean)
    manifest = base / "lean/lake-manifest.json"
    for name in ("certificate_data", "resolution_proofs", "leaf_proofs"):
        check_pinned_file(base, base / ("R06/scripts/" + name + ".py"))
    check_pinned_file(base, base / "R02/repro/finite_encoding.py")
    check_pinned_file(base, manifest)
    if digest(ROOT / "review/FourthGapCompression.lean") != APPENDIX:
        raise ValueError("Review appendix differs")
    tmp = ROOT / ".build"
    tmp.mkdir(exist_ok=True)
    run = Path(tempfile.mkdtemp(prefix="clean-", dir=tmp))
    objects = run / "objects"
    objects.mkdir()
    generated = run / "generated"
    rows = generate(base, generated)
    if sorted(x.name for x in generated.glob("*.lean")) != sorted(x.name for x in (ROOT / "generated").glob("*.lean")):
        raise ValueError("Generated source inventory differs")
    for src in generated.glob("*.lean"):
        if src.read_bytes() != (ROOT / "generated" / src.name).read_bytes():
            raise ValueError(f"Regeneration differs at {src.name}")
    pkg_record = {}
    libs = []
    for pkg in json.loads(manifest.read_bytes())["packages"]:
        folder = packages / pkg["name"]
        if git(folder, "rev-parse", "HEAD").decode().strip() != pkg["rev"]:
            raise ValueError("Dependency revision differs: " + pkg["name"])
        pkg_record[pkg["name"]] = pkg["rev"]
        lib = folder / ".lake/build/lib"
        if lib.is_dir():
            libs.append(lib)
    if not (packages / "mathlib/.lake/build/lib/Mathlib").is_dir():
        raise ValueError("Pinned Mathlib objects missing")
    env = os.environ.copy()
    env.pop("LEAN_SRC_PATH", None)
    env.pop("LEAN_SYSROOT", None)
    env.update(LEAN_PATH=os.pathsep.join(map(str, [objects, *libs])),
               LLVM_PROFILE_FILE=str(run / "profile-%p.profraw"))
    def invoke(*args, stdin=None, check=True):
        rc, output = run_compiler([str(lean), *map(str, args)], reserve, cwd=run, env=env, source=stdin)
        if check and rc:
            raise RuntimeError(f"Lean exited with code {rc}.\n{output}")
        return rc, output
    _, version = invoke("--version")
    version = version.strip()
    if "version 4.12.0," not in version or "dc2533473114" not in version:
        raise ValueError(version)
    table = sources(base, generated)
    graph = closure(table, "AuditR10")
    inventory = []
    for name in sorted(graph):
        folder, path, origin = table[name]
        source = path.read_text(encoding="utf-8-sig")
        if FORBIDDEN.search(source):
            raise ValueError("Unapproved declaration or computation: " + name)
        if origin == "baseline":
            check_pinned_file(base, path)
            label = path.relative_to(base).as_posix()
        else:
            label = ("generated/" + path.name) if origin == "generated" else path.relative_to(ROOT).as_posix()
        inventory.append(dict(module=name, source=label, origin=origin, sha256=digest(path)))
    def compile_module(name):
        folder, path, _ = table[name]
        dest = objects.joinpath(*name.split(".")).with_suffix(".olean")
        dest.parent.mkdir(parents=True, exist_ok=True)
        code, output = invoke("--root", folder, "-o", dest, path)
        if "warning:" in output or "error:" in output:
            raise RuntimeError(f"{name}\n{output}")
        for _, used in AXIOMS.findall(output):
            if used and not set(used.split(", ")) <= ALLOWED:
                raise ValueError(f"Unexpected transitive axioms in {name}: {used}")
        return output
    outputs = {}
    print(version, flush=True)
    print(f"Fresh project objects; {len(graph)} modules; {len(rows)} new degree splits.", flush=True)
    for name in TopologicalSorter(graph).static_order():
        outputs[name] = compile_module(name)
        print(f"{len(outputs)}/{len(graph)} {name}", flush=True)
    audit = outputs["AuditR10"]
    for source in inventory:
        if digest(table[source["module"]][1]) != source["sha256"]:
            raise ValueError("Source changed during the build: " + source["source"])
    expected = re.findall(r"^#print axioms (\S+)$", table["AuditR10"][1].read_text(encoding="utf-8"), re.M)
    checked_axioms(audit, expected)
    positive_rc, bad_rc, negative, window_report = exercise_controls(invoke)
    logs = ROOT / "logs"
    logs.mkdir(exist_ok=True)
    write(logs / "high-window.txt", window_report)
    write(logs / "audit.txt", audit)
    write(logs / "axioms.txt", "\n".join(line for line in audit.splitlines() if AXIOMS.fullmatch(line)) + "\n")
    write(logs / "negative-control.txt", negative)
    write(logs / "build.txt", version + "\n" + "\n".join(f"[{n}] exit 0\n{outputs[n].rstrip()}" for n in sorted(outputs)) + "\n")
    report = dict(baseline=PIN, lean=version, packages=pkg_record, appendix_sha256=APPENDIX,
                  witness_sha256=WITNESS, original_certificate_sha256=CERT, empty_project_objects=True,
                  modules=len(graph), axiom_queries=len(expected), pairs=len(rows),
                  rup_additions=sum(r["rup_additions"] for r in rows), profiles=sum(r["profiles"] for r in rows),
                  negative_control={"good_exit":positive_rc,"mutated_exit":bad_rc}, sources=inventory)
    if report["rup_additions"] != 10461 or report["profiles"] != 130 or len(rows) != 14:
        raise ValueError("Unexpected certificate totals")
    write(logs / "verification.json", json.dumps(report, indent=2) + "\n")
    write(logs / "coverage.json", json.dumps(rows, indent=2) + "\n")
    print(f"Checked {len(graph)} modules, {len(expected)} axiom queries, 14 splits and 130 witnesses.", flush=True)


if __name__ == "__main__":
    main()
