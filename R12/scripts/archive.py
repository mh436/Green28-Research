"""Verify the R12 evidence without starting Lean. --pack creates the local review ZIP."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

ROOT=Path(__file__).resolve().parents[1]
ZIP=ROOT/"Green28-R12-review.zip"
def hash_bytes(data):
    return sha256(data).hexdigest()
def run(*args):
    return subprocess.check_output([sys.executable,"-X","utf8","-B",*map(str,args)])
def items():
    paths=[".gitattributes","R12_REPORT.md","LEAN_VERIFICATION.md","REPRODUCE.md","LICENSE-MIT","LICENSE.md"]
    paths+=["review/central-check.py","review/central-certificate.json","review/R11-independent-review.json",
            "logs/audit.txt","logs/trees.json","logs/verification.json","logs/row-enumeration.json","logs/reviewer-replay.json"]
    for folder,glob in (("lean","*.lean"),("generated","*.lean"),("scripts","*.py"),("proofs","*.md")):
        paths+=sorted(p.relative_to(ROOT).as_posix() for p in (ROOT/folder).glob(glob) if p.is_file())
    return {p:(ROOT/p).read_bytes() for p in sorted(paths)}

def verify_evidence(data):
    record=json.loads(data["logs/verification.json"])
    expected=re.findall(r"^#print axioms (\S+)$",data["generated/AuditR12.lean"].decode(),re.M)
    names=["Green28R12."+n for k,v in data.items() if k.endswith(".lean")
           for n in re.findall(r"^theorem ([\w.]+)",v.decode(),re.M)]
    raw=data["logs/audit.txt"]
    rows=re.findall(r"^'([^']+)' depends on axioms: \[([^\]]+)\]$",raw.decode(),re.M)
    if (len(names)!=len(set(names)) or sorted(names)!=sorted(expected) or [k for k,_ in rows]!=expected
            or len(rows)!=record["public_axiom_queries"] or dict(Counter(v for _,v in rows))!=record["axiom_lists"]
            or any(set(v.split(", "))-{"propext","Classical.choice","Quot.sound"} for _,v in rows)):
        raise ValueError("Unexpected type or axiom inventory")
    all_modules={Path(k).stem:hash_bytes(v) for k,v in data.items() if k.endswith(".lean")}
    saved={m["module"]:m for m in record["final_modules"]}
    if set(saved)!=set(all_modules) or any(saved[n]["source"]!=s or saved[n]["compiler_exit"] for n,s in all_modules.items()):
        raise ValueError("Module inventory or source differs")
    if saved["AuditR12"]["output"]!=hash_bytes(raw): raise ValueError("Audit transcript differs")
    with TemporaryDirectory() as tmp:
        t=Path(tmp); regen=t/"generated"
        run(ROOT/"scripts/generate.py","--out",regen,"--coverage",t/"trees.json")
        recreated={"generated/"+p.name:p.read_bytes() for p in regen.glob("*.lean")}
        if recreated!={k:v for k,v in data.items() if k.startswith("generated/")} or (t/"trees.json").read_bytes()!=data["logs/trees.json"]:
            raise ValueError("Tree or dispatcher regeneration differs")
        run(ROOT/"scripts/enumerate_rows.py","--out",t/"row.json")
        if (t/"row.json").read_bytes()!=data["logs/row-enumeration.json"]:
            raise ValueError("Independent row enumeration differs")
        stdout=json.loads(run(ROOT/"review/central-check.py","--output",t/"review.json"))
        if (stdout!=json.loads(data["logs/reviewer-replay.json"])["stdout"] or
                json.loads((t/"review.json").read_bytes())!=json.loads(data["review/central-certificate.json"])):
            raise ValueError("Original two-stride enumeration differs")
    return len(rows)

def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--pack",action="store_true");args=cli.parse_args()
    data=items(); queries=verify_evidence(data)
    manifest="".join(f"{hash_bytes(v)}  {k}\n" for k,v in data.items()).encode()
    if args.pack: (ROOT/"SHA256SUMS").write_bytes(manifest)
    if manifest!=(ROOT/"SHA256SUMS").read_bytes(): raise ValueError("Manifest differs")
    files={**data,"SHA256SUMS":manifest}
    if args.pack:
        with ZipFile(ZIP,"w") as z:
            for k,v in sorted(files.items()):
                info=ZipInfo("Green28-R12/"+k,(1980,1,1,0,0,0))
                info.create_system=3; info.external_attr=0o100644<<16
                z.writestr(info,v,compress_type=ZIP_DEFLATED,compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{hash_bytes(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.is_file():
        with ZipFile(ZIP) as z:
            if sorted(z.namelist())!=sorted("Green28-R12/"+k for k in files): raise ValueError("ZIP inventory differs")
            if any(z.read("Green28-R12/"+k)!=v for k,v in files.items()): raise ValueError("ZIP contents differ")
        if ZIP.with_suffix(".zip.sha256").read_text().split()!=[hash_bytes(ZIP.read_bytes()),ZIP.name]:
            raise ValueError("ZIP checksum differs")
        print(hash_bytes(ZIP.read_bytes()),ZIP.name)
    print(f"Checked {len(data)} files, {queries} recorded axiom queries, eight regenerated modules and both enumeration implementations. No compiler started.")

if __name__=="__main__":main()
