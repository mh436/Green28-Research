"""Materialize every R40 type and transitive axiom query in one Lean file."""
import re
from check import ROOT,require
PROOFS="""CubicReduction40 Project40 Letter40 Book40 Read40 GapStart40 GapLate40 LastGap40
Axis40 Split40 Finish40 Palette40 Prepare40 Narrow40 Shape40 SingleOutside40""".split()
HISTORY=["Green28R21."+n for n in ["factor_integral","rational_min_degree"]]
HISTORY+=["Green28R32."+n for n in ["two_of_le","affine_spectrum"]]
HISTORY+=["Green28R34."+n for n in ["transmit","productEntries","readings","advance","dot_read"]]
HISTORY+=["Green28R39."+n for n in "binary_cubic nonreal_weight independent_of_nonreal quotient_positive band_of_positive".split()]
DEFS="""Green28.Poly Green28.Nonneg Green28.Binary Green28R29.strictPositions Green28R29.strictValues
Green28R34.LeftSet Green28R34.Independent3 Green28R34.Cubic Green28R38.LinearBit Green28R38.digit""".split()
DEFS+=["Green28R40."+n for n in """Rep Rule Legal Book RBits Now Peek Past Gap Band At Third Pair Remaining
HalfStop Four label Small Input Shape QuadraticBit Affine""".split()]

def names():
    result=[]
    for mod in PROOFS:
        text=(ROOT/"lean"/(mod+".lean")).read_text(encoding="utf8")
        tail=re.findall(r"^theorem ([^\s(]+)",text,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",text)),"missed declaration "+mod)
        result.extend("Green28R40."+n for n in tail)
    require(len(set(result))==len(result),"duplicate declaration")
    return result

def content():
    return ("import SingleOutside40\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
        "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+names())).encode()

AUDITS={"AuditR40":content}
if __name__=="__main__":
    for key,fn in AUDITS.items():
        target=ROOT/("lean/"+key+".lean")
        if target.exists():require(target.read_bytes()==fn(),"changed audit "+key)
        else:target.write_bytes(fn())
    print(len(names()),"new and",len(HISTORY),"historical queries")
