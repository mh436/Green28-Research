"""Collect actual successful records after AuditR15; never invoke Lean."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import subprocess

from audit import inventory, IMPORTED
from check import ROOT, PARENT, GUARD, digest, require, save

def main(build,repo):
    def git(*cmd): return subprocess.check_output(["git","--no-optional-locks","-C",str(repo),*cmd])
    def blob(path): return git("show",PARENT+":"+path)
    history=json.loads((build/"run/history-latest.json").read_bytes())
    parent=json.loads(blob("R14/logs/verification.json"))
    require(git("rev-parse",PARENT+"^{tree}").decode().strip()==
            json.loads((ROOT/"review/Green28-R14-independent-review.json").read_bytes())["R14_tree"],"Parent tree mismatch")
    inherited=dict(parent["historical_project_objects"])
    inherited.update({r["module"]:{k:r[k] for k in ("source","object")} for r in parent["final_modules"]})
    for name,row in history.items():
        require(digest(blob(row["path"]))==row["source"],"Source mismatch: "+name)
        if name in inherited:
            require(all(inherited[name][k]==row[k] for k in ("object","source")),"R14 hash mismatch: "+name)
    modules=[]
    for folder in ("lean","generated"):
        for src in sorted((ROOT/folder).glob("*.lean")):
            name=src.stem
            row=json.loads((build/"run"/(name+".json")).read_bytes())
            require(row["compiler_exit"]==0 and row["source"]==digest(src.read_bytes())
                    and row["object"]==digest((build/"objects"/(name+".olean")).read_bytes())
                    and row["output"]==digest((build/"run"/(name+".txt")).read_bytes()),"Incomplete successful run: "+name)
            modules.append(row)
    audit=(build/"run/AuditR15.txt").read_bytes()
    (ROOT/"logs/audit.txt").write_bytes(audit)
    responses=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",audit.decode(),re.M)
    require([n for n,_ in responses]==[n for _,_,n in inventory()]+list(IMPORTED),"Audit mismatch")
    pairs=json.loads((ROOT/"logs/pairs.json").read_bytes())
    groups={}
    for row in pairs:
        entry=groups.setdefault(str(row["m"]+row["n"]),{"pairs":0,"rup_additions":0})
        entry["pairs"]+=1
        entry["rup_additions"]+=row["steps"]
    save(ROOT/"logs/verification.json",dict(parent=PARENT,toolchain=parent["toolchain"],
         compiler_executable_sha256=parent["compiler_executable_sha256"],guard_sha256=GUARD,
         pinned_packages=parent["pinned_packages"],historical_project_objects=history,
         historical_modules_recompiled=0,historical_sources_checked_against_parent=len(history),
         historical_objects_matched_to_r14=sum(n in inherited for n in history),
         other_objects_compared_to_second_successful_cache=sum(n not in inherited for n in history),
         certificate_zip_sha256=digest((ROOT/"review/Green28-R15-gap-certificates.zip").read_bytes()),
         certificate_groups=groups,retained_rup_additions=sum(r["steps"] for r in pairs),
         new_modules=modules,new_public_queries=len(inventory()),historical_queries=len(IMPORTED),
         axiom_lists=dict(Counter(a for _,a in responses)),peak_job_commit_bytes=max(r["slot_peak_commit_bytes"] for r in modules),
         work_threads=1,researcher_paid_api_calls=0,researcher_additional_usd=0))
    print(len(modules),"new modules and",len(history),"read-only historical objects.")

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build",type=Path,default=ROOT/".build")
    parser.add_argument("--history",type=Path,required=True)
    args=parser.parse_args()
    main(args.build,args.history)
