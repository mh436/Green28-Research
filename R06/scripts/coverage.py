"""Describe and enumerate exactly the positive unordered degree splits up to 21."""
from pathlib import Path


def pairs():
    return [(m,n) for m in range(1,11) for n in range(m,22-m)]


def source():
    imports = ["import Pilot"] + [f"import Pair{m:02}x{n:02}" for m,n in pairs() if (m,n)!=(7,13)]
    body = [*imports, "", "namespace Green28R06", "",
            "theorem all_sizes (m n : Nat) (positive : 0<m) (ordered : m≤n) (cap : m+n≤21) : Solves m n := by",
            "  have ms : "+" ∨ ".join(f"m={i}" for i in range(1,11))+" := by omega",
            "  rcases ms with "+" | ".join(["rfl"]*10)]
    for m in range(1,11):
        ns=range(m,22-m)
        body += ["  · have ns : "+" ∨ ".join(f"n={n}" for n in ns)+" := by omega",
                 "    rcases ns with "+" | ".join(["rfl"]*len(ns))]
        for n in range(m,22-m):
            label = f"{m:02}x{n:02}"
            if (m,n)==(7,13):
                body.append("    · exact pilot_seven_thirteen")
            elif (m,n) in {(9,11),(7,14)}:
                body += ["    · intro A B c da db",
                         f"      exact normalized_fair_pair c da db profiles{label} (excludes{label} c da db) Pair{label}.covered"]
            else:
                body.append(f"    · exact solves_empty Pair{label}.covered")
    return "\n".join(body+["", "end Green28R06",""])


if __name__ == "__main__":
    import sys
    Path(sys.argv[1]).write_text(source(),encoding="utf8",newline="\n")
