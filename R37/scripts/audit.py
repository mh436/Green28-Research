"""Audit the R37 root interfaces and every new proof. Historical modules are imported unchanged."""
import re
from check import ROOT,require
from make import BATCHES
PROOFS=["Sizes37",*BATCHES,"Catalog37","Bridge37","Pairs37","Main37","Tight37","Strict37"]
HISTORY="""Green28R27.combined_deficit Green28R29.no_single_through_25
Green28R31.orientation_bound Green28R31.mass_threshold Green28R31.realize
Green28R31.catalog_closed Green28R31.fair_of_cover_at Green28R28.unique_of_bits
Green28R32.affine_pair Green28R32.small_real Green28R33.fair_of_support_card_le_nineteen""".split()
DEFS="""Green28.Poly Green28.Nonneg Green28.Binary Green28.Fair Green28R06.Normalized
Green28R17.fracs Green28R17.units Green28R29.strictPositions Green28R29.strictValues""".split()
DEFS+=["Green28R31."+s for s in
       "Row Pattern rowValue holds Impossible occupied cells Letter letters tag weight Occurs Side Sizes Candidate CoverAt catalog".split()]
DEFS+=["Green28R37."+s for s in
       "Window Diagram extra family Hole Covers Prior Extension Pairs".split()]
DEFS+=[("Green28R31" if i<25 else "Green28R37")+f".shape{i:02d}" for i in range(58)]

def names():
    result=[]
    for mod in PROOFS:
        text=(ROOT/"lean"/(mod+".lean")).read_text(encoding="utf8")
        tail=re.findall(r"^theorem ([^\s(]+)",text,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",text)),"missed declaration "+mod)
        result.extend("Green28R37."+n for n in tail)
    require(len(set(result))==len(result),"duplicate declaration")
    return result

def content():
    return ("import Main37\nimport Strict37\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
        "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+names())).encode()

if __name__=="__main__":
    t=ROOT/"lean/AuditR37.lean"
    if t.exists():require(t.read_bytes()==content(),"changed audit")
    else:t.write_bytes(content())
    print(len(names()),"new and",len(HISTORY),"historical queries")
