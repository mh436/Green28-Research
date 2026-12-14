"""Freeze the actual guarded compiler diagnostics and the public-parent dependency closure."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import subprocess

from audit import names, HISTORY
from check import historical_source, supplement, R17_MANIFEST, ROOT, PARENT, GUARD, ALLOWED, require, save, digest, imports

def freeze(config):
    conf=json.loads(config.read_bytes())
    run=ROOT/".build/run"
    out=ROOT/"logs"
    git=["git","--no-optional-locks","-C",conf["history"]]
    batch={}
    def blob(key):
        if key in batch:return batch[key]
        return subprocess.check_output(git+["show",PARENT+":"+key])
    parent=blob("R26/logs/verification.json")
    old=json.loads(parent)
    prior=dict(old["historical_project_objects"])
    prior.update({v["module"]:v for v in old["new_modules"]})
    prior.update(supplement(blob))
    history=json.loads((run/"history-latest.json").read_bytes())
    paths=[v["path"] for v in history.values() if not v["path"].startswith("mathlib:")]
    raw=subprocess.check_output(git+["cat-file","--batch"],input="".join(PARENT+":"+p+"\n" for p in paths).encode())
    cursor=0
    for key in paths:
        end=raw.index(b"\n",cursor)
        header=raw[cursor:end].split()
        require(len(header)==3 and header[1]==b"blob","Bad historical source "+key)
        cursor=end+1+int(header[2])
        batch[key]=raw[end+1:cursor]
        require(raw[cursor:cursor+1]==b"\n","Unexpected historical output")
        cursor+=1
    require(cursor==len(raw),"Unparsed historical output")
    local={p.stem:p for folder in ("lean","generated") for p in (ROOT/folder).glob("*.lean")}
    generated={}
    for p in (ROOT/"generated").glob("*.lean"):
        m=re.match(r"^Case(\d+)x(\d+)K18",p.stem)
        require(m,"Unexpected generated input "+p.name)
        generated[p.stem]=dict(source=digest(p.read_bytes()),bytes=p.stat().st_size,sector=m[1]+"-"+m[2])
    save(out/"generated.json",generated)
    records=[]
    for module,p in sorted(local.items()):
        rec=json.loads((run/(module+".json")).read_bytes())
        require(rec["source"]==digest(p.read_bytes()) and
                rec["object"]==digest((ROOT/".build/objects"/(module+".olean")).read_bytes()) and
                rec["output"]==digest((run/(module+".txt")).read_bytes()),"New kernel record "+module)
        records.append(rec)
    for n,r in history.items():
        require(all(prior[n][k]==r[k] for k in ("source","object")) and digest(historical_source(conf,blob,r["path"]))==r["source"],
                "Historical source/object "+n)
        rel=Path(*n.split(".")).with_suffix(".olean")
        require(any((Path(p)/rel).is_file() and digest((Path(p)/rel).read_bytes())==r["object"]
                    for p in conf["object_roots"]),"Historical object bytes "+n)
    visited=set()
    def closure(n):
        if n in visited:return
        visited.add(n)
        src=local[n].read_bytes() if n in local else historical_source(conf,blob,history[n]["path"])
        for mod in imports(src):
            if mod in local or mod in prior:closure(mod)
            else:require(mod.startswith(("Mathlib","Batteries","Lean","Std","Init","Aesop","Qq","ProofWidgets",
                                         "Plausible","ImportGraph")),"Unmapped dependency "+mod)
    closure("AuditR27")
    require(visited==set(local)|set(history),"Audit must reach every project module")
    raw=(run/"AuditR27.txt").read_bytes()
    (out/"audit.txt").write_bytes(raw)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw.decode(),re.M)
    require([n for n,_ in queries]==names() and all(not b or set(b.split(", "))<=ALLOWED for _,b in queries),"Wrong axiom queries")
    diag={}
    for p in sorted((out/"failures").glob("*.json")):
        r=json.loads(p.read_bytes())
        original=(run/(p.stem+".original.txt")).read_bytes()
        require(digest(original)==r["output"],"Original diagnostic differs")
        s=original.decode()
        for src,tgt in [(ROOT,"<R27>"),(Path(conf["packages"]),"<PACKAGES>"),(ROOT.parent,"<WORKSPACE>")]:
            s=s.replace(str(src.resolve()),tgt).replace(src.resolve().as_posix(),tgt)
        portable=s.encode()
        p.with_suffix(".txt").write_bytes(portable)
        diag[p.stem]={"raw_sha256":digest(original),"portable_sha256":digest(portable),"raw_bytes":len(original)}
    save(out/"diagnostics-index.json",diag)
    all_runs=records+[json.loads(p.read_bytes()) for p in (out/"failures").glob("*.json")]
    save(out/"verification.json",dict(parent=PARENT,supplement_R17=R17_MANIFEST,parent_verification_sha256=digest(parent),toolchain=old["toolchain"],
        pinned_packages=old["pinned_packages"],compiler_executable_sha256=old["compiler_executable_sha256"],
        work_threads=1,guard_sha256=GUARD,historical_project_objects=history,historical_modules_recompiled=0,
        new_modules=records,number_of_project_modules=len(records),historical_queries=len(HISTORY),public_queries=len(queries),
        axiom_lists=dict(Counter(b for _,b in queries)),failed_inputs=len(diag),
        successful_peak_bytes=max(r["slot_peak_commit_bytes"] for r in records),
        all_attempt_peak_bytes=max(r["slot_peak_commit_bytes"] for r in all_runs),
        observed_job_limits_bytes=sorted({r["limit_bytes"] for r in all_runs}),
        observed_reserves_bytes=sorted({r["reserve_bytes"] for r in all_runs})))
    print(len(records),"new modules,",len(history),"old objects,",len(queries),"queries,",len(diag),"retained diagnostics.")

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("config",type=Path)
    freeze(ap.parse_args().config)
