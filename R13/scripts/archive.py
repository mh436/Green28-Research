"""Verify the R13 review archive without starting Lean. --pack writes a deterministic ZIP."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo
from boundaries import data as boundary_data
from inventory import audit_name_matches, audit_text, declarations, output_rows

ROOT=Path(__file__).resolve().parents[1]
ZIP=ROOT/"Green28-R13-review.zip"
BASE="7a850d39eafe8217bc00bc6464f77d5b65de7800"
AXIOMS={"propext","Classical.choice","Quot.sound"}
def digest(v):
    return sha256(v).hexdigest()
def require(test,msg):
    if not test:
        raise ValueError(msg)
def run(*argv):
    return subprocess.check_output([sys.executable,"-X","utf8","-B",*map(str,argv)])
def payload():
    names=[".gitattributes","LICENSE.md","LICENSE-MIT","R13_REPORT.md","LEAN_VERIFICATION.md","REPRODUCE.md",
           "logs/audit.txt","logs/verification.json","logs/boundaries.json","review/contact-check.py","review/contacts.json"]
    for folder,pattern in [("lean","*.lean"),("scripts","*.py"),("proofs","*.md")]:
        names.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/folder).glob(pattern))
    return {n:(ROOT/n).read_bytes() for n in sorted(names)}
def verify(files):
    rec=json.loads(files["logs/verification.json"])
    sources={Path(n).stem:digest(v) for n,v in files.items() if n.endswith(".lean")}
    mods={m["module"]:m for m in rec["final_modules"]}
    require({n:m["source"] for n,m in mods.items()}==sources,"Source inventory or contents differ")
    require(all(m["compiler_exit"]==0 and m["job_peak_since_slot_acquisition"]["job_limit_bytes"]==8*2**30
                for m in mods.values()),"Missing successful guarded build")
    require(all(m["output"]==digest(files["logs/audit.txt"] if n=="AuditR13" else b"")
                for n,m in mods.items()),"Unexpected compiler transcript")
    require(rec["parent"]==BASE and rec["historical_modules_recompiled"]==0 and
            rec["checked_against_parent_git_blobs"]==len(rec["historical_project_objects"]),"Baseline record differs")
    require(rec["max_successful_job_commit_peak_bytes"]==max(m["job_peak_since_slot_acquisition"]["job_commit_peak_bytes"]
                for m in mods.values()),"Peak record differs")
    decl=declarations(ROOT/"lean")
    require(audit_text(ROOT/"lean").encode()==files["lean/AuditR13.lean"],"Audit source recreation differs")
    raw=files["logs/audit.txt"].decode()
    rows=output_rows(raw)
    require(len(decl)==len(rows)==rec["transitive_axiom_queries"] and all(audit_name_matches(x,n)
                and set(v.split(", "))<=AXIOMS for x,(n,v) in zip(decl,rows)),"Axiom inventory differs")
    require(dict(Counter(x["kind"] for x in decl))==rec["kinds"] and
            dict(Counter(v for _,v in rows))==rec["axiom_lists"] and sum(x["private"] for x in decl)==rec["private_theorems"],
            "Query breakdown differs")
    type_names=[line.split()[0] for line in raw.split("\n'",1)[0].splitlines() if line and not line[0].isspace()]
    require(len(type_names)==len(decl) and all(audit_name_matches(x,n) for x,n in zip(decl,type_names)),
            "Type inventory differs")
    require(boundary_data()==json.loads(files["logs/boundaries.json"]),"Independent boundary controls differ")
    require(rec["contacts_sha256"]==digest(files["review/contacts.json"]) and
            rec["contact_checker_sha256"]==digest(files["review/contact-check.py"]),"Review input differs")
    with TemporaryDirectory() as temp:
        folder=Path(temp)
        run(ROOT/"scripts/diagonals.py","--out",folder)
        regenerated={"lean/"+p.name:p.read_bytes() for p in folder.glob("*.lean")}
        require(regenerated=={k:v for k,v in files.items() if k.startswith("lean/Rows")},"Generated diagonal sources differ")
        out=folder/"contacts.json"
        stdout=run(ROOT/"review/contact-check.py",out)
        require(out.read_bytes()==files["review/contacts.json"] and json.loads(stdout)==json.loads(out.read_bytes()),
                "Supplied contact check differs")
    return len(rows),len(mods)

def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--pack",action="store_true")
    args=cli.parse_args()
    files=payload()
    queries,modules=verify(files)
    manifest="".join(f"{digest(v)}  {n}\n" for n,v in files.items()).encode()
    if args.pack:
        (ROOT/"SHA256SUMS").write_bytes(manifest)
    require(manifest==(ROOT/"SHA256SUMS").read_bytes(),"File inventory or content hash differs")
    files["SHA256SUMS"]=manifest
    if args.pack:
        with ZipFile(ZIP,"w") as z:
            for n,v in sorted(files.items()):
                entry=ZipInfo("Green28-R13/"+n,(1980,1,1,0,0,0))
                entry.create_system=3
                entry.external_attr=0o100644<<16
                z.writestr(entry,v,compress_type=ZIP_DEFLATED,compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.is_file():
        with ZipFile(ZIP) as z:
            require(sorted(z.namelist())==sorted("Green28-R13/"+p for p in files),"ZIP inventory differs")
            require(all(z.read("Green28-R13/"+n)==v for n,v in files.items()),"ZIP contents differ")
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP checksum differs")
    print(f"{len(files)} files including manifest; {modules} successful module records; {queries} types and axiom outputs; exact replay passed. Lean processes started: 0.")

if __name__=="__main__":
    main()
