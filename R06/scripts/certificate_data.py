"""Transcribe the fixed R02 bundle into Lean literals. Never a proof oracle."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import sys
from zipfile import ZipFile

DIGEST = "26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4"


def seq(values, array=False):
    return ("#[" if array else "[") + ",".join(map(str, values)) + "]"


def chunks(name, element, values):
    result, labels = [], []
    for start in range(0, len(values), 24):
        label = f"{name}_{start//24}"
        labels.append(label)
        result.append(f"private def {label} : List ({element}) :=\n  " +
                      "[\n    " + ",\n    ".join(values[start:start+24]) + "\n  ]")
    result.append(f"def {name} : List ({element}) :=\n  " + seq(labels) + ".join")
    return "\n\n".join(result)


def raw_data(base, m, n, directory):
    sys.path.insert(0, str(base/"R02/repro"))
    from finite_encoding import SupportCNF
    archive = base/"R02/evidence/finite32-certificates.zip"
    if sha256(archive.read_bytes()).hexdigest() != DIGEST:
        raise ValueError("Wrong R02 certificate archive")
    stem = f"{m:02}-{n:02}"
    with ZipFile(archive) as z:
        profiles = json.loads(z.read(stem+".json"))
        proof = z.read(stem+".lrat").decode("ascii").splitlines()
    space = SupportCNF(m, n)
    original = list(space.clauses) + [space.exclude(words) for words in profiles]
    actions = []
    for line in proof:
        words = line.split()
        if words[1] == "d":
            actions.append(".del "+seq(map(int, words[2:-1]), True))
            continue
        numbers = list(map(int, words))
        sep = numbers.index(0, 1)
        idx, clause, hints = numbers[0], numbers[1:sep], numbers[sep+1:-1]
        if not all(h>0 for h in hints):
            raise ValueError("Expected RUP-only archive")
        if clause:
            actions.append(f".addRup {idx} {seq(clause, True)} {seq(hints, True)}")
        else:
            actions.append(f".addEmpty {idx} {seq(hints, True)}")
    name = f"Raw{m:02}x{n:02}"
    src = ["import Std.Tactic.BVDecide.LRAT.Checker", "open Std.Sat Std.Tactic.BVDecide.LRAT",
           "set_option maxRecDepth 100000", "set_option maxHeartbeats 0", f"namespace Green28R06.{name}",
           chunks("clauses", "List Int", [seq(c) for c in original]),
           chunks("steps", "IntAction", actions),
           "def formula : CNF Nat := clauses.map (List.map fun i => (i.natAbs-1, decide (0<i)))",
           "theorem unsat : formula.Unsat := check_sound steps.toArray formula (by rfl)",
           "#print axioms unsat", f"end Green28R06.{name}"]
    directory.mkdir(parents=True, exist_ok=True)
    (directory/(name+".lean")).write_text("\n\n".join(src)+"\n", encoding="utf8", newline="\n")
    return name, len(original), sum(not line.split()[1]=="d" for line in proof)


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("baseline", type=Path)
    ap.add_argument("output", type=Path)
    ap.add_argument("m", type=int)
    ap.add_argument("n", type=int)
    args = ap.parse_args()
    print(*raw_data(args.baseline, args.m, args.n, args.output))
