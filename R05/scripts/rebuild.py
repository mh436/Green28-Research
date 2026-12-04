"""Recompile local mathematics in a new disposable directory, then audit its declarations."""
import argparse
from collections import Counter
from graphlib import TopologicalSorter
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
COMMIT = "de51ed1e6f27ccba2ecca66b8fd4416e82176f73"
REVIEW = "537908fd6f3363d7b9c1786f7480e9ccc81a08f86391a18a09df7a7dc29e6836"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
QUERY = re.compile(r"^'([\w.]+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$", re.M)


def git(directory, *args):
    return subprocess.check_output(["git", "--no-optional-locks", "-C", str(directory), *args],
                                   encoding="utf8").strip()


def checked_queries(report, names, *, only_queries=True):
    matches = QUERY.findall(report)
    if Counter(name for name, _ in matches) != Counter(names) or (only_queries and len(report.splitlines()) != len(names)):
        raise ValueError("Unexpected audit output\n" + report)
    for name, axioms in matches:
        used = set(axioms.split(", ")) if axioms else set()
        if not used <= ALLOWED:
            raise ValueError((name, used))
    return len(matches)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--baseline", type=Path, required=True)
    parser.add_argument("--packages", type=Path, required=True)
    parser.add_argument("--lean", type=Path, required=True)
    parser.add_argument("--baseline-only", action="store_true")
    args = parser.parse_args()
    base = args.baseline.resolve()
    lean = args.lean.resolve()
    packages = args.packages.resolve()
    if git(base, "rev-parse", "HEAD") != COMMIT:
        raise ValueError("Expected the fixed public R04 checkout")
    if git(base, "status", "--porcelain", "--untracked-files=no"):
        raise ValueError("Modified tracked baseline files")
    if sha256((ROOT/"review/ThirdLayerCheck.lean").read_bytes()).hexdigest() != REVIEW:
        raise ValueError("Review attachment digest mismatch")
    archive = (base/"R04/evidence/all-axioms.txt").read_bytes()
    archived_order = re.findall(r"^## (.+)$", archive.decode(), re.M)
    manifest = json.loads((base/"lean/lake-manifest.json").read_text(encoding="utf8"))
    libs = []
    for dep in manifest["packages"]:
        directory = packages / dep["name"]
        if git(directory, "rev-parse", "HEAD") != dep["rev"]:
            raise ValueError("Dependency revision mismatch: " + dep["name"])
        lib = directory/".lake/build/lib"
        if lib.is_dir():
            libs.append(lib)
    cache = ROOT/".build"
    cache.mkdir(exist_ok=True)
    obj = Path(tempfile.mkdtemp(dir=cache, prefix="verified-"))
    env = os.environ.copy()
    env.pop("LEAN_SRC_PATH", None)
    env.pop("LEAN_SYSROOT", None)
    env["LEAN_PATH"] = os.pathsep.join(map(str, [obj, *libs]))
    env["LLVM_PROFILE_FILE"] = str(obj/"profile-%p.profraw")

    def invoke(*arguments, source=None):
        result = subprocess.run([str(lean), *map(str, arguments)], cwd=obj, env=env, input=source,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT, encoding="utf8")
        if result.returncode:
            raise RuntimeError(result.stdout)
        return result.stdout.strip()

    version = invoke("--version")
    if "version 4.12.0," not in version or "dc2533473114" not in version:
        raise ValueError(version)
    print(version, flush=True)
    modules = {}
    for folder in ["lean", "R02/lean", "R03/lean", "R04/lean"]:
        for file in git(base, "ls-files", folder).splitlines():
            path = base/file
            if not file.endswith(".lean") or file in archived_order or path.stem == "lakefile":
                continue
            label = ".".join(path.relative_to(base/folder).with_suffix("").parts)
            modules[label] = (base/folder, path)
    modules["ThirdLayerCheck"] = (ROOT/"review", ROOT/"review/ThirdLayerCheck.lean")
    if not args.baseline_only:
        for path in sorted((ROOT/"lean").glob("*.lean")):
            if path.stem != "ThirdAudit":
                modules[path.stem] = (path.parent, path)
    contents = {name: path.read_text(encoding="utf8") for name, (_, path) in modules.items()}
    scan = {**contents, **{file: (base/file).read_text(encoding="utf8") for file in archived_order}}
    if not args.baseline_only:
        scan["ThirdAudit"] = (ROOT/"lean/ThirdAudit.lean").read_text(encoding="utf8")
    for name, source in scan.items():
        if re.search(r"\b(?:sorry|admit|sorryAx|axiom|unsafe|native_decide|ofReduceBool|run_cmd|implemented_by|extern)\b", source):
            raise ValueError("Unexpected proof primitive in " + name)
    graph = TopologicalSorter({n: set(re.findall(r"^import\s+(\S+)", src, re.M)) & modules.keys()
                               for n, src in contents.items()})
    logs = ROOT/"logs"
    logs.mkdir(exist_ok=True)
    for name in graph.static_order():
        directory, path = modules[name]
        out = obj.joinpath(*name.split(".")).with_suffix(".olean")
        out.parent.mkdir(exist_ok=True, parents=True)
        report = invoke("--root="+str(directory), "-o", out, path)
        if name == "ThirdLayerCheck":
            checked_queries(report, ["Green28Review."+s for s in ("cubic_factor", "narrow_ends", "large_deficit")])
            (logs/"review-axioms.txt").write_text(report+"\n", encoding="utf8", newline="\n")
        elif report and not all(QUERY.fullmatch(line) for line in report.splitlines()):
            raise ValueError(name+"\n"+report)
        print("Compiled", name, flush=True)

    chunks = []
    total = 0
    for file in archived_order:
        src = (base/file).read_text(encoding="utf8")
        names = re.findall(r"^#print axioms (\S+)$", src, re.M)
        report = invoke("--stdin", source=src)
        total += checked_queries(report, names, only_queries=False)
        chunks.append("## "+file+"\n"+report+"\n")
    actual = (version+"\n\n"+"\n".join(chunks)).encode()
    if actual != archive:
        raise ValueError("Baseline audit differs from the fixed archive")
    (logs/"baseline-axioms.txt").write_bytes(actual)
    print("Baseline", total, "queries, byte match", sha256(actual).hexdigest(), flush=True)
    if not args.baseline_only:
        src = (ROOT/"lean/ThirdAudit.lean").read_text(encoding="utf8")
        names = re.findall(r"^#print axioms (\S+)$", src, re.M)
        new_names = ["Green28R05."+name
                     for label, source in contents.items() if modules[label][0] == ROOT/"lean"
                     for name in re.findall(r"^theorem (\w+)", source, re.M)]
        if Counter(names) != Counter(new_names):
            raise ValueError("The R05 audit must include every new theorem exactly once")
        report = invoke("--stdin", source=src)
        count = checked_queries(report, names)
        (logs/"r05-axioms.txt").write_text(report+"\n", encoding="utf8", newline="\n")
        statements = invoke("--stdin", source="import ThirdTransfer\nimport ThirdLeaves\n"+
                            "\n".join("#check "+name for name in names))
        (logs/"r05-types.txt").write_text(statements+"\n", encoding="utf8", newline="\n")
        print("R05", count, "queries; review 3 counted separately", flush=True)


if __name__ == "__main__":
    main()
