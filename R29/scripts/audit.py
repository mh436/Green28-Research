"""Generate transitive queries for the eleven R29 proof modules."""
import re
from check import ROOT
HISTORY=["Green28R21.normalized_masks","Green28R21.mix_top",
         "Green28R22.normalized_quartic_geometry","Green28R22.near_double",
         "Green28R26.single_fraction_ten","Green28R27.counted_size","Green28R27.two_positions"]
PROOFS=["Length29","Fresh29","Ends29","Middle29","Three29","Ternary29","Starts29","Doubles29","PairedRows29","Support29","Strict29"]
def names():
    return HISTORY+["Green28R29."+n for file in PROOFS for n in
        re.findall(r"^theorem ([\w.]+)",(ROOT/"lean"/(file+".lean")).read_text(encoding="utf8"),re.M)]
def content():
    defs=["Green28.Poly","Green28.Binary","Green28.Nonneg","Green28R17.fracs","Green28R17.weightValues",
          "Green28R29.strictPositions","Green28R29.strictValues","Green28R29.alpha","Green28R29.beta","Green28R29.SideCount"]
    return ("import Strict29\n\n"+"".join("#print "+n+"\n" for n in defs)+
        "\n".join(f"#check {n}\n#print axioms {n}" for n in names())+"\n").encode()
if __name__=="__main__":
    (ROOT/"lean/AuditR29.lean").write_bytes(content())
    print(len(names()),"queries including",len(HISTORY),"historical declarations")
