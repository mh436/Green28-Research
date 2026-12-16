"""Validate or pack a deterministic R37 review ZIP. This code never starts Lean."""
from collections import Counter
import argparse,json,re
from pathlib import Path
from zipfile import ZIP_DEFLATED,ZIP_STORED,ZipFile,ZipInfo
from check import ROOT,PARENT,GUARD,BASE,R31,R32,R33,ALLOWED,scan,require,digest,imports
from audit import HISTORY,PROOFS,names,content
from replay import validate


OLD_HASH="c1d48dd790b3bcd48a75438fc064587ea86a46632675d072b20755fe60721fdf"
TYPE_HASH="3d808f4ea9fe0d260ccca26408f631e13e8fa650eafc2386ce7e1d81cbd368c6"
START_HASH="69670b833ee5ba3b16d405459fa439b143dea44e879dea5b6a02a359b08f459a"
ZIP=ROOT/"Green28-R37-review.zip"
DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R37_REPORT.md",
           "REPRODUCE.md","LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
def payload():
    keys=list(DOCUMENTS)
    for name in ("scripts","evidence","lean","proofs","logs","external"):
        keys.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/name).rglob("*")
                    if p.is_file() and "__pycache__" not in p.relative_to(ROOT).parts and ".build" not in p.relative_to(ROOT).parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(keys)}

def verify(data,full):
    log=json.loads(data["logs/verification.json"])
    require(log["parent"]==PARENT and log["parent_verification_sha256"]==BASE,"R36 binding")
    require(log["historical_modules_recompiled"]==0 and log["work_threads"]==1 and
            digest(data["scripts/lean_guard.py"])==log["guard_sha256"]==GUARD,"guard record")
    require(json.loads(data["API_USAGE.json"])["research_side_new_paid_calls"]==0,"research API record")
    src={Path(k).stem:digest(v) for k,v in data.items() if k.endswith(".lean")}
    for k,raw in data.items():
        require(not k.endswith((".olean",".exe",".dll",".pyc",".pyd",".env")) and ".." not in Path(k).parts,"unexpected payload")
        require(not re.search(rb'(?i)[a-z]:[\\/]+users[\\/]|sk-(?:proj-)?[a-z0-9_-]{30,}',raw),"path or credential in "+k)
        if k.endswith((".lean",".lean.txt")):require(scan(raw),"source audit "+k)
    require(content()==data["lean/AuditR37.lean"],"changed audit source")
    require(set(src)==set(PROOFS)|{"AuditR37"},"source inventory")
    require(digest(json.dumps(log["historical_project_objects"],sort_keys=True).encode())==OLD_HASH,"source and object index")
    require(digest(data["logs/audit.txt"])==TYPE_HASH,"type record")
    require(digest(data["evidence/first-read.json"])==START_HASH,"input record")
    require(set(k.removeprefix("lean/").removesuffix(".lean") for k in data if k.endswith(".lean"))==set(src),"unexpected proof")
    init=json.loads(data["evidence/first-read.json"])
    require(init["parent"]==PARENT and [R31,R32,R33]==[log[f"r{n}_verification_sha256"] for n in [31,32,33]],"initial binding")
    for k,v in init["hashes"].items():
        require(digest(data["external/"+k])==v,"received input "+k)
    index=json.loads(data["evidence/inputs.json"])
    require({k:digest(v) for k,v in data.items() if k.startswith(("external/","evidence/","logs/")) and k!="evidence/inputs.json"}==index,"evidence manifest")
    linked=validate(data,full)
    require(json.loads(json.dumps(linked))==json.loads(data["evidence/reconciliation.json"]),"reconciliation")
    require(digest(data["evidence/inputs.json"])=="0a4baa1d5b76c84ab194621a3319d2a7507e0f55d83856ec402e75679c94a7b0","input manifest digest")
    computed={v["module"]:v for v in log["new_modules"]}
    require(len(src)==len(computed)==log["number_of_project_modules"] and set(src)==set(computed),"inventory")
    require(len(log["historical_project_objects"])==628 and len(HISTORY)==11 and len(names())==51,"expected inventory")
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
    links("AuditR37")
    require(discovered==set(computed),"unreachable new module")
    for n,sh in src.items():
        v=computed[n];cap=v["limit_bytes"]
        require(v["source"]==sh and v["compiler_exit"]==0 and v["slot_peak_commit_bytes"]<=cap and
            ((0<cap<=8*2**30 and v["reserve_bytes"]>=8*2**30) or (cap==12*2**30 and v["reserve_bytes"]==16*2**30)),
            "invalid build "+n)
        require(v["output"]==digest(data["logs/audit.txt"] if n=="AuditR37" else b""),"compiler output "+n)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",
                       data["logs/audit.txt"].decode(),re.M)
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
        if r["module"]=="Rejected37":
            require(r["source"]==digest(data["evidence/Rejected37.lean.txt"]) and r["compiler_exit"]!=0
                    and b"unsolved goals" in raw and b"False" in raw,"bad negative control")
        else:
            require((r["compiler_exit"]!=0 or b"warning:" in raw) and r["source"]!=src[r["module"]],"uncorrected input")
    require(sum(t.startswith("Rejected37-") for t in diags)==1,"missing negative")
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
            item=ZipInfo("Green28-R37/"+k,(2026,12,17,0,0,0))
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
            require(z.namelist()==["Green28-R37/"+n for n in data] and
                    all(z.read("Green28-R37/"+n)==b for n,b in data.items()),"ZIP mismatch")
    print(report)
