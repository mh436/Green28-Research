"""Freeze successful new module records after the public audit has run."""
import argparse, gzip, json, re, subprocess
from pathlib import Path
from collections import Counter
from audit import case,SECTORS,names,HISTORICAL
from check import ROOT, PARENT, GUARD, save, require, digest

def freeze(config):
    conf=json.loads(config.read_bytes());run=ROOT/".build/run"
    parent=json.loads(subprocess.check_output(["git","-C",conf["history"],"show",PARENT+":R15/logs/verification.json"]))
    rows=[]
    sources=sorted(p for d in ("lean","generated","compact") for p in (ROOT/d).glob("*.lean"))
    for p in sources:
        rec=json.loads((run/(p.stem+".json")).read_bytes())
        require(rec["source"]==digest(p.read_bytes()) and rec["object"]==digest((ROOT/".build/objects"/(p.stem+".olean")).read_bytes()),"Missing current verification: "+p.stem)
        rows.append(rec)
    require(len(rows)==len({p["module"] for p in rows}),"Repeated module")
    raw=(run/"AuditR16.txt").read_bytes();(ROOT/"logs/audit.txt").write_bytes(raw)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw.decode(),re.M)
    require([n for n,_ in queries]==names(),"Audit inventory")
    historical=json.loads((run/"history-latest.json").read_bytes())
    previous=json.loads(subprocess.check_output(["git","-C",conf["history"],"show",PARENT+":R14/logs/verification.json"]))
    r15=set(parent["historical_project_objects"]) | {x["module"] for x in parent["new_modules"]}
    r14=set(previous["historical_project_objects"])
    provenance=Counter("r15_manifest" if n in r15 else "r14_manifest" if n in r14 else "older_success_and_second_object" for n in historical)
    sizes=[]
    for r,c in SECTORS:
        if (r,c)==(3,3):sizes.append(dict(r=r,c=c,method="direct interior cell"));continue
        path=ROOT/f"evidence/{r:02}-{c:02}-k16.json.gz"
        d=json.loads(gzip.decompress(path.read_bytes()))
        sizes.append(dict(r=r,c=c,method="real clauses and kernel-checked RUP",module=case(r,c),
                          roots=len(d["base"]),rup=len(d["steps"]),rule_counts=dict(Counter(t[0] for _,t,_ in d["base"])),sha256=digest(path.read_bytes())))
    save(ROOT/"logs/size-pairs.json",sizes)
    save(ROOT/"logs/verification.json",dict(parent=PARENT,toolchain=parent["toolchain"],work_threads=1,
         guard_sha256=GUARD,compiler_executable_sha256=parent["compiler_executable_sha256"],pinned_packages=parent["pinned_packages"],
         historical_modules_recompiled=0,historical_project_objects=historical,historical_provenance=dict(provenance),
         new_modules=rows,public_r16_queries=len(queries)-len(HISTORICAL),historical_queries=len(HISTORICAL),
         axiom_lists=dict(Counter(a for _,a in queries)),retained_rup_additions=sum(row.get("rup",0) for row in sizes),
         retained_root_clauses=sum(row.get("roots",0) for row in sizes),
         peak_job_commit_bytes=max(m["slot_peak_commit_bytes"] for m in rows)))
    print(len(rows),"modules;",len(queries),"queries")
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("config",type=Path)
    freeze(p.parse_args().config)
