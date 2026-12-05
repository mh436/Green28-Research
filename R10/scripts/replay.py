"""Regenerate the fourteen cases, rebuild all imported project sources, audit and corrupt a witness."""
import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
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
from generate import APPENDIX, CERT, PIN, ROOT, SPLITS, WITNESS, generate, write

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
    cli.add_argument("--baseline", type=Path, default=ROOT.parent,
                     help="R09 checkout, or a descendant containing its unchanged proof sources")
    cli.add_argument("--lean", type=Path, default=shutil.which("lean"), help="Pinned Lean 4.12.0 executable")
    cli.add_argument("--packages", type=Path, help="Directory of the pinned Lake package checkouts and objects")
    cli.add_argument("--jobs", type=int, default=3, choices=range(1, 9))
    args = cli.parse_args()
    base = args.baseline.resolve()
    packages = (args.packages or base / "lean/.lake/packages").resolve()
    if args.lean is None:
        cli.error("Place Lean 4.12.0 on PATH or supply --lean")
    lean = Path(args.lean).resolve()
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
    env.update(LEAN_PATH=os.pathsep.join(map(str, [objects, *libs])), LEAN_NUM_THREADS="2",
               LLVM_PROFILE_FILE=str(run / "profile-%p.profraw"))
    def invoke(*args, stdin=None, check=True):
        result = subprocess.run([str(lean), *map(str, args)], cwd=run, env=env,
                                input=stdin, encoding="utf-8", stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if check and result.returncode:
            raise RuntimeError(result.stdout)
        return result.returncode, result.stdout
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
        return name, output
    sorted_graph = TopologicalSorter(graph)
    sorted_graph.prepare()
    active, ready, outputs = {}, [], {}
    # Eagerly start long independent certificates; reserve priority for the real pilot and dependencies.
    weights = {r["module"]: r["rup_additions"] for r in rows}
    def priority(n):
        if n in {"Encoding", "Resolution", "Rup07x21", "GapWords", "Gap07x21"}:
            return (0, 0, n)
        return (1 if n not in weights else 2, -weights.get(n, 0), n)
    print(version, flush=True)
    print(f"Fresh project objects; {len(graph)} modules; {len(rows)} new degree splits.", flush=True)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while sorted_graph.is_active():
            ready.extend(sorted_graph.get_ready())
            ready.sort(key=priority)
            while ready and len(active) < args.jobs:
                n = ready.pop(0)
                active[pool.submit(compile_module, n)] = n
            done, _ = wait(active, return_when=FIRST_COMPLETED)
            for job in done:
                n = active.pop(job)
                _, outputs[n] = job.result()
                sorted_graph.done(n)
                print(f"{len(outputs)}/{len(graph)} {n}", flush=True)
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
