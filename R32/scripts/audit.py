"""All new named proofs, plus historic entry points, under one audit."""
from check import ROOT
import re
PROOFS=["Rows32","Square32","Rigidity32","Line32","Projection32","Chain32","LastThree32",
        "Terminal32","SmallField32","Affine32","Pairs32","Boundary32"]
HISTORY=["Green28R03.unit_pair_unique","Green28R17.split_lowest","Green28R17.weightValues_shift",
         "Green28R21.binary_factors_of_totally_real","Green28R29.strict_eq","Green28R30.common_field",
         "Green28R30.power_eq_field","Green28R30.rank_le_weights","Green28R30.two_positions"]
DEFS=["Green28.Poly","Green28.Nonneg","Green28.Binary","Green28R06.Normalized","Green28R17.fracs",
      "Green28R29.strictPositions","Green28R29.strictValues","Green28R30.coeffSpan","Green28R30.coeffField",
      "Green28R30.asSpace","Green28R30.pairField"]
def new(kind):
    return ["Green28R32."+n for file in PROOFS for n in
            re.findall(r"^(?:"+kind+r") ([\w.]+)",(ROOT/"lean"/(file+".lean")).read_text(encoding="utf8"),re.M)]
def names():
    return HISTORY+new("theorem")
def content():
    return ("import Pairs32\nimport Boundary32\n\n"+"".join("#print "+n+"\n" for n in DEFS+new("def|abbrev|structure"))+
           "\n".join(f"#check {n}\n#print axioms {n}" for n in names())+"\n").encode()
if __name__=="__main__":
    (ROOT/"lean/AuditR32.lean").write_bytes(content())
    print(len(names()),"queries with",len(HISTORY),"historical declarations and",len(DEFS+new("def|abbrev|structure")),"definitions")
