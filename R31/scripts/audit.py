"""All new named proofs, plus historic entry points, under one audit."""
from check import ROOT
import re
PROOFS=["Words31","Fibers31","Sizes31","Basic31","Weighted31","IdentityA31","IdentityB31","IdentityC31",
        "Catalog31","Reduction31","Prime31"]
HISTORY=["Green28R06.shifted_binary","Green28R16.card_support_shift","Green28R17.split_lowest",
         "Green28R27.combined_deficit","Green28R27.eleven_inputs","Green28R27.Fold.normalized_diameter",
         "Green28R28.fair_of_support_card_le_eighteen","Green28R28.card_product_of_bits",
         "Green28R28.unique_of_bits","Green28R29.no_single_through_25"]
DEFS=["Green28.Poly","Green28.Nonneg","Green28.Binary","Green28.Fair","Green28R17.units","Green28R17.fracs",
      "Green28R29.strictPositions"]
def new(kind):
    return ["Green28R31."+n for file in PROOFS for n in
            re.findall(r"^(?:"+kind+r") ([\w.]+)",(ROOT/"lean"/(file+".lean")).read_text(encoding="utf8"),re.M)]
def names():
    return HISTORY+new("theorem")
def content():
    return ("import Prime31\n\n"+"".join("#print "+n+"\n" for n in DEFS+new("def|abbrev"))+
           "\n".join(f"#check {n}\n#print axioms {n}" for n in names())+"\n").encode()
if __name__=="__main__":
    (ROOT/"lean/AuditR31.lean").write_bytes(content())
    print(len(names()),"queries with",len(HISTORY),"historical declarations and",len(DEFS+new("def|abbrev")),"definitions")
