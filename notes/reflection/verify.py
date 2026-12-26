"""Read-only replay of the published R101–R103 evidence with Python 3.10+.

Validates the recorded Lean inputs and outputs, then runs two exact arithmetic
checks. No compiler, solver, project installation, or network is needed.
"""
from pathlib import Path
from hashlib import sha256
import json
import re
import subprocess
import sys

if not __debug__:
    raise RuntimeError("Run without -O")
BASE = Path(__file__).resolve().parent


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def manifest():
    data = (BASE / "SHA256SUMS").read_text("utf8")
    listed = {}
    for line in data.splitlines():
        value, name = line.split("  ", 1)
        assert re.fullmatch(r"[a-f0-9]{64}", value)
        assert name not in listed and not Path(name).is_absolute()
        assert ".." not in Path(name).parts and "\\" not in name
        listed[name] = value
        assert digest(BASE / name) == value, name
    assert {str(f.relative_to(BASE).as_posix()) for f in (BASE / "lean").glob("*.lean")} == {
        name for name in listed if name.startswith("lean/")}
    print("PASS  Published SHA-256 manifest,", len(listed), "files.")


def build_records():
    meta = load(BASE / "logs/build.json")
    receipts = meta["modules"]
    assert len(receipts) == meta["new_modules"] == 69
    assert {p.stem for p in (BASE / "lean").glob("*.lean")} == set(receipts)
    done = {}
    external = {}
    for name in meta["build_order"]:
        assert name not in done
        rec = receipts[name]
        path = BASE / "lean" / (name + ".lean")
        assert rec["exit"] == 0 and rec["source"] == digest(path), name
        src = path.read_text("utf8")
        assert not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|implemented_by|extern)\b", src), name
        deps = re.findall(r"^import +([\w.]+)", src, re.M)
        assert set(deps) == set(rec["deps"]), name
        for dep in deps:
            if dep.startswith("Mathlib."):
                external[dep] = meta["external_object_sha256"][dep]
                assert rec["deps"][dep] == external[dep]
            else:
                assert done[dep] == rec["deps"][dep], (name, dep)
        done[name] = rec["object"]
    assert set(done) == set(receipts) and external == meta["external_object_sha256"]
    reachable = {"Audit103"}
    for name in reversed(meta["build_order"]):
        if name in reachable:
            reachable.update(d for d in receipts[name]["deps"] if d in receipts)
    assert reachable == set(done)
    log = BASE / "logs/axioms.txt"
    raw = log.read_text("utf8")
    assert digest(log) == meta["audit_lf_sha256"]
    original = sha256(raw.replace("\n", "\r\n").encode("utf8")).hexdigest()
    assert original == meta["audit_sha256"] == receipts["Audit103"]["output"]
    assert raw.startswith((BASE / "logs/key-theorems.txt").read_text("utf8"))
    assert "error:" not in raw
    ax = {}
    pattern = r"^'([^']+)' (depends on axioms: \[[^\]]*\]|does not depend on any axioms)"
    for tag, v in re.findall(pattern, raw, re.M):
        assert tag not in ax
        ax[tag] = set(v.split("[", 1)[1][:-1].strip().split(", ")) if v.startswith("depends") else set()
    audit = (BASE / "lean/Audit103.lean").read_text("utf8")
    expected = re.findall(r"^#print axioms (\S+)", audit, re.M)
    assert re.findall(r"^#check (\S+)", audit, re.M) == expected
    assert list(ax) == expected and len(expected) == meta["audit_queries"] == 352
    safe = {"propext", "Classical.choice", "Quot.sound"}
    assert all(v <= safe for v in ax.values()) and sum(not v for v in ax.values()) == 91
    for name in ("G103.type_I", "G103.integer_labels", "G103.no_binary_product", "G103.three_light"):
        assert ax[name] == safe
    print("PASS  69 Lean source records, import graph, audit output and 352 axiom queries (91 axiom-free).")


def matrices():
    source = (BASE / "lean/Data103.lean").read_text("utf8")
    r103 = BASE / "Green28-R103"
    sets = [q["score"] for q in load(r103 / "inputs/certificates.json")]
    sets.extend(load(r103 / "inputs" / ("Q%d.0_%d.0.json" % (j, j+1)))["score"] for j in (4, 5, 6))
    sets.append(next(q["score"] for q in load(r103 / "extra.json") if q["m"] == 7))
    rows = re.findall(r"def (\w+) : Q := \[\n(.*?)\]\n", source, re.S)
    assert [n for n, _ in rows] == ["E2", "E3", "D4", "D6", "D9", "U4", "U5", "U6", "U7"]
    for matrix, (name, chunk) in zip(sets, rows, strict=True):
        got = [[int(z) for z in r.split(",")] for r in re.findall(r"⟨([-0-9,]+)⟩", chunk)]
        assert got == [entry for row in matrix for entry in row] and len(got) == 45, name
    print("PASS  All 405 coefficient triples in the nine matrices agree with the Lean definitions.")


def run(path):
    out = subprocess.check_output([sys.executable, "-I", "-S", "-B", "-X", "utf8", str(BASE / path)], cwd=BASE)
    return out.decode("utf8").replace("\r\n", "\n").strip()


if __name__ == "__main__":
    manifest()
    build_records()
    matrices()
    assert run("checks/independent.py") == (BASE / "logs/independent.txt").read_text("utf8").strip()
    print("PASS  Independent exact row bounds, reflection identities and interval signs.")
    print(run("Green28-R103/replay.py"))
    print("PASS  Recorded Lean evidence checked and exact arithmetic replayed. No Lean recompilation.")
