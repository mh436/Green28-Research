"""Rebuild all project modules in an empty directory and check every archived axiom query."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[2]
R01 = ROOT / "lean"
R02 = ROOT / "R02" / "lean"
R03 = ROOT / "R03" / "lean"
LAYERS = [
    (R01, ["Green28.CoefficientWindows", "Green28.FiniteSupports", "Green28.RealWindows",
           "Green28.Fairness", "Green28.SmallDegree", "Green28.TwoBlocks", "Green28.Corollaries", "Green28"]),
    (R02, ["Green28R02"]),
    (R03, ["ProofBase", "ProofPrefix", "ProofReverse", "Overlap", "ProofEither", "ProofTransfer",
           "Unequal", "UnequalClosed", "Witness143"]),
]
AUDITS = [R01 / "Audit.lean", R02 / "Audit.lean", R03 / "ProofAudit.lean",
          R03 / "Audit.lean", R03 / "UnequalClosedAudit.lean", R03 / "Witness143Audit.lean"]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
FORBIDDEN = re.compile(r"\b(?:sorry|admit|sorryAx|axiom|unsafe|native_decide)\b")


def run(command, env, source=None):
    result = subprocess.run(command, cwd=R01, env=env, input=source, encoding="utf8",
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if result.returncode:
        raise RuntimeError(result.stdout)
    return result.stdout


def check_dependencies(result, source):
    names = re.findall(r"^#print axioms (\S+)$", source, re.MULTILINE)
    for name in names:
        match = re.search(r"^'" + re.escape(name) +
                          r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",
                          result, re.MULTILINE)
        if match is None:
            raise ValueError("Missing kernel axiom report for " + name)
        axioms = set(match[1].split(", ")) if match[1] else set()
        if axioms - ALLOWED:
            raise ValueError(f"Unexpected axioms for {name}: {sorted(axioms)}")
        if name == "Green28.SupportCheck.through_ten" and axioms:
            raise ValueError("Unexpected axiom in the finite support enumeration")
    return len(names)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bin", type=Path, help="Directory containing the pinned lake and lean executables")
    parser.add_argument("--output", type=Path, required=True, help="Path for the fresh types and audit log")
    args = parser.parse_args()
    env = os.environ.copy()
    if args.bin:
        env["PATH"] = str(args.bin.resolve()) + os.pathsep + env["PATH"]
    for key in ("LEAN_PATH", "LEAN_SRC_PATH"):
        env.pop(key, None)
    env["PYTHONIOENCODING"] = "utf8"
    lake, lean = (shutil.which(exe, path=env["PATH"]) for exe in ("lake", "lean"))
    if not (lake and lean):
        raise SystemExit("Install the pinned Lean toolchain or supply --bin.")
    version = run([lean, "--version"], env)
    if "version 4.12.0," not in version or "commit dc2533473114" not in version:
        raise ValueError("Unexpected Lean compiler " + version)
    search = json.loads(run([lake, "env", sys.executable, "-c",
                             "import json,os;print(json.dumps(os.environ['LEAN_PATH']))"], env))
    packages = (R01 / ".lake" / "packages").absolute()
    manifest = json.loads((R01 / "lake-manifest.json").read_text(encoding="utf8"))
    for package in manifest["packages"]:
        checkout = packages / package["name"]
        actual = run(["git", "-C", str(checkout), "rev-parse", "HEAD"], env).strip()
        if actual != package["rev"]:
            raise ValueError("Dependency revision mismatch for " + package["name"])
    # Lake's path also includes the project's own cached output. Remove that entry.
    external = []
    for part in search.split(os.pathsep):
        if not part:
            continue
        path = Path(os.path.abspath(R01 / part))
        if path.is_relative_to(packages) or not path.is_relative_to(R01):
            external.append(str(path))
    total = 0
    audit_text = []
    with tempfile.TemporaryDirectory(prefix="green28-replay-") as tmp:
        env["LEAN_PATH"] = os.pathsep.join([tmp, *external])
        for folder, modules in LAYERS:
            for module in modules:
                relative = Path(*module.split("."))
                source = (folder / relative).with_suffix(".lean")
                if FORBIDDEN.search(source.read_text(encoding="utf8")):
                    raise ValueError("Unapproved proof primitive in " + module)
                dest = (Path(tmp) / relative).with_suffix(".olean")
                dest.parent.mkdir(parents=True, exist_ok=True)
                diagnostics = run([lean, "--root=" + str(folder), "-o", str(dest), str(source)], env)
                for line in diagnostics.splitlines():
                    message = re.fullmatch(r"'([\w.]+)' (?:does not depend on any axioms|depends on axioms: \[[^\]]+\])", line)
                    if message is None:
                        raise ValueError("Compiler diagnostic for " + module + "\n" + line)
                    check_dependencies(line, "#print axioms " + message[1])
                print("Compiled", module, flush=True)
        for path in AUDITS:
            source = path.read_text(encoding="utf8")
            if FORBIDDEN.search(source):
                raise ValueError("Unapproved primitive in " + path.name)
            result = run([lean, "--stdin"], env, source)
            total += check_dependencies(result, source)
            audit_text.append("## " + path.relative_to(ROOT).as_posix() + "\n" + result.rstrip() + "\n")
    args.output.parent.mkdir(exist_ok=True, parents=True)
    args.output.write_text(version.rstrip() + "\n\n" + "\n".join(audit_text), encoding="utf8", newline="\n")
    print(f"{total} kernel axiom queries passed across three rounds with {len(manifest['packages'])} pinned dependencies.", flush=True)


if __name__ == "__main__":
    main()
