"""Audit the R38 root interfaces and every new proof. Historical modules are imported unchanged."""
import re
from check import ROOT,require
PROOFS="Cross38 Masks38 Demand38 Fifth38 Shift38 Gap38 Spacing38 Fourth38 Catalogue38 Ratio38 Mass38".split()
HISTORY=["Green28R34."+n for n in """independent_of_check Fits.trace transmit Trace.next_joint
Trace.doubleMass Trace.slot_before Trace.early_two forced_positions exclude34 binary_of_catalogue""".split()]
DEFS="""Green28.Poly Green28.Nonneg Green28.Binary""".split()
DEFS+=["Green28R34."+n for n in """Row row04 row05 LeftSet RightSet Cubic Independent3 Fits
Listed rest WeightA WeightB System34 Trace residual""".split()]
DEFS+=["Green28R38."+n for n in "NN Pick mid Frame Four twice number".split()]

FIRST=PROOFS
FINAL="Integral38 Gram38 Both38 All38".split()
WIDE="Rigid38 Separate38 Wide38 Round38 Mixed38".split()
PROOFS=FIRST+FINAL+WIDE

def names(mods=PROOFS):
    result=[]
    for mod in mods:
        text=(ROOT/"lean"/(mod+".lean")).read_text(encoding="utf8")
        tail=re.findall(r"^theorem ([^\s(]+)",text,re.M)
        require(len(tail)==len(re.findall(r"\b(?:theorem|lemma)\s",text)),"missed declaration "+mod)
        result.extend("Green28R38."+n for n in tail)
    require(len(set(result))==len(result),"duplicate declaration")
    return result

def content():
    return ("import Mass38\n\n"+"".join("#print "+s+"\n" for s in DEFS)+
        "".join(f"#check {s}\n#print axioms {s}\n" for s in HISTORY+names(FIRST))).encode()

def closing():
    return ("import AuditR38\nimport All38\n\n#print Green28R38.BitsZ\n#print Green28R34.LastTwo\n"+
            "".join(f"#check {s}\n#print axioms {s}\n" for s in names(FINAL))).encode()

def general():
    defs=["Green28R38."+z for z in "digit admissible good Wide LinearBit".split()]
    return ("import Seal38\nimport Mixed38\n\n"+"".join("#print "+s+"\n" for s in defs)+
            "".join(f"#check {s}\n#print axioms {s}\n" for s in names(WIDE))).encode()

AUDITS={"AuditR38":content,"Seal38":closing,"General38":general}
if __name__=="__main__":
    for key,fn in AUDITS.items():
        t=ROOT/("lean/"+key+".lean")
        if t.exists():require(t.read_bytes()==fn(),"changed audit "+key)
        else:t.write_bytes(fn())
    print(len(names()),"new and",len(HISTORY),"historical queries")
