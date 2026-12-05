"""Emit explicit Lean identities for the few mixed diagonals used by the proof.
Candidate pairs are symbolic. Lean proves completeness for every g >= 6.
"""
from pathlib import Path
import argparse

ROOT = Path(__file__).resolve().parents[1]
# a, low width, offset in g+n, mode (M = exterior with rectangle, R = both
# rectangle and exterior, F = full row). Each high width is forced by 5-a-u.
ROWS = {
    "RowsTwo": [(2,3,4,"R"),(2,3,5,"R"),(2,2,2,"M"),(2,2,4,"R")],
    "RowsOne": [(1,4,5,"M"),(1,4,6,"F"),(1,0,2,"F"),(1,3,3,"M"),
                (1,2,2,"M"),(1,2,3,"R")],
    "RowsZero": [(0,2,4,"F"),*((0,0,k,"F") for k in range(1,5))],
}
HEAD = """import EndCover

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08
-- Straight-line generated identities have different amounts of simplification.
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
namespace Green28R13.Rows
variable {A B : Poly} {g : Nat}
"""

def shift(k):
    if k == 0:
        return "g"
    return f"(g+{k})"

def row(a,u,n,mode):
    z = 5-a-u
    # For n < 2g+a, A contributes only its low band. j <= u
    # gives indices (g+n-j, j); j=g+s gives indices (n-s,g+s).
    low = [(shift(n-j),str(j)) for j in range(u+1) if n-j <= a]
    high = [(str(n-s),shift(s)) for s in range(u,u+z+1) if s <= n]
    top = shift(u+z)
    def term(pair):
        i,j=pair
        if i=="0": return "1" if j==top else f"B.coeff {j}"
        if j in ("0",top): return f"A.coeff {i}"
        return f"A.coeff {i}*B.coeff {j}"
    def expr(pairs): return " + ".join(map(term,pairs)) or "0"
    e=f"(e : Ends A B g {a} {u} {z})"
    tag=f"row{a}{u}_{n}"
    rc=f"(rect A B (g+{a}) {u}).coeff {shift(n)}"
    fc=f"(A*B).coeff {shift(n)}"
    def equation(is_rect,pairs):
        name = tag + ("_rectangle" if is_rect else "_full")
        code = [f"theorem {name} {e} :", f"    {rc if is_rect else fc} = {expr(pairs)} := by",
                "  classical", "  have hg := e.size", "  have db := e.degree",
                f"  have top : B.coeff {top}=1 := by simpa only [Nat.add_assoc, Nat.reduceAdd, Nat.add_zero] using e.top"]
        ss="{"+",".join(f"({i},{j})" for i,j in pairs)+"}"
        if is_rect:
            code += [f"  let U := cut A (·≤g+{a})",f"  let T := cut B (·≤{u})"]
            factors="U T"
        else: factors="A B"
        code += [f"  have eq := coeff_on {factors} {shift(n)} ({ss} : Finset (Nat×Nat)) (by",
                 "    intro ij h",
                 "    simp only [Finset.mem_insert,Finset.mem_singleton] at h",
                 "    rcases h with "+" | ".join(["rfl"]*len(pairs))+" <;> dsimp <;> omega) (by",
                 "    intro i j ij ai bj"]
        if is_rect:
            code += [f"    have al : i≤g+{a} := by by_contra h; exact ai (by simp [U,h])",
                     f"    have bl : j≤{u} := by by_contra h; exact bj (by simp [T,h])"]
        else:
            code += ["    have al := first_A_band e.frame i ai", "    have bl := e.band j bj",
                     "    have jb := le_natDegree_of_ne_zero bj"]
        code += ["    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]", "    omega)"]
        inserts=[]
        for k,(i,j) in enumerate(pairs[:-1]):
            tail="{"+",".join(f"({x},{y})" for x,y in pairs[k+1:])+"}"
            code.extend([f"  have fresh{k} : ({i},{j}) ∉ ({tail} : Finset (Nat×Nat)) := by",
                         "    simp only [Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq]",
                         "    omega"])
            inserts.append(f"Finset.sum_insert fresh{k}")
        rules=",".join([*inserts,"Finset.sum_singleton"])
        code += ["  have vals : (∑ ij ∈ ("+ss+" : Finset (Nat×Nat)), "+
                 ("U.coeff ij.1*T.coeff ij.2" if is_rect else "A.coeff ij.1*B.coeff ij.2")+
                 ") = "+expr(pairs)+" := by",
                 "    rw ["+rules+"]",
                 "    <;> simp (disch := omega) ["+("U,T,coeff_cut," if is_rect else "")+
                 "e.frame.a0,e.frame.b0,top] <;> ring",
                 "  exact eq.trans vals"]
        return "\n".join(code)
    out=[equation(False,low+high)]
    if mode in ("M","R"):
        out.append(equation(True,low))
        out.append(f"theorem {tag}_mix {e} :\n    {fc} = {rc} + {expr(high)} := by\n"
                   f"  rw [{tag}_full e,{tag}_rectangle e]\n  <;> ring")
    return "\n\n".join(out)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out",type=Path,default=ROOT/"lean")
    args=p.parse_args()
    args.out.mkdir(parents=True,exist_ok=True)
    for name,rows in ROWS.items():
        code=HEAD+"\n"+"\n\n".join(row(*r) for r in rows)+"\n\nend Green28R13.Rows\n"
        (args.out/(name+".lean")).write_bytes(code.encode())

if __name__=="__main__":
    main()
