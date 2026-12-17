"""Materialize every R41 type and transitive axiom query in one Lean file."""
import re
from check import ROOT,require
PROOFS="""Real41 Prefix41 Rows41 Gaps41 Shape41 Axes41 Four41 Arithmetic41 Gram41 AtThree41
Late41 LateMath41 Eliminate41 Deviation41 Final41""".split()
HISTORY=["Green28R34."+n for n in ["transmit","productEntries","readings","advance","dot_read"]]
HISTORY+=["Green28R39."+n for n in ["band_of_positive","defect_square"]]
HISTORY+=["Green28R40."+n for n in ["real_ends","Book.observe","Book.probe","Book.begin_read","Book.second","quadratic_escape"]]
DEFS="""Green28.Poly Green28.Nonneg Green28.Binary Green28R29.strictValues Green28R34.LeftSet
Green28R34.Independent3 Green28R34.Cubic Green28R34.Letter Green28R38.digit Green28R40.Book
Green28R40.Input Green28R40.Shape""".split()
DEFS+=["Green28R41."+n for n in """Live Z Quiet Deviation cw sw loss""".split()]

def names():
    result=[]
    for mod in PROOFS:
        text=(ROOT/"lean"/(mod+".lean")).read_text(encoding="utf8")
        tail=re.findall(r"^theorem ([^\s(]+)",text,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",text)),"missed declaration "+mod)
        result.extend("Green28R41."+n for n in tail)
    require(len(set(result))==len(result),"duplicate declaration")
    return result

def content():
    return ("import Final41\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
        "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+names())).encode()

AUDITS={"AuditR41":content}
if __name__=="__main__":
    for key,fn in AUDITS.items():
        target=ROOT/("lean/"+key+".lean")
        if target.exists():require(target.read_bytes()==fn(),"changed audit "+key)
        else:target.write_bytes(fn())
    print(len(names()),"new and",len(HISTORY),"historical queries")
