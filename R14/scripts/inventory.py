"""Inventory and emit checks for every explicitly named R14 theorem and definition."""
from pathlib import Path
import argparse
import re

ROOT = Path(__file__).resolve().parents[1]
AUDIT = "AuditR14"
DECL = re.compile(r"^(private )?(theorem|def|abbrev|structure) ([\w.]+)", re.M)

def declarations(lean):
    found=[]
    for src in sorted(lean.glob("*.lean")):
        if src.stem==AUDIT:
            continue
        code=src.read_text(encoding="utf8")
        namespace,=re.findall(r"^namespace (\S+)$",code,re.M)
        for match in DECL.finditer(code):
            private,kind,name=match.groups()
            full=namespace+"."+name
            found.append(dict(module=src.stem,kind=kind,private=bool(private),full=full,
                              query=name if private else full))
    if len(found)!=len(set(x["query"] for x in found)):
        raise ValueError("Ambiguous query name")
    return found

def audit_text(lean):
    items=declarations(lean)
    lines=["import "+mod for mod in sorted({x["module"] for x in items})]+[""]
    for x in items:
        if x["private"]:
            lines+=["open private "+x["query"]+" from "+x["module"]]
    for cmd in ("#check ","#print axioms "):
        lines+=[""]+[cmd+x["query"] for x in items]
    return "\n".join(lines)+"\n"

def output_rows(raw):
    return re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw,re.M)

def audit_name_matches(item,name):
    if item["private"]:
        # Lean may print either the private kernel name or the opened local alias.
        return name in {item["full"],item["query"]} or (
            name.startswith("_private."+item["module"]+".") and name.endswith("."+item["full"]))
    return name==item["full"]

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean",type=Path,default=ROOT/"lean")
    parser.add_argument("--out",type=Path,default=ROOT/"lean"/(AUDIT+".lean"))
    args=parser.parse_args()
    args.out.write_bytes(audit_text(args.lean).encode())
