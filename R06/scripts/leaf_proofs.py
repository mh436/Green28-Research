"""Emit ordinary Lean proofs from coefficient words and two diagonal numbers."""
import json
from pathlib import Path
from zipfile import ZipFile

DIAGONALS = {(7, 13): [(6, 14), (3, 8), (1, 4), (1, 3)],
             (9, 11): [(5, 12), (12, 7)], (7, 14): [(3, 8), (1, 3)]}
TAG = {"0": ".zero", "1": ".one", "f": ".frac"}


def list_of(items):
    return "[" + ",".join(items) + "]"


def profile(words):
    return "(" + ",".join(list_of(TAG[c] for c in word) for word in words) + ")"


def coeff(v):
    return f"{v[0]}.coeff {v[1]}"


def leaf_theorem(m, n, index, words, diagonals):
    label = f"leaf{m:02}x{n:02}_{index}"
    source = [f"theorem {label} {{A B : Poly}} (c : Normalized A B)",
              f"    (_da : A.natDegree={m}) (_db : B.natDegree={n}) :",
              "    ¬(Matches A "+list_of(TAG[c] for c in words[0])+
              " ∧ Matches B "+list_of(TAG[c] for c in words[1])+") := by",
              "  rintro ⟨wa,wb⟩"]
    def tag(v):
        w = words[0 if v[0]=="A" else 1]
        return w[v[1]] if v[1] < len(w) else "0"
    premises = {}
    def prem(v):
        name = f"t{v[0]}{v[1]}"
        if v not in premises:
            P, i = v
            val = tag(v)
            if i >= len(words[0 if P=="A" else 1]):
                ty = coeff(v)+"=0"
                pr = "coeff_eq_zero_of_natDegree_lt (by omega)"
            else:
                w = "wa" if P=="A" else "wb"
                ty = coeff(v)+f"={val}" if val!="f" else coeff(v)+"≠0 ∧ "+coeff(v)+"≠1"
                pr = f"{w} ({i},{TAG[val]}) (by decide)"
            premises[v] = f"  have {name} : {ty} := {pr}"
        return name

    def active(h):
        row, rewrites = [], []
        for i in range(h+1):
            pair = (("A",i),("B",h-i))
            zero = next((v for v in pair if tag(v)=="0"), None)
            if zero:
                rewrites.append(prem(zero))
            else:
                for v in pair:
                    if tag(v)=="1":
                        rewrites.append(prem(v))
                row.append(tuple(v for v in pair if tag(v)=="f"))
        return row, list(dict.fromkeys(rewrites))

    low, low_rw = active(diagonals[0])
    high, high_rw = active(diagonals[1])
    (a,), (d,) = low
    first = next(term for term in high if a in term)
    second = next(term for term in high if term != first and d in term)
    f, = [v for v in first if v != a]
    cvar, = [v for v in second if v != d]
    for v in (a,d,f,cvar):
        prem(v)
    source += list(premises.values())
    def eq(h, rhs, rules):
        return [f"  have diagonal{h} : (A*B).coeff {h}={rhs} := by",
                "    rw [diagonal_coeff]",
                "    norm_num [Finset.sum_range_succ, mul_comm, add_comm, " + ",".join(rules) + "]"]
    source += eq(diagonals[0],coeff(a)+"+"+coeff(d),low_rw)
    rhs = coeff(a)+"*"+coeff(f)+"+"+coeff(cvar)+"*"+coeff(d)
    source += eq(diagonals[1],rhs,high_rw)
    def pos(v):
        h = "ha" if v[0]=="A" else "hb"
        return f"(lt_of_le_of_ne (c.{h} {v[1]}) (Ne.symm {prem(v)}.1))"
    def lt(v):
        h = "ua" if v[0]=="A" else "ub"
        return f"(lt_of_le_of_ne (c.{h} {v[1]}) {prem(v)}.2)"
    source += [f"  have bound := bound_of_bit (c.bits {diagonals[0]})",
               f"  rw [diagonal{diagonals[0]}] at bound",
               f"  have positive : 0 < {rhs} := add_pos (mul_pos {pos(a)} {pos(f)}) (mul_pos {pos(cvar)} {pos(d)})",
               f"  have bit := c.bits {diagonals[1]}",
               f"  rw [diagonal{diagonals[1]}] at bit",
               f"  exact Green28R05.leaf_contraction {pos(a)} {pos(d)} {lt(cvar)} {lt(f)}",
               "    bound (bit.resolve_left (ne_of_gt positive))"]
    # The type of a word is used only through the coefficients that occur.
    return "\n".join(source)


def generate(archive, out):
    src = ["import RealEncoding", "noncomputable section\nopen Polynomial Green28 Green28R03",
           "namespace Green28R06",
           "theorem diagonal_coeff (A B : Poly) (h : Nat) :\n"
           "    (A*B).coeff h=∑ i ∈ Finset.range (h+1), A.coeff i * B.coeff (h-i) := by\n"
           "  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]"]
    with ZipFile(archive) as z:
        for (m,n), positions in DIAGONALS.items():
            words = json.loads(z.read(f"{m:02}-{n:02}.json"))
            for k,(pair, ds) in enumerate(zip(words,positions,strict=True)):
                src.append(leaf_theorem(m,n,k,pair,ds))
            names = ", ".join(f"leaf{m:02}x{n:02}_{k} c da db" for k in range(len(words)))
            src += [f"def profiles{m:02}x{n:02} : List Profile :=\n  "+list_of(profile(w) for w in words),
                    f"theorem excludes{m:02}x{n:02} {{A B : Poly}} (c : Normalized A B)\n"
                    f"    (da : A.natDegree={m}) (db : B.natDegree={n}) :\n"
                    f"    ∀ w∈profiles{m:02}x{n:02}, ¬(Matches A w.1 ∧ Matches B w.2) := by\n"
                    f"  intro w hw\n  simp only [profiles{m:02}x{n:02}, List.mem_cons, List.not_mem_nil, or_false] at hw\n"
                    "  rcases hw with "+" | ".join(["rfl"]*len(words))+"\n"+
                    "\n".join("  · exact "+x for x in names.split(", "))]
    out.write_text("\n\n".join(src+["end Green28R06",""]), encoding="utf8", newline="\n")


if __name__ == "__main__":
    import argparse
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("archive",type=Path)
    ap.add_argument("output",type=Path)
    args = ap.parse_args()
    generate(args.archive,args.output)
