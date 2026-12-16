"""Validate or pack a deterministic R36 review ZIP. This code never starts Lean."""
from collections import Counter
import argparse,json,re
from pathlib import Path
from zipfile import ZIP_DEFLATED,ZIP_STORED,ZipFile,ZipInfo
from check import ROOT,PARENT,GUARD,BASE,R32,ALLOWED,scan,require,digest,imports
from audit import HISTORY,PROOFS,names,content,appendix
from controls import measure
from newton import recompute


OLD_HASH="9e21fd08bad8d1bc74835da9263b5910beb9daab841fdf2664c69e24122ef25a"
TYPE_HASH="ef9c4ae25164f7eadfd6031457ef10d0fd5290f762346e284a88eeecc3d5ff0c"
START_HASH="7f0f31adc66e2d1b735bb6ca723aed6e3c1f9875ebf71d123d116edf1071d809"
ZIP=ROOT/"Green28-R36-review.zip"
DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R36_REPORT.md",
           "REPRODUCE.md","LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
def payload():
    keys=list(DOCUMENTS)
    for name in ("scripts","evidence","lean","proofs","logs"):
        keys.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/name).rglob("*")
                    if p.is_file() and "__pycache__" not in p.parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(keys)}

def verify(data,full):
    log=json.loads(data["logs/verification.json"])
    require(log["parent"]==PARENT and log["parent_verification_sha256"]==BASE,"R35 binding")
    require(log["historical_modules_recompiled"]==0 and log["work_threads"]==1 and
            digest(data["scripts/lean_guard.py"])==log["guard_sha256"]==GUARD,"guard record")
    require(json.loads(data["API_USAGE.json"])["research_side_new_paid_calls"]==0,"research API record")
    src={Path(k).stem:digest(v) for k,v in data.items() if k.endswith(".lean")}
    for k,raw in data.items():
        require(not k.endswith((".olean",".exe",".dll",".pyc",".pyd",".env")) and ".." not in Path(k).parts,"unexpected payload")
        require(not re.search(rb'(?i)[a-z]:[\\/]+users[\\/]|sk-(?:proj-)?[a-z0-9_-]{30,}',raw),"path or credential in "+k)
        if k.endswith((".lean",".lean.txt")):require(scan(raw),"source audit "+k)
    require(appendix()==data["lean/AuditPrefix36.lean"] and content()==data["lean/AuditR36.lean"],"changed audit source")
    require(set(src)==set(PROOFS)|{"AuditR36","Prefix36","AuditPrefix36"},"source inventory")
    require(digest(json.dumps(log["historical_project_objects"],sort_keys=True).encode())==OLD_HASH,"source and object index")
    require(digest(data["logs/audit.txt"]+data["logs/prefix-audit.txt"])==TYPE_HASH,"type record")
    require(digest(data["evidence/first-read.json"])==START_HASH,"input record")
    require(set(k.removeprefix("lean/").removesuffix(".lean") for k in data if k.endswith(".lean"))==set(src),"unexpected proof")
    controls=json.loads(data["evidence/controls.json"])
    init=json.loads(data["evidence/first-read.json"])
    require(init["parent"]==PARENT and init["verification"]==BASE and R32==log["r32_verification_sha256"],"initial binding")
    first=init["prior"]
    require(len(first)==23 and len(init["inputs"])==4,"initial inspection")
    for key,v in log["historical_project_objects"].items():
        if v["path"].startswith("R35/"):
            require(first[key]==[v["source"],v["object"]],"R35 initial check "+key)
    require(all(digest(data["scripts/"+k])==v for k,v in controls["script_sha256"].items()),"control scripts")
    require(digest(data["evidence/review-tables.json"])=="df388b7561bb79b0dfd9e23b856db4d8a2322d0e4c695b3c000efbcc20a1c6b8","review tables")
    require(digest(data["evidence/independent.json"])=="8553b9ff47732d063484c70e9bb82d45f7940412e960bff66c7d32b0dd059e57","power sums")
    checked=json.loads(data["evidence/independent.json"])
    require(checked["source"]==controls["script_sha256"]["newton.py"] and
            [[v["s"],v["tests"]] for v in checked["results"][-1]["residuals"]]==init["last_eight"],"endpoint comparison")
    require(controls["two_cuts"]["stats"]==dict(words=1343,positions=1818,same=58,top=6,**{"large_at_h=d+1":75}),
            "cut statistics")
    if full:
        require(measure()==controls,"controls differ")
        require(recompute()==checked,"independent power sums differ")
    computed={v["module"]:v for v in log["new_modules"]}
    require(len(src)==len(computed)==log["number_of_project_modules"] and set(src)==set(computed),"inventory")
    require(len(log["historical_project_objects"])==496 and len(HISTORY)==12 and len(names())==74,"expected inventory")
    require(not set(src).intersection(log["historical_project_objects"]),"historical shadowing")
    discovered=set()
    def links(n):
        if n not in computed:return log["historical_project_objects"][n]["object"]
        rec=computed[n]
        if n in discovered:return rec["key"]
        deps=rec["project_imports"]
        if n in src:
            expected=[m for m in imports(data["lean/"+n+".lean"]) if m in computed or m in log["historical_project_objects"]]
            require(deps==expected,"imports "+n)
        keys={m:links(m) for m in deps}
        require(rec["key"]==digest(json.dumps([PARENT,GUARD,log["pinned_packages"],src[n],keys],sort_keys=True).encode()),"input key "+n)
        discovered.add(n)
        return rec["key"]
    links("AuditPrefix36")
    require(discovered==set(computed),"unreachable new module")
    for n,sh in src.items():
        v=computed[n];cap=v["limit_bytes"]
        require(v["source"]==sh and v["compiler_exit"]==0 and v["slot_peak_commit_bytes"]<=cap and
            ((0<cap<=8*2**30 and v["reserve_bytes"]>=8*2**30) or (cap==12*2**30 and v["reserve_bytes"]==16*2**30)),
            "invalid build "+n)
        require(v["output"]==digest(data["logs/audit.txt"] if n=="AuditR36" else data["logs/prefix-audit.txt"] if n=="AuditPrefix36" else b""),"compiler output "+n)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",
                       (data["logs/audit.txt"]+data["logs/prefix-audit.txt"]).decode(),re.M)
    require(HISTORY+names()==[n for n,_ in queries] and len(HISTORY)==log["historical_queries"] and len(queries)==log["all_queries"] and len(names())==log["public_queries"] and
            all(not b or set(b.split(", "))<=ALLOWED for _,b in queries),"axiom output")
    require(dict(Counter(b for _,b in queries))==log["axiom_lists"],"axiom counts")
    diags=json.loads(data["logs/diagnostics-index.json"])
    require({tag+"."+ext for tag in diags for ext in ("json","txt")}==
            {k.removeprefix("logs/failures/") for k in data if k.startswith("logs/failures/")},"diagnostic inventory")
    require(len(diags)==log["failed_inputs"],"diagnostic count")
    for tag,v in diags.items():
        raw=data[f"logs/failures/{tag}.txt"]
        r=json.loads(data[f"logs/failures/{tag}.json"])
        require(digest(raw)==v["portable_sha256"] and r["output"]==v["raw_sha256"],"diagnostic "+tag)
        require(r["slot_peak_commit_bytes"]<=r["limit_bytes"],"failure record")
        if r["module"]=="Rejected36":
            require(r["source"]==digest(data["evidence/Rejected36.lean.txt"]) and r["compiler_exit"]!=0
                    and b"unsolved goals" in raw and b"False" in raw,"bad negative control")
        else:
            require((r["compiler_exit"]!=0 or b"warning:" in raw) and r["source"]!=src[r["module"]],"uncorrected input")
    require(sum(t.startswith("Rejected36-") for t in diags)==1,"missing negative")
    all_runs=list(computed.values())+[json.loads(data["logs/failures/"+tag+".json"]) for tag in diags]
    for kind,runs in (("successful",list(computed.values())),("all_attempt",all_runs)):
        key=kind+("_compiler_seconds" if kind=="successful" else "_seconds")
        require(round(sum(v["elapsed_seconds"] for v in runs),3)==log[key] and
                max(v["slot_peak_commit_bytes"] for v in runs)==log[kind+"_peak_bytes"],kind+" usage")
    for k,v in (("limit","job_limits"),("reserve","reserves")):
        require(sorted({r[k+"_bytes"] for r in all_runs})==log["observed_"+v+"_bytes"],v+" differ")
    require(all((0<r["limit_bytes"]<=8*2**30 and r["reserve_bytes"]>=8*2**30) or
                (r["limit_bytes"]==12*2**30 and r["reserve_bytes"]==16*2**30) for r in all_runs),"job safety")
    require(len({(r["module"],r["key"]) for r in all_runs})==len(all_runs),"repeated input")
    return f"{len(src)} Lean inputs, {len(queries)} queries, {len(log['historical_project_objects'])} historical objects. Full controls={full}, Lean processes=0."

def pack(data):
    with ZipFile(ZIP,"w") as z:
        for k,b in data.items():
            item=ZipInfo("Green28-R36/"+k,(2026,12,17,0,0,0))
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
            require(z.namelist()==["Green28-R36/"+n for n in data] and
                    all(z.read("Green28-R36/"+n)==b for n,b in data.items()),"ZIP mismatch")
    print(report)
