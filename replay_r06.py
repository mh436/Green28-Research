"""Rebuild the archived degree-21 result from a Windows x64 release checkout."""
import argparse
from hashlib import sha256
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
BASE = "de51ed1e6f27ccba2ecca66b8fd4416e82176f73"
MANIFEST = "e282dd87a8db62204029e6bab8db70d45670527017bc4f428b585c8584ab7e27"
RECORDS = ("coverage.json", "final-theorems.txt", "pilot.txt", "r06-axioms.txt")
MATHLIB_INPUTS = ("Mathlib/Algebra/Polynomial/Div.lean", "Mathlib/Algebra/Polynomial/Reverse.lean",
                  "Mathlib/Data/Real/Basic.lean", "Mathlib/Order/Interval/Finset/Nat.lean",
                  "Mathlib/Tactic/Linarith.lean")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def git(root, *args):
    return subprocess.check_output(["git", "--no-optional-locks", "-C", str(root), *args],
                                   encoding="utf8").strip()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--lean", type=Path, help="path to the official Lean 4.12.0 executable")
    ap.add_argument("--packages", type=Path, help="existing pinned Lake packages with their compiled Mathlib cache")
    ap.add_argument("--jobs", type=int, choices=range(1, 9), default=3)
    args = ap.parse_args()
    if sys.platform != "win32" or sys.version_info < (3, 11):
        ap.error("Use Windows x64 and Python 3.11 or newer for the archived byte-level audit")
    manifest = ROOT / "R05/logs/SHA256SUMS.txt"
    if digest(manifest) != MANIFEST:
        raise ValueError("R05 manifest mismatch")
    old = manifest.read_text(encoding="utf8").splitlines()
    for line in old:
        expected, name = line.split("  ", 1)
        if digest(ROOT / "R05" / name) != expected:
            raise ValueError("R05 input mismatch: " + name)
    cache = ROOT / ".replay"
    cache.mkdir(exist_ok=True)
    baseline = cache / "baseline"
    if not baseline.exists():
        subprocess.run(["git", "clone", "--local", "--no-hardlinks", "--no-checkout",
                        str(ROOT), str(baseline)], check=True)
        git(baseline, "switch", "--detach", BASE)
    if git(baseline, "rev-parse", "HEAD") != BASE or git(baseline, "status", "--porcelain", "--untracked-files=no"):
        raise ValueError("Expected an unmodified R04 baseline in .replay/baseline")
    project = baseline / "lean"
    if args.lean:
        lean = args.lean.resolve()
    else:
        found = shutil.which("lean")
        if not found:
            ap.error("Install the pinned toolchain, put its bin on PATH, or supply --lean")
        prefix = subprocess.check_output([found, "--print-prefix"], cwd=project, encoding="utf8").strip()
        lean = Path(prefix) / "bin/lean.exe"
    version = subprocess.check_output([str(lean), "--version"], encoding="utf8").strip()
    if "version 4.12.0, x86_64-w64-windows-gnu, commit dc2533473114" not in version:
        raise ValueError(version)
    if args.packages:
        packages = args.packages.resolve()
    else:
        env = os.environ.copy()
        env["PATH"] = str(lean.parent) + os.pathsep + env["PATH"]
        subprocess.run([str(lean.with_name("lake.exe")), "exe", "cache", "get", *MATHLIB_INPUTS],
                       cwd=project, env=env, check=True)
        packages = project / ".lake/packages"
    run = Path(tempfile.mkdtemp(dir=cache, prefix="rebuild-"))
    for folder in ("lean", "scripts", "audit"):
        shutil.copytree(ROOT / "R06" / folder, run / folder, ignore=shutil.ignore_patterns("__pycache__"))
    subprocess.run([sys.executable, "-B", str(run / "scripts/verify.py"), "--baseline", str(baseline),
                    "--r05", str(ROOT / "R05"), "--packages", str(packages), "--lean", str(lean),
                    "--jobs", str(args.jobs)], check=True)
    expected_sources = {p.name for p in (ROOT / "R06/generated").glob("*.lean")}
    if len(expected_sources) != 112 or expected_sources != {p.name for p in (run / "generated").glob("*.lean")}:
        raise ValueError("Wrong set of generated proof sources")
    for name in sorted(expected_sources):
        if digest(ROOT / "R06/generated" / name) != digest(run / "generated" / name):
            raise ValueError("Changed regenerated proof: " + name)
    for name in RECORDS:
        if digest(ROOT / "R06/logs" / name) != digest(run / "logs" / name):
            raise ValueError("Changed audit output: " + name)
    def modules(path):
        return sorted(x for x in path.read_text(encoding="utf8").splitlines() if x.startswith("Compiled "))
    built = modules(run / "logs/build.txt")
    if len(built) != 161 or built != modules(ROOT / "R06/logs/build.txt"):
        raise ValueError("Changed project module inventory")
    (objects,) = (run / ".build").glob("clean-*/objects")
    result = {"baseline": BASE, "r05_manifest_sha256": MANIFEST, "r05_files_verified": len(old),
              "r05_build_crlf": (ROOT/"R05/logs/build.txt").read_bytes().count(b"\r\n"),
              "new_project_object_directory": str(objects.relative_to(ROOT).as_posix()), "modules": len(built),
              "compared_generated_sources": len(expected_sources), "audit_sha256": {s: digest(run/"logs"/s) for s in RECORDS}}
    (cache / "verified.json").write_text(json.dumps(result, indent=2)+"\n", encoding="utf8", newline="\n")
    print(json.dumps(result, indent=2), flush=True)


if __name__ == "__main__":
    main()
