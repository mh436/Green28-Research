"""Verify hashes, proof sources, audits and counters without launching Lean or contacting a service."""
import argparse
from collections import Counter
import gzip
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED

from audit import content,names,SECTORS
from chain_counts import counts
from check import ALLOWED,DENIED,GUARD,PARENT,ROOT,digest,require
from compact_lean import generate as compact
from corner_controls import controls
from sector_lean import generate as explicit
from rup_check import verify as verify_rup

ZIP=ROOT/"Green28-R16-review.zip"
ORIGINAL="cafe004f92bb12bcba8af98651fefd3f40de17242cacd801dc057bed820323dc"
EXPLICIT={(3,4),(3,5),(3,6),(4,4),(4,5)}

def payload():
    files=[".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R16_REPORT.md","REPRODUCE.md",
           "LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json"]
    for folder in ("lean","generated","compact","evidence","review","scripts","logs","proofs"):
        files.extend(f.relative_to(ROOT).as_posix() for f in (ROOT/folder).iterdir() if f.is_file())
    return {f:(ROOT/f).read_bytes() for f in sorted(files)}

def verify(data,regenerate):
    log=json.loads(data["logs/verification.json"])
    records={m["module"]:m for m in log["new_modules"]}
    src={Path(k).stem:digest(b) for k,b in data.items() if k.endswith(".lean")}
    require(len(src)==sum(k.endswith(".lean") for k in data),"Duplicate Lean module names")
    require(src=={k:v["source"] for k,v in records.items()},"Source and successful module inventories differ")
    require(all(not re.search(DENIED,b.decode()) for k,b in data.items() if k.endswith(".lean")),"Unexpected proof escape")
    require(log["parent"]==PARENT and log["guard_sha256"]==GUARD and log["historical_modules_recompiled"]==0,"Baseline or guard")
    require(all(x["compiler_exit"]==0 and x["limit_bytes"]==8*2**30 and 0<x["slot_peak_commit_bytes"]<=x["limit_bytes"]
                and x["reserve_bytes"]>=8*2**30 for x in records.values()),"Guarded verification record")
    require(log["peak_job_commit_bytes"]==max(x["slot_peak_commit_bytes"] for x in records.values()),"Peak mismatch")
    require(content()==data["lean/AuditR16.lean"],"Audit input")
    raw=data["logs/audit.txt"]
    require(all(x["output"]==digest(raw if n=="AuditR16" else b"") for n,x in records.items()),"Audit output hash")
    reports=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw.decode(),re.M)
    require([n for n,_ in reports]==names() and all(not a or set(a.split(", "))<=ALLOWED for _,a in reports),"Dependency list")
    type_names=[line.split()[0].split(".{")[0] for line in raw.decode().split("\n'",1)[0].splitlines() if line and not line[0].isspace()]
    require(type_names==names(),"Type and audit inventories differ")
    original="review/Green28-R16-support-evidence.zip"
    require(digest(data[original])==ORIGINAL and data[original+".sha256"].decode().split()==[ORIGINAL,Path(original).name],"Review evidence checksum")
    require(json.loads(data["review/Green28-R15-independent-review.json"])["candidate"]==PARENT,"Historical review")
    with ZipFile(ROOT/original) as z:
        summary=json.loads(z.read("summary.json"))
    require({k:v for k,v in summary.items() if k!="by_factor_sizes"}==json.loads(data["logs/external-replay.json"]),"Independent frontier replay")
    require(counts()==json.loads(data["logs/chain-counts.json"]),"Unit and monotone path counts")
    require(json.loads(json.dumps(controls()))==json.loads(data["logs/corner-controls.json"]),"Small integer corner controls")
    column=json.loads(data["logs/size-pairs.json"])
    require([(x["r"],x["c"]) for x in column]==SECTORS,"Size range")
    totals=Counter()
    weight_rows=[]
    rejected=None
    with TemporaryDirectory() as t:
        work=Path(t)
        for row in column:
            r,c=row["r"],row["c"]
            if (r,c)==(3,3):
                require(row["method"]=="direct interior cell","Direct sector")
                continue
            path=ROOT/f"evidence/{r:02}-{c:02}-k16.json.gz"
            raw_cert=data[path.relative_to(ROOT).as_posix()]
            D=json.loads(gzip.decompress(raw_cert))
            verify_rup(D)
            if rejected is None:
                last_id,last_clause,_=D["steps"][-1]
                broken=dict(D,steps=[*D["steps"][:-1],[last_id,last_clause,[]]])
                try: verify_rup(broken)
                except ValueError as exc: rejected=str(exc)
                else: raise ValueError("Incomplete final implication was accepted")
            require((D["r"],D["c"],D["K"])==(r,c,16) and D["steps"][-1][1]==[],"Certificate header or final clause")
            require(digest(raw_cert)==row["sha256"] and len(D["steps"])==row["rup"] and len(D["base"])==row["roots"],"Certificate counts")
            require(Counter(rule[0] for _,rule,_ in D["base"])==row["rule_counts"],"Mathematical root kinds")
            for index,rule,literals in D["base"]:
                if rule[0]=="weight":
                    require((r,c)==(5,6),"Unexpected location of a weight obstruction")
                    weight_rows.append(dict(root=index,indices=rule[1:],arity=len(literals)))
            totals.update({"certificates":1,"rup":len(D["steps"]),"roots":len(D["base"])})
            if regenerate:
                if (r,c) in EXPLICIT: explicit(path,work/"generated")
                else: compact(path,work/"compact")
        if regenerate:
            rebuilt={p.relative_to(work).as_posix():p.read_bytes() for p in work.rglob("*.lean")}
            expected={k:v for k,v in data.items() if k.startswith(("compact/","generated/"))}
            require(rebuilt==expected,"Generated source differs from archived bytes")
    require(totals["rup"]==log["retained_rup_additions"] and totals["roots"]==log["retained_root_clauses"],"Proof totals")
    require(weight_rows==json.loads(data["logs/weight-roots.json"]),"Geometric candidate and weight witnesses")
    require(dict(certificates=totals["certificates"],rup_additions=totals["rup"],erased_final_hints="rejected",
                 diagnostic=rejected)==json.loads(data["logs/rup-replay.json"]),"RUP replay and negative control")
    return f"{len(records)} new modules; {len(reports)} public types and dependency lists; 30 size pairs; {totals['rup']} RUP steps"

def run(pack=False,regenerate=False):
    data=payload();result=verify(data,regenerate)
    manifest="".join(f"{digest(b)}  {k}\n" for k,b in data.items()).encode()
    if pack:(ROOT/"SHA256SUMS").write_bytes(manifest)
    require((ROOT/"SHA256SUMS").read_bytes()==manifest,"Payload checksums")
    data["SHA256SUMS"]=manifest
    if pack:
        with ZipFile(ZIP,"w") as z:
            for k,b in sorted(data.items()):
                entry=ZipInfo("Green28-R16/"+k,(1980,1,1,0,0,0))
                entry.create_system=3;entry.external_attr=0o100644<<16
                z.writestr(entry,b,compress_type=ZIP_DEFLATED,compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.exists():
        with ZipFile(ZIP) as z:
            require(sorted(z.namelist())==sorted("Green28-R16/"+k for k in data),"ZIP inventory")
            require(all(z.read("Green28-R16/"+k)==v for k,v in data.items()),"ZIP content")
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP checksum")
    print(f"{len(data)} entries; {result}; zero Lean processes started.")

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--pack",action="store_true");cli.add_argument("--regenerate",action="store_true")
    args=cli.parse_args();run(args.pack,args.regenerate)
