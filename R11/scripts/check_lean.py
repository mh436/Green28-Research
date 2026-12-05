"""Check only FifthWide against frozen R10 objects, using the shared Green28 guard."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
R10 = "8d817d49cc4ad10cba36a865d75c02235e2c10f8"
R10_RECORD = "04a5fa4e2c2ec2038ad74e3ab77c8f1e9dd315646b9e5b8da5510d0b169a658e"
GUARD = "c605ee14778bb84fa2d91585bf1ff53170b5a5d2a027f3e4e13c4e2521bd478f"
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
SOURCE = ROOT / "lean/FifthWide.lean"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_json(path, data):
    path.write_bytes((json.dumps(data, indent=2) + "\n").encode())


def check_cache(base, objects, packages):
    record_path = base / "R10/logs/verification.json"
    if digest(record_path) != R10_RECORD:
        raise ValueError("Unexpected R10 build record")
    record = json.loads(record_path.read_bytes())
    sources = {row["module"]: row for row in record["sources"] if row["origin"] == "baseline"}
    build_log = (base / "R10/logs/build.txt").read_text(encoding="utf-8")
    built = set(re.findall(r"^\[([^\]]+)\] exit 0$", build_log, re.M))
    checked = {}

    def visit(module):
        if module in checked:
            return
        row = sources[module]
        src = base / row["source"]
        obj = objects.joinpath(*module.split(".")).with_suffix(".olean")
        if digest(src) != row["sha256"] or module not in built:
            raise ValueError(f"Missing matching successful historical build for {module}")
        checked[module] = {"source": row["source"], "source_sha256": row["sha256"],
                           "reused_olean_sha256": digest(obj)}
        for line in re.findall(r"^import\s+([^\n]+)", src.read_text(encoding="utf-8-sig"), re.M):
            for dep in line.partition("--")[0].split():
                if dep in sources:
                    visit(dep)
    visit("WideEnd")
    frozen = ROOT / "logs/verification.json"
    if frozen.is_file():
        reference = json.loads(frozen.read_bytes())["dependency_source_and_current_object_digests"]
        if checked != reference:
            raise ValueError("The supplied project cache differs from the recorded successful Windows objects")
    libs = []
    for name, expected in sorted(record["packages"].items()):
        pkg = packages / name
        actual = subprocess.check_output(["git", "--no-optional-locks", "-C", str(pkg),
                                          "rev-parse", "HEAD"], text=True).strip()
        if actual != expected:
            raise ValueError(f"Incorrect upstream revision for {name}")
        lib = pkg / ".lake/build/lib"
        if lib.is_dir():
            libs.append(lib)
    return checked, libs, record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--r10", type=Path, required=True, help="Frozen r10 source checkout")
    parser.add_argument("--objects", type=Path, required=True, help="Previously successful R10 project object directory")
    parser.add_argument("--packages", type=Path, required=True, help="Pinned Lake package checkouts")
    parser.add_argument("--guard", type=Path, required=True, help="Shared official r10 lean_guard.py")
    parser.add_argument("--lean", type=Path, required=True, help="Fixed toolchain executable")
    parser.add_argument("--out", type=Path, default=ROOT / ".build/check")
    args = parser.parse_args()
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=True)
    guard, lean = args.guard.resolve(), args.lean.resolve()
    if digest(guard) != GUARD:
        raise ValueError("The official shared guard is required")
    objects = args.objects.resolve()
    found, libs, old = check_cache(args.r10.resolve(), objects, args.packages.resolve())
    source = SOURCE.read_text(encoding="utf-8")
    if re.findall(r"^import\s+(\S+)$", source, re.M) != ["WideEnd"]:
        raise ValueError("Review the dependency closure before changing the imports")
    if re.search(r"\b(sorry|admit|sorryAx|axiom|unsafe|native_decide|ofReduceBool|run_cmd|extern|implemented_by)\b", source):
        raise ValueError("Unexpected proof shortcut in the new module")
    expected = re.findall(r"^#print axioms (\S+)$", source, re.M)
    declarations = ["Green28R11." + n for n in re.findall(r"^theorem (\w+) ", source, re.M)]
    if not declarations or len(set(declarations)) != len(declarations) or expected != declarations:
        raise ValueError("Audit every new theorem in declaration order")
    env = dict(os.environ, PYTHONUTF8="1", LEAN_NUM_THREADS="1",
               LEAN_PATH=os.pathsep.join(str(p) for p in [objects, *libs]),
               LLVM_PROFILE_FILE=str(out / "profile-%p.profraw"))
    cmd = [sys.executable, "-X", "utf8", "-B", str(guard), str(lean), "--root", str(SOURCE.parent),
           "-o", str(out / "FifthWide.olean"), str(SOURCE)]
    result = subprocess.run(cmd, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    raw = result.stdout.replace(b"\r\n", b"\n")
    (out / "compiler.txt").write_bytes(raw)
    if result.returncode:
        sys.stdout.buffer.write(raw)
        raise SystemExit(result.returncode)
    audit = raw.decode("utf-8")
    rows = re.findall(r"^'([^']+)' depends on axioms: \[([^\]]+)\]$", audit, re.M)
    if ([n for n, _ in rows] != expected or
            any(set(v.split(", ")) - STANDARD for _, v in rows) or
            re.search(r"\b(warning|error):", audit)):
        raise ValueError("Unexpected compiler output or transitive audit; inspect compiler.txt")
    write_json(out / "verification.json", {
        "release": R10, "r10_build_record_sha256": R10_RECORD, "historical_toolchain": old["lean"],
        "packages": old["packages"], "historical_project_modules_reused": len(found),
        "dependency_source_and_current_object_digests": dict(sorted(found.items())),
        "new_project_modules_checked": ["FifthWide"], "new_source_sha256": digest(SOURCE),
        "new_object_sha256": digest(out / "FifthWide.olean"), "guard_sha256": GUARD,
        "compiler_launcher_sha256": digest(lean), "compiler_exit": result.returncode,
        "compiler_output_sha256": digest(out / "compiler.txt"),
        "new_transitive_axiom_queries": {n: v.split(", ") for n, v in rows}})
    print(f"Checked one new module, {len(rows)} transitive axiom queries, {len(found)} cached project dependencies.")


if __name__ == "__main__":
    main()
