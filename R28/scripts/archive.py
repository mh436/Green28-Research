"""Validate or pack a deterministic R28 review ZIP. This code never starts Lean."""
from collections import Counter
import argparse,json,re
from pathlib import Path
from zipfile import ZIP_DEFLATED,ZIP_STORED,ZipFile,ZipInfo
from check import ROOT,PARENT,GUARD,ALLOWED,scan,require,digest,imports
from audit import HISTORY,SECTORS,names,content
from controls import measure
from generate import create,previous

ZIP=ROOT/"Green28-R28-review.zip"
DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R28_REPORT.md",
           "REPRODUCE.md","LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
def payload():
    keys=list(DOCUMENTS)
    for name in ("scripts","evidence","lean","proofs","logs"):
        keys.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/name).rglob("*")
                    if p.is_file() and "__pycache__" not in p.parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(keys)}

def bindings(data):
    manifest=json.loads(data["evidence/inputs.json"])
    require(manifest["parent"]==PARENT and manifest["verification"]==
        "c6d2354f722aabce8cf40d38f29febe4eb282533b2949085985144969b89cc03","baseline")
    d={x["name"][:14].split("/")[1]:x for x in manifest["sectors"]}
    require(sorted(d)==SECTORS and len(manifest["sectors"])==len(d),"sector set")
    require([sum(x[k] for x in d.values()) for k in ("roots","steps","hints")]==[36939,309588,13572373],"trace census")
    return d

def include_inputs(data,source):
    # The ZIP is self-contained for Python. The bundle inherits these same bytes from R27.
    result=data.copy()
    for sec,row in bindings(data).items():
        path=row["name"]
        require(path=="evidence/"+sec+"-k18.json.gz","input name")
        raw=(source/path).read_bytes()
        require(digest(raw)==row["sha256"],"wrong input "+path)
        result["inputs/R27/"+path]=raw
    return dict(sorted(result.items()))

