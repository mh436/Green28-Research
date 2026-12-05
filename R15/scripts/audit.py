"""Produce the public type and transitive-axiom queries directly from the R15 sources."""
import argparse
from pathlib import Path
import re

ROOT=Path(__file__).resolve().parents[1]
IMPORTED=("Green28R06.fair_through_twenty_one","Green28R14.fifth_two_blocks_k")

def inventory(root=ROOT):
    declarations=[]
    for folder in ("generated","lean"):
        for path in sorted((root/folder).glob("*.lean")):
            if path.stem=="AuditR15": continue
            src=path.read_text(encoding="utf8")
            namespace,=re.findall(r"^namespace (\S+)$",src,re.M)
            declarations.extend((path.stem,kind,namespace+"."+name) for kind,name in
                                re.findall(r"^(def|theorem|abbrev|structure)\s+([\w.]+)",src,re.M))
    return declarations

def content(root=ROOT):
    names=[item[2] for item in inventory(root)]+list(IMPORTED)
    if len(set(names))!=len(names): raise ValueError("Duplicate queries")
    return ("\n".join(["import FifthPositive","import FifthThreshold","import GapControl","",
                     *["#check "+n for n in names],"",*["#print axioms "+n for n in names]])+"\n").encode()

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out",type=Path,default=ROOT/"lean/AuditR15.lean")
    args=parser.parse_args()
    args.out.write_bytes(content())
    print(len(inventory()),"new public declarations and",len(IMPORTED),"historical queries.")
