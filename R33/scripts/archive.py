"""Validate or pack a deterministic R33 review ZIP. This code never starts Lean."""
from collections import Counter
import argparse,json,re
from pathlib import Path
from zipfile import ZIP_DEFLATED,ZIP_STORED,ZipFile,ZipInfo
from check import ROOT,PARENT,GUARD,BASE,SUPP,ALLOWED,scan,require,digest,imports
from audit import HISTORY,PROOFS,names,content
from controls import measure,PAIRS
from generate import build
from boundaries import summary


ZIP=ROOT/"Green28-R33-review.zip"
DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R33_REPORT.md",
           "REPRODUCE.md","LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
def payload():
    keys=list(DOCUMENTS)
    for name in ("scripts","evidence","lean","proofs","logs"):
        keys.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/name).rglob("*")
                    if p.is_file() and "__pycache__" not in p.parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(keys)}

def verify(data,full):
    log=json.loads(data["logs/verification.json"])
    require(log["parent"]==PARENT and log["parent_verification_sha256"]==BASE and log["supplement_R31"]==SUPP,"R32 and R31 bindings")
    require(log["historical_modules_recompiled"]==0 and log["work_threads"]==1 and
            digest(data["scripts/lean_guard.py"])==log["guard_sha256"]==GUARD,"guard record")
    require(json.loads(data["API_USAGE.json"])["research_side_new_paid_calls"]==0,"research API record")
    src={Path(k).stem:digest(v) for k,v in data.items() if k.endswith(".lean")}
    for k,raw in data.items():
        require(not k.endswith((".olean",".exe",".dll",".pyc",".pyd",".env")) and ".." not in Path(k).parts,"unexpected payload")
        require(not re.search(rb'(?i)[a-z]:[\\/]+users[\\/]|sk-(?:proj-)?[a-z0-9_-]{30,}',raw),"path or credential in "+k)
        if k.endswith((".lean",".lean.txt")):require(scan(raw),"source audit "+k)
    require(content()==data["lean/AuditR33.lean"],"changed audit source")
    require(set(src)==set(PROOFS)|{"AuditR33"},"source inventory")
    require(summary()==json.loads(data["evidence/boundaries.json"]),"boundary examples")
    controls=json.loads(data["evidence/controls.json"])
    require(controls["source"]==digest(data["scripts/controls.py"]),"control source")
    manifest=json.loads(data["logs/generated.json"])
    figures=json.loads(data["evidence/traces.json"])
    require(len(manifest)==30,"fragment count")
    require(set(manifest).isdisjoint(src),"shadowing")
    require(digest(data["evidence/initial.json"])=="898037d69328665f1fa0a6a08b621a9741d89081675d5a049b9cc327e0ed96f6" and
            json.loads(data["evidence/initial.json"])["parent"]==PARENT,"initial inputs")
    require(controls["totals"]==figures["total"]==dict(roots=64168,steps=253063,hints=10911226,lin=24030),
            "certificate totals")
    require(sum(controls["damaged_rejected"].values())==106 and len(controls["sectors"])==len(PAIRS)==18,"control set")
    require(len(figures["table"])==18,"trace count")
    for (r,c),row in zip(PAIRS,figures["table"]):
        prefix=f"{r:02}-{c:02}"
        require(row["name"]==prefix+"-k19.json.gz" and digest(data["evidence/traces/"+row["name"]])==row["sha256"],"trace digest "+prefix)
        chunks=[m for m in manifest.values() if m["sector"]==prefix]
        require(all(sum(z[k] for z in chunks)==row[k] for k in ("roots","steps","hints")),"totals "+prefix)
    discovery=json.loads(data["evidence/discovery.json"])
    require(sorted(z["sha256"] for z in discovery["sequential"])==sorted(z["sha256"] for z in figures["table"]),"search digest list")
    require(round(sum(z["reported_seconds"] for z in discovery["sequential"]),3)==discovery["totals_seconds"],"search timings")
    if full:
        require(measure()==controls,"controls differ")
        require(build()==manifest,"regenerated theorem source mismatch")
    src.update({n:z["source"] for n,z in manifest.items()})
    computed={v["module"]:v for v in log["new_modules"]}
    require(len(src)==len(computed)==log["number_of_project_modules"] and set(src)==set(computed),"inventory")
    require(len(log["historical_project_objects"])==571 and len(names())==52,"expected inventory")
    require({"Prime31","DirectTrace28","Eighteen28","Sizes31","CellMass27","Parallel27"}<=set(log["historical_project_objects"]),"bridges")
    old=json.loads(data["evidence/history.json"])
    require(old["parent"]==PARENT and all(v["object"]==log["historical_project_objects"][k]["object"] and
            v["source"]==log["historical_project_objects"][k]["source"] for k,v in old["selected"].items()),"historic anchors")
    require(not set(src).intersection(log["historical_project_objects"]),"historical shadowing")
    discovered=set()
    def links(n):
        if n not in computed:return log["historical_project_objects"][n]["object"]
        rec=computed[n]
        if n in discovered:return rec["key"]
        deps=rec["project_imports"]
        if n not in manifest:
            expected=[m for m in imports(data["lean/"+n+".lean"]) if m in computed or m in log["historical_project_objects"]]
            require(deps==expected,"imports "+n)
        keys={m:links(m) for m in deps}
        require(rec["key"]==digest(json.dumps([PARENT,GUARD,log["pinned_packages"],src[n],keys],sort_keys=True).encode()),"input key "+n)
        discovered.add(n)
        return rec["key"]
    links("AuditR33")
    require(discovered==set(computed),"unreachable new module")
    for n,sh in src.items():
        v=computed[n];cap=v["limit_bytes"]
        require(v["source"]==sh and v["compiler_exit"]==0 and v["slot_peak_commit_bytes"]<=cap and
            ((0<cap<=8*2**30 and v["reserve_bytes"]>=8*2**30) or (cap==12*2**30 and v["reserve_bytes"]==16*2**30)),
            "invalid build "+n)
        require(v["output"]==digest(data["logs/audit.txt"] if n=="AuditR33" else b""),"compiler output "+n)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",
                       data["logs/audit.txt"].decode(),re.M)
    require(names()==[n for n,_ in queries] and len(HISTORY)==log["historical_queries"] and len(queries)==log["public_queries"] and
            all(not b or set(b.split(", "))<=ALLOWED for _,b in queries),"axiom output")
    require(dict(Counter(b for _,b in queries))==log["axiom_lists"],"axiom counts")
    diags=json.loads(data["logs/diagnostics-index.json"])
    require(len(diags)==log["failed_inputs"],"diagnostic count")
    for tag,v in diags.items():
        raw=data[f"logs/failures/{tag}.txt"]
        r=json.loads(data[f"logs/failures/{tag}.json"])
        require(digest(raw)==v["portable_sha256"] and r["output"]==v["raw_sha256"],"diagnostic "+tag)
        require(r["compiler_exit"]!=0 and r["source"]!=src.get(r["module"]) and
                r["slot_peak_commit_bytes"]<=r["limit_bytes"],"failure record")
    bad=[k for k in diags if k.startswith("Rejected33-")]
    require(len(bad)==1 and json.loads(data["logs/failures/"+bad[0]+".json"])["source"]==digest(data["evidence/Rejected33.lean.txt"]),"kernel control")
    failure=data["logs/failures/"+bad[0]+".txt"]
    require(b"application type mismatch" in failure and b"p94 G" in failure,"expected failing premise")
    all_runs=list(computed.values())+[json.loads(data["logs/failures/"+tag+".json"]) for tag in diags]
    for kind,runs in (("successful",list(computed.values())),("all_attempt",all_runs)):
        key=kind+("_compiler_seconds" if kind=="successful" else "_seconds")
        require(round(sum(v["elapsed_seconds"] for v in runs),3)==log[key] and
                max(v["slot_peak_commit_bytes"] for v in runs)==log[kind+"_peak_bytes"],kind+" usage")
    for k,v in (("limit","job_limits"),("reserve","reserves")):
        require(sorted({r[k+"_bytes"] for r in all_runs})==log["observed_"+v+"_bytes"],v+" differ")
    return f"{len(src)} Lean inputs, {len(queries)} queries, {len(log['historical_project_objects'])} historical objects. Full controls={full}, Lean processes=0."

def pack(data):
    with ZipFile(ZIP,"w") as z:
        for k,b in data.items():
            item=ZipInfo("Green28-R33/"+k,(2026,12,17,0,0,0))
            item.create_system=3;item.external_attr=0o100644<<16
            z.writestr(item,b,compress_type=ZIP_STORED if k.endswith(".gz") else ZIP_DEFLATED,compresslevel=6)
    ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    for opt in ("pack","full"):parser.add_argument("--"+opt,action="store_true")
    a=parser.parse_args()
    data=payload()
    report=verify(data,a.full)
    if a.pack:pack(data)
    if ZIP.is_file():
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP digest")
        with ZipFile(ZIP) as z:
            require(z.namelist()==["Green28-R33/"+n for n in data] and
                    all(z.read("Green28-R33/"+n)==b for n,b in data.items()),"ZIP mismatch")
    print(report)
