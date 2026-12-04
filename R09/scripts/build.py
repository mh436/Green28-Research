"""Rebuild the transitive Lean sources, sharing only the installed Mathlib objects."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
SIB = ROOT.parent
IN_CHECKOUT = (SIB / "lean/lean-toolchain").is_file()
BASE = SIB if IN_CHECKOUT else SIB / "Green28-Research"
CANDIDATE = BASE if IN_CHECKOUT else SIB / "Green28-R07" / "release" / "candidate"
PIN = "2d2b2e5cbd53312a44c588608fc52abb88e67502"
R08_MANIFEST = "3559c5cbf016d3eceb86ccd96e195a332167056579a28917de562039693936bd"

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--baseline", type=Path, default=CANDIDATE)
    cli.add_argument("--lake-root", type=Path, default=BASE / "lean")
    local_lean = BASE / ".tools/lean-4.12.0-windows/bin/lean.exe"
    lean_default = local_lean if local_lean.is_file() else (shutil.which("lean") or local_lean)
    cli.add_argument("--lean", type=Path, default=Path(lean_default))
    cli.add_argument("--r08", type=Path, default=(SIB / "R08" if IN_CHECKOUT else SIB / "Green28-R08"))
    cli.add_argument("--dev-cache", type=Path, action="append", help="Development object path; omit for acceptance")
    cli.add_argument("--target", default="AuditR09")
    args = cli.parse_args()
    base = args.baseline.resolve()
    lean = args.lean.resolve()
    mathlib = (args.lake_root / ".lake/packages").resolve()
    r08 = args.r08.resolve()
    inventory = r08 / "SHA256SUMS"
    assert digest(inventory) == R08_MANIFEST, "R08 manifest differs"
    for row in inventory.read_text(encoding="utf-8").splitlines():
        sha, rel = row.split("  ", 1)
        if rel.endswith(".lean") and digest(r08 / rel) != sha:
            raise ValueError(rel)
    version = subprocess.check_output([str(lean), "--version"], text=True).strip()
    assert "version 4.12.0" in version, version
    roots = [base / "lean"] + [base / stage / sub for stage, sub in (
        ("R02","lean"),("R03","lean"),("R04","lean"),("R05","review"),
        ("R05","lean"),("R06","lean"))]
    baseline_roots = set(roots)
    roots += [r08 / "review", r08 / "lean", ROOT / "lean"]
    sources = {}
    for folder in roots:
        paths = list(folder.glob("*.lean"))
        if folder == base / "lean":
            paths.extend(folder.glob("Green28/*.lean"))
        for path in paths:
            name = ".".join(path.relative_to(folder).with_suffix("").parts)
            if not name.startswith(".") and ".lake" not in path.parts:
                if name in {"Audit", "AuditAll"} and folder != ROOT / "lean":
                    continue
                if name in sources:
                    raise ValueError(f"Duplicate module {name}")
                sources[name] = (folder, path)
    public = set()
    for folder, ns in ((ROOT / "lean", "Green28R09"),):
        for path in folder.glob("*.lean"):
            src = path.read_text(encoding="utf-8-sig")
            if re.search(r"\b(sorry|admit|sorryAx|native_decide)\b|^\s*(axiom|unsafe)\b", src, re.M):
                raise ValueError(f"Unapproved proof shortcut in {path.name}")
            public.update(ns + "." + n for n in re.findall(r"^theorem (\w+)", src, re.M))
    tmp = ROOT / ".build"
    tmp.mkdir(exist_ok=True)
    (ROOT / "logs").mkdir(exist_ok=True)
    dev = args.dev_cache is not None
    obj = tmp / "dev" if dev else Path(tempfile.mkdtemp(prefix="clean-", dir=tmp))
    obj.mkdir(exist_ok=True)
    deps = sorted(p for p in mathlib.glob("*/.lake/build/lib") if p.is_dir())
    assert (mathlib / "mathlib/.lake/build/lib/Mathlib").is_dir()
    revisions = {}
    if not dev:
        manifest = subprocess.check_output(["git", "-C", str(base), "show", PIN + ":lean/lake-manifest.json"])
        for pkg in json.loads(manifest)["packages"]:
            rev = subprocess.check_output(["git", "-C", str(mathlib / pkg["name"]), "rev-parse", "HEAD"], text=True).strip()
            if rev != pkg["rev"]:
                raise ValueError(f"Dependency revision differs: {pkg['name']}")
            revisions[pkg["name"]] = rev
    search = [obj] + [cache.resolve() for cache in (args.dev_cache or [])] + deps
    env = os.environ.copy()
    env.update(LEAN_PATH=os.pathsep.join(map(str, search)), LEAN_NUM_THREADS="2",
               LLVM_PROFILE_FILE=str(obj / "lean.profraw"))
    built = []
    transcript = [version, "Source baseline " + PIN, "R08 manifest " + R08_MANIFEST]
    seen = set()
    def visit(name):
        if name in seen:
            return
        seen.add(name)
        folder, path = sources[name]
        for line in path.read_text(encoding="utf-8-sig").splitlines():
            if line.startswith("import "):
                for imp in line.split()[1:]:
                    if imp.startswith("--"):
                        break
                    if imp in sources:
                        if not (dev and sources[imp][0] != ROOT / "lean"):
                            visit(imp)
        dest = obj.joinpath(*name.split(".")).with_suffix(".olean")
        dest.parent.mkdir(exist_ok=True, parents=True)
        if dev and name != args.target and dest.exists() and dest.stat().st_mtime >= path.stat().st_mtime:
            return
        result = subprocess.run([str(lean), "--root", str(folder), "-o", str(dest), str(path)],
                                env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        output = result.stdout.decode("utf-8", errors="replace").replace("\r\n", "\n")
        print(name, flush=True)
        if output:
            print(output, end="", flush=True)
        if not dev:
            transcript.append(f"[{name}] exit {result.returncode}\n" + output.rstrip())
        if result.returncode or "declaration uses 'sorry'" in output:
            raise SystemExit(result.returncode or 1)
        if not dev and name == args.target:
            if name == "AuditR09":
                expected = re.findall(r"^#print axioms ([\w.]+)$", path.read_text(encoding="utf-8"), re.M)
                actual = re.findall(r"^'([\w.]+)' (?:depends on axioms: \[([^\]]+)\]|does not depend on any axioms)", output, re.M)
                if [n for n, _ in actual] != expected or len(expected) != len(set(expected)) or set(expected) != public:
                    raise ValueError("Audit has missing or duplicate declarations")
                allowed = {"propext", "Classical.choice", "Quot.sound"}
                if any(ax and not set(ax.split(", ")).issubset(allowed) for _, ax in actual):
                    raise ValueError("Unexpected transitive axiom")
            (ROOT / "logs" / "audit.txt").write_bytes(output.encode("utf-8"))
        record = {"module": name, "sha256": digest(path)}
        if folder in (r08 / "lean", r08 / "review"):
            record["r08"] = path.relative_to(r08).as_posix()
        if folder in baseline_roots:
            rel = path.relative_to(base).as_posix()
            if not dev:
                data = subprocess.check_output(["git", "-C", str(base), "show", PIN + ":" + rel])
                assert data.replace(b"\r\n", b"\n") == path.read_bytes().replace(b"\r\n", b"\n"), rel
            record["upstream"] = rel
        built.append(record)
    visit(args.target)
    if not dev:
        record = dict(lean=version, baseline=PIN, r08_manifest=R08_MANIFEST, packages=revisions, root=args.target, empty_objects_at_start=True,
                      modules=built, audit_sha256=digest(ROOT / "logs/audit.txt"))
        (ROOT / "logs/rebuild.json").write_text(json.dumps(record, indent=2) + "\n", encoding="utf-8")
        (ROOT / "logs/build.txt").write_bytes(("\n".join(transcript) + f"\nChecked {len(built)} modules.\n").encode())
    print(f"Checked {len(built)} modules.", flush=True)

if __name__ == "__main__":
    main()
