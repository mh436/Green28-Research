"""Replay the finite controls, regenerate sources, and verify or pack the compact R18 review ZIP."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from audit import content as audit_source, names, HISTORY
from check import ALLOWED,DENIED,GUARD,PARENT,ROOT,digest,require
from controls import measure
from partner_controls import check as partner_controls
from cores import files as core_files
from scalars import files as scalar_files

DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R18_REPORT.md","REPRODUCE.md",
           "LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
ZIP=ROOT/"Green28-R18-review.zip"

def payload():
    files=list(DOCUMENTS)
    for folder in ("evidence","generated","lean","logs","proofs","review","scripts"):
        files.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/folder).rglob("*")
                     if p.is_file() and "__pycache__" not in p.parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(files)}

def verify(data,regen):
    require(digest(data["scripts/lean_guard.py"])==GUARD,"Guard digest")
    l=json.loads(data["logs/verification.json"])
    require((l["parent"],l["guard_sha256"],l["work_threads"],l["historical_modules_recompiled"])==
            (PARENT,GUARD,1,0),"Incorrect recorded baseline or job")
    require(l["historical_queries"]==len(HISTORY),"Historical query count")
    require(json.loads(data["review/Green28-R17-independent-review.json"])["candidate"]==
            "3c89d351e707a936dcf54b890b4089961874c74b","R17 mathematical candidate")
    handoff=json.loads(data["logs/handoff.json"])
    require(handoff["public_parent"]==PARENT and all(digest(data["review/"+k])==h
            for k,h in handoff["review_inputs_sha256"].items()),"Review handoff bindings")
    src={Path(k).stem:digest(b) for k,b in data.items() if k.endswith(".lean")}
    rec={r["module"]:r for r in l["new_modules"]}
    require(len(src)==l["number_of_project_modules"]==len(rec)==len(l["new_modules"]) and set(src)==set(rec),"Source inventory")
    require(not (set(src)&set(l["historical_project_objects"])),"A new module shadows a parent input")
    require(all(rec[n]["source"]==h and rec[n]["compiler_exit"]==0 for n,h in src.items()),"Source/compile binding")
    require(all(not re.search(DENIED,b.decode()) for k,b in data.items() if k.endswith(".lean")),"Unexpected trust primitive")
    require(data["lean/AuditR18.lean"]==audit_source(),"Audit module")
    raw=data["logs/audit.txt"]
    parsed=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw.decode(),re.M)
    require([n for n,_ in parsed]==names() and len(parsed)==l["public_queries"] and
            all(not a or set(a.split(", "))<=ALLOWED for _,a in parsed) and
            dict(Counter(a for _,a in parsed))==l["axiom_lists"],"Declaration or axiom inventory")
    headers=[line.split()[0].split(".{")[0] for line in raw.decode().split("\n'",1)[0].splitlines()
             if line and not line[0].isspace()]
    require(headers==names(),"Declaration type inventory")
    require(all(r["output"]==digest(raw if n=="AuditR18" else b"") for n,r in rec.items()),"Compiler transcripts")
    diag=json.loads(data["logs/diagnostics-index.json"])
    require(len(diag)==l["failed_inputs"],"Failure inventory")
    runs=list(rec.values())
    for key,d in diag.items():
        r=json.loads(data["logs/failures/"+key+".json"])
        require(r["output"]==d["raw_sha256"] and digest(data["logs/failures/"+key+".txt"])==d["portable_sha256"],"Diagnostic binding")
        runs.append(r)
    require(all(0<r["slot_peak_commit_bytes"]<=r["limit_bytes"] and (
        0<r["limit_bytes"]<=8*2**30 and r["reserve_bytes"]>=8*2**30 or
        r["limit_bytes"]==12*2**30 and r["reserve_bytes"]==16*2**30) for r in runs),"Guard limits")
    require(max(r["slot_peak_commit_bytes"] for r in runs)==l["all_attempt_peak_bytes"],"Aggregate job peak")
    report,controls=measure()
    require(report==json.loads(data["evidence/controls.json"]) and
            json.loads(json.dumps(controls))==json.loads(data["evidence/deleted-rows.json"]),"Real-row controls")
    require(len(controls)==33 and len(report["cases"])==9,"Finite evidence counts")
    require(partner_controls()==json.loads(data["evidence/partner-controls.json"]),"Unbounded-theorem regression control")
    if regen:
        cores,stats=core_files()
        generated={"generated/"+k+".lean":v.encode() for k,v in {**scalar_files(),**cores}.items()}
        require(generated=={k:b for k,b in data.items() if k.startswith("generated/")},"Source regeneration")
        require([c[0] for c in stats]==[5,2,2,13,2,2,2,2,3] and sum(c[2] for c in stats)==13,"Finite proof shape")
    return f"{len(src)} new modules, {len(parsed)} type/axiom pairs, 9 contradictions and 33 deletion controls"

def run(pack,regenerate):
    require(__debug__,"Run Python with assertions enabled")
    data=payload()
    result=verify(data,regenerate)
    manifest="".join(f"{digest(b)}  {k}\n" for k,b in data.items()).encode()
    if pack:(ROOT/"SHA256SUMS").write_bytes(manifest)
    require((ROOT/"SHA256SUMS").read_bytes()==manifest,"Manifest differs")
    data["SHA256SUMS"]=manifest
    if pack:
        with ZipFile(ZIP,"w") as z:
            for k,b in sorted(data.items()):
                entry=ZipInfo("Green28-R18/"+k,(1980,1,1,0,0,0))
                entry.create_system=3
                entry.external_attr=0o100644<<16
                z.writestr(entry,b,compress_type=ZIP_DEFLATED,compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.exists():
        with ZipFile(ZIP) as z:
            require(sorted(z.namelist())==sorted("Green28-R18/"+k for k in data),"ZIP inventory")
            require(all(z.read("Green28-R18/"+k)==b for k,b in data.items()),"ZIP contents")
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP digest")
    print(f"{len(data)} entries; {result}; zero Lean processes started.")

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--pack",action="store_true")
    p.add_argument("--regenerate",action="store_true")
    a=p.parse_args()
    run(a.pack,a.regenerate)