def verify(data,source,regen,full):
    log=json.loads(data["logs/verification.json"])
    rows=bindings(data)
    require(log["parent"]==PARENT and log["parent_verification_sha256"]==json.loads(data["evidence/inputs.json"])["verification"],"parent manifest")
    require(log["historical_modules_recompiled"]==0 and log["work_threads"]==1 and
            digest(data["scripts/lean_guard.py"])==log["guard_sha256"]==GUARD,"guard record")
    require(json.loads(data["API_USAGE.json"])["research_side_new_paid_calls"]==0,"research API record")
    src={Path(k).stem:digest(v) for k,v in data.items() if k.endswith(".lean")}
    for k,raw in data.items():
        require(not k.endswith((".olean",".exe",".dll",".pyc",".pyd",".env")) and ".." not in Path(k).parts,"unexpected payload")
        require(not re.search(rb'(?i)[a-z]:[\\/]+users[\\/]|sk-(?:proj-)?[a-z0-9_-]{30,}',raw),"path or credential in "+k)
        if k.endswith((".lean",".lean.txt")):require(scan(raw),"source audit "+k)
    require(content()==data["lean/AuditR28.lean"],"changed audit source")
    generated=json.loads(data["logs/generated.json"])
    controls=json.loads(data["evidence/controls.json"])
    require(sorted(controls)==sorted(set(v["sector"] for v in generated.values()))==SECTORS,"proof coverage")
    for sec,row in rows.items():
        result=controls[sec]
        require(result["rup_dependencies"]==result["checked_steps"]==row["steps"] and
            sum(result["root_dependencies"].values())==row["roots"] and len(result["rejections"])==5,"dependency checks")
        for k in ("roots","steps","hints"):
            require(sum(v[k] for v in generated.values() if v["sector"]==sec)==row[k],"module count "+sec+" "+k)
    if regen:
        require(create(source,None)==generated,"regeneration differs")
    if full:require(measure(source)==controls,"independent replay differs")
    src.update({n:v["source"] for n,v in generated.items()})
    computed={v["module"]:v for v in log["new_modules"]}
    require(len(src)==len(computed)==log["number_of_project_modules"] and set(src)==set(computed),"inventory")
    require(not set(src).intersection(log["historical_project_objects"]),"historical shadowing")
    discovered=set()
    def links(n):
        if n not in computed:return log["historical_project_objects"][n]["object"]
        rec=computed[n]
        if n in discovered:return rec["key"]
        deps=rec["project_imports"]
        if n not in generated:
            expected=[m for m in imports(data["lean/"+n+".lean"]) if m in computed or m in log["historical_project_objects"]]
            require(deps==expected,"imports "+n)
        keys={m:links(m) for m in deps}
        require(rec["key"]==digest(json.dumps([PARENT,GUARD,log["pinned_packages"],src[n],keys],sort_keys=True).encode()),"input key "+n)
        discovered.add(n)
        return rec["key"]
    links("AuditR28")
    require(discovered==set(computed),"unreachable new module")
    for n,sh in src.items():
        v=computed[n];cap=v["limit_bytes"]
        require(v["source"]==sh and v["compiler_exit"]==0 and v["slot_peak_commit_bytes"]<=cap and
            ((0<cap<=8*2**30 and v["reserve_bytes"]>=8*2**30) or (cap==12*2**30 and v["reserve_bytes"]==16*2**30)),
            "invalid build "+n)
        require(v["output"]==digest(data["logs/audit.txt"] if n=="AuditR28" else b""),"compiler output "+n)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",
                       data["logs/audit.txt"].decode(),re.M)
    require(names()==[n for n,_ in queries] and len(HISTORY)==log["historical_queries"] and len(queries)==log["public_queries"] and
            all(not b or set(b.split(", "))<=ALLOWED for _,b in queries),"axiom output")
    require(dict(Counter(b for _,b in queries))==log["axiom_lists"],"axiom counts")
    diags=json.loads(data["logs/diagnostics-index.json"])
    require(len(diags)==log["failed_inputs"],"diagnostic count")
    bad=0
    for tag,v in diags.items():
        raw=data[f"logs/failures/{tag}.txt"]
        r=json.loads(data[f"logs/failures/{tag}.json"])
        require(digest(raw)==v["portable_sha256"] and r["output"]==v["raw_sha256"],"diagnostic "+tag)
        if r["module"]=="Rejected28":
            require(r["compiler_exit"]!=0 and b"application type mismatch" in raw and
                r["source"]==digest(data["evidence/negative/Rejected28.lean.txt"]),"invalid negative")
            bad+=1
    require(bad==log["negative_controls"]==1,"negative controls")
    return (f"{len(src)} Lean source hashes, {len(queries)} queries, {len(rows)} sectors, 309588 steps. "
            f"Regenerated={regen}, full literal replay={full}, Lean processes=0.")

def pack(data):
    with ZipFile(ZIP,"w") as z:
        for k,b in data.items():
            item=ZipInfo("Green28-R28/"+k,(2026,12,16,0,0,0))
            item.create_system=3;item.external_attr=0o100644<<16
            z.writestr(item,b,compress_type=ZIP_STORED if k.endswith(".gz") else ZIP_DEFLATED,compresslevel=6)
    ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    for opt in ("pack","full","regenerate"):parser.add_argument("--"+opt,action="store_true")
    parser.add_argument("--previous",type=Path,default=previous())
    a=parser.parse_args()
    data=payload()
    report=verify(data,a.previous,a.regenerate,a.full)
    if a.pack or ZIP.is_file() or (ROOT/"inputs/R27").is_dir():data=include_inputs(data,a.previous)
    if a.pack:pack(data)
    if ZIP.is_file():
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP digest")
        with ZipFile(ZIP) as z:
            require(z.namelist()==["Green28-R28/"+n for n in data] and
                    all(z.read("Green28-R28/"+n)==b for n,b in data.items()),"ZIP mismatch")
    print(report)
