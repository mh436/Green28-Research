"""Generate the R30 audit from all named results in dependency order."""
import re
from check import ROOT
HISTORY=["Green28R17.mem_fracs","Green28R17.fracs_shift","Green28R17.split_lowest",
         "Green28R21.factor_integral","Green28R27.first_deficit","Green28R27.last_deficit",
         "Green28R29.strict_eq"]
PROOFS=["Coefficient30","Prefix30","Descent30","Power30","Binomial30","Contacts30",
        "Shift30","Products30","Reduce30","TwoPositions30"]
DEFS=["Green28.Poly","Green28.Binary","Green28.Nonneg","Green28R17.units","Green28R17.fracs",
      "Green28R17.weightValues","Green28R22.slot","Green28R29.strictPositions","Green28R29.strictValues"]
def declarations(pattern):
    return ["Green28R30."+n for file in PROOFS for n in
            re.findall(pattern,(ROOT/"lean"/(file+".lean")).read_text(encoding="utf8"),re.M)]
def names():
    return HISTORY+declarations(r"^theorem ([\w.]+)")
def content():
    defs=DEFS+declarations(r"^(?:def|abbrev) ([\w.]+)")
    return ("import TwoPositions30\nimport Shift30\nimport Binomial30\n\n"+
            "".join("#print "+n+"\n" for n in defs)+
            "\n".join(f"#check {n}\n#print axioms {n}" for n in names())+"\n").encode()
if __name__=="__main__":
    (ROOT/"lean/AuditR30.lean").write_bytes(content())
    print(len(names()),"queries including",len(HISTORY),"historical declarations")
