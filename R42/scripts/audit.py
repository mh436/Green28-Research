"""Materialize every R42 type and transitive axiom query in one Lean file."""
import re
from check import ROOT,require
PROOFS="""IntegerNorm42 ProjectionPatch42 ProjectionEnds42 ProjectionSign42 Projection42
Contact42 Extract42 Charge42 Binary42 Weights42 Uniform42""".split()
HISTORY=["Green28."+n for n in ["coeff_bound","binary_cofactor"]]
HISTORY+=["Green28R38."+n for n in ["split_int","int_mass","dot_at","bits_energy"]]
HISTORY+=["Green28R41."+n for n in ["necessary","only_two","Deviation.matches","Live.full",
    "Live.strict","row_swap","quad_zero","split_row","square","signs"]]
DEFS="""Green28.Poly Green28.Nonneg Green28.Binary Green28R29.strictPositions Green28R29.strictValues
Green28R34.LeftSet Green28R34.Cubic Green28R34.System34 Green28R38.BitsZ
Green28R40.Book Green28R40.Input Green28R40.Shape Green28R41.Live Green28R41.Deviation""".split()
DEFS+=["Green28R42."+n for n in """norm42 normGap42 patchX patchY projected Front Counts Scale N
positiveWeights scaled""".split()]

def names():
    result=[]
    for mod in PROOFS:
        text=(ROOT/"lean"/(mod+".lean")).read_text(encoding="utf8")
        tail=re.findall(r"^theorem ([^\s(]+)",text,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",text)),"missed declaration "+mod)
        result.extend("Green28R42."+n for n in tail)
    require(len(set(result))==len(result),"duplicate declaration")
    return result

def content():
    return ("import Uniform42\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
        "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+names())).encode()

AUDITS={"AuditR42":content}
if __name__=="__main__":
    for key,fn in AUDITS.items():
        target=ROOT/("lean/"+key+".lean")
        if target.exists():require(target.read_bytes()==fn(),"changed audit "+key)
        else:target.write_bytes(fn())
    print(len(names()),"new and",len(HISTORY),"historical queries")
