"""Materialize every R39 type and transitive axiom query in one Lean file."""
import re
from check import ROOT,require
PROOFS="""Correlation39 Boxes39 Mask39 Coordinate39 Strip39 Embedding39 Conjugate39
Edge39 EdgeMask39 EdgeReal39 AllCubic39 Defect39""".split()
HISTORY=["Green28R21."+n for n in ["factor_integral","binary_factors_of_totally_real"]]
HISTORY+=["Green28R34."+n for n in ["transmit","productEntries","realize"]]
HISTORY+=["Green28R38."+n for n in "gram_nonneg gram_block shift_bits patch binary_linear".split()]
DEFS="""Green28.Poly Green28.Nonneg Green28.Binary Green28R34.LeftSet Green28R34.Independent3
Green28R34.Cubic Green28R38.LinearBit Green28R38.digit Green28R38.BitsZ
Green28R39.symbol_ok Green28R39.excess""".split()

def names():
    result=[]
    for mod in PROOFS:
        text=(ROOT/"lean"/(mod+".lean")).read_text(encoding="utf8")
        tail=re.findall(r"^theorem ([^\s(]+)",text,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",text)),"missed declaration "+mod)
        result.extend("Green28R39."+n for n in tail)
    require(len(set(result))==len(result),"duplicate declaration")
    return result

def content():
    return ("import AllCubic39\nimport Defect39\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
        "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+names())).encode()

AUDITS={"AuditR39":content}
if __name__=="__main__":
    for key,fn in AUDITS.items():
        target=ROOT/("lean/"+key+".lean")
        if target.exists():require(target.read_bytes()==fn(),"changed audit "+key)
        else:target.write_bytes(fn())
    print(len(names()),"new and",len(HISTORY),"historical queries")
