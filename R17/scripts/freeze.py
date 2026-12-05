"""Bind current sources, old and new kernel objects, certificates and actual diagnostics."""
import argparse
from collections import Counter
import gzip
import json
from pathlib import Path
import re
import subprocess

from assemble import PAIRS, case
from audit import names, HISTORY
from check import ROOT, PARENT, GUARD, UPSTREAM, UPSTREAM_PATH, digest, require, save


def sanitize(raw, config):
    text=raw.decode()
    paths=[(ROOT,"<R17>"),(Path(config["packages"]),"<PACKAGES>"),(ROOT.parent,"<WORKSPACE>")]
    for p,replacement in sorted(paths,key=lambda v:-len(str(v[0]))):
        text=text.replace(str(p.resolve()),replacement).replace(p.resolve().as_posix(),replacement)
    return text.encode()


def freeze(config_path):
    conf=json.loads(config_path.read_bytes())
    run=ROOT/".build/run"
    def blob(name):
        return subprocess.check_output(["git","--no-optional-locks","-C",conf["history"],"show",PARENT+":"+name])
    parent_bytes=blob("R16/logs/verification.json")
    parent=json.loads(parent_bytes)
    sources=sorted(p for d in ("lean","generated") for p in (ROOT/d).glob("*.lean"))
    src=ROOT/".build/upstream"/(UPSTREAM+".lean")
    records=[]
    for p in [*sources,src]:
        rec=json.loads((run/(p.stem+".json")).read_bytes())
        require(rec["source"]==digest(p.read_bytes()) and rec["object"]==digest((ROOT/".build/objects"/(p.stem+".olean")).read_bytes()),"Source or object "+p.stem)
        require(rec["output"]==digest((run/(p.stem+".txt")).read_bytes()),"Output "+p.stem)
        records.append(rec)
    sizes=[]
    for r,c in PAIRS:
        if (r,c)==(3,3):
            sizes.append(dict(r=r,c=c,method="R16 direct lemma"))
            continue
        path=ROOT/f"evidence/{r:02}-{c:02}-k17.json.gz"
        d=json.loads(gzip.decompress(path.read_bytes()))
        sizes.append(dict(r=r,c=c,method="real clauses and RUP proof terms",module=case(r,c),
                          sha256=digest(path.read_bytes()),roots=len(d["base"]),rup=len(d["steps"]),
                          rule_counts=dict(Counter(rule[0] for _,rule,_ in d["base"])),
                          input_modules=sorted(x.stem for x in (ROOT/"generated").glob(case(r,c)+"*.lean"))))
    save(ROOT/"logs/size-pairs.json",sizes)
    raw=(run/"AuditR17.txt").read_bytes()
    out=ROOT/"logs"
    (out/"audit.txt").write_bytes(raw)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw.decode(),re.M)
    require([n for n,_ in queries]==names(),"Unexpected public declarations")
    # The last driver invocation must be the full audit with all independent branches imported.
    historical=json.loads((run/"history-latest.json").read_bytes())
    require("SupportSixteen" in historical and "SectorResolution" in historical,"Historical audit closure")
    bindings={}
    for p in (ROOT/"baseline/R16").rglob("*.py"):
        rel=p.relative_to(ROOT/"baseline").as_posix()
        require(blob(rel)==p.read_bytes(),"Baseline helper differs "+rel)
        bindings[rel]=digest(p.read_bytes())
    manifest={}
    for p in sorted((out/"failures").glob("*.json")):
        rec=json.loads(p.read_bytes())
        original=(run/(p.stem+".original.txt")).read_bytes()
        require(digest(original)==rec["output"],"Original failure diagnostic")
        portable=sanitize(original,conf)
        p.with_suffix(".txt").write_bytes(portable)
        manifest[p.stem]={"raw_sha256":digest(original),"portable_sha256":digest(portable),"raw_bytes":len(original)}
    save(out/"diagnostics-index.json",manifest)
    save(out/"verification.json",dict(parent=PARENT,parent_verification_sha256=digest(parent_bytes),
         toolchain=parent["toolchain"],work_threads=1,guard_sha256=GUARD,
         compiler_executable_sha256=parent["compiler_executable_sha256"],pinned_packages=parent["pinned_packages"],
         upstream_source=dict(module=UPSTREAM,mathlib_path=UPSTREAM_PATH,source_sha256=digest(src.read_bytes()),
                              canonical_lf_sha256=digest(src.read_bytes().replace(b"\r\n",b"\n")),compiler_input_eol="CRLF"),
         historical_modules_recompiled=0,historical_project_objects=historical,new_modules=records,
         number_of_project_modules=len(sources),historical_queries=len(HISTORY),public_queries=len(queries),
         axiom_lists=dict(Counter(a for _,a in queries)),baseline_helpers=bindings,
         retained_root_clauses=sum(row.get("roots",0) for row in sizes),retained_rup_additions=sum(row.get("rup",0) for row in sizes),
         peak_job_commit_bytes=max(x["slot_peak_commit_bytes"] for x in records),failed_inputs=len(manifest)))
    print(len(sources),"project modules;",len(historical),"historical objects;",len(queries),"queries.")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("config",type=Path)
    freeze(p.parse_args().config)
