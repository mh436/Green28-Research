"""Validate or pack a deterministic R38 review ZIP. This code never starts Lean."""
from collections import Counter
import argparse,json,re
from pathlib import Path
from zipfile import ZIP_DEFLATED,ZIP_STORED,ZipFile,ZipInfo
from check import ROOT,PARENT,GUARD,BASE,R34,ALLOWED,scan,require,digest,imports
from audit import HISTORY,PROOFS,names,AUDITS
from inner_product import results
from controls import measure


OLD_HASH="38b8e66e6f2171611dbffc0d94744d6db79458875eefb9c5375ba99e1be15235"
TYPE_HASH="a085bf3c70cf3c289514c74aaa27f02834929ae1dd5cb3354b30c60592cd2383"
START_HASH="39a538845d08a8a31a7766746135194a6db693dc259747aa953df75127eeb7c5"
ZIP=ROOT/"Green28-R38-review.zip"
DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R38_REPORT.md",
           "REPRODUCE.md","LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
def payload():
    keys=list(DOCUMENTS)
    for name in ("scripts","evidence","lean","proofs","logs"):
        keys.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/name).rglob("*")
                    if p.is_file() and "__pycache__" not in p.relative_to(ROOT).parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(keys)}

def verify(data,full):
    log=json.loads(data["logs/verification.json"])
    require(log["parent"]==PARENT and log["parent_verification_sha256"]==BASE,"R37 binding")
    require(log["historical_modules_recompiled"]==0 and log["work_threads"]==1 and
            digest(data["scripts/lean_guard.py"])==log["guard_sha256"]==GUARD,"guard record")
    require(json.loads(data["API_USAGE.json"])["research_side_new_paid_calls"]==0,"research API record")
    src={Path(k).stem:digest(v) for k,v in data.items() if k.endswith(".lean")}
    for k,raw in data.items():
        require(not k.endswith((".olean",".exe",".dll",".pyc",".pyd",".env")) and ".." not in Path(k).parts,"unexpected payload")
        require(not re.search(rb'(?i)[a-z]:[\\/]+users[\\/]|sk-(?:proj-)?[a-z0-9_-]{30,}',raw),"path or credential in "+k)
        if k.endswith((".lean",".lean.txt")):require(scan(raw),"source audit "+k)
    for key,fn in AUDITS.items():
        require(data["lean/"+key+".lean"]==fn(),"audit source "+key)
    lengths={'AuditR38': 30772, 'Seal38': 6042, 'General38': 6032}
    offsets=0
    outputs={}
    for key,num in lengths.items():
        outputs[key]=data["logs/audit.txt"][offsets:offsets+num]
        offsets+=num
    require(offsets==len(data["logs/audit.txt"]),"incomplete audit")
    require(set(src)==set(PROOFS)|set(AUDITS),"source inventory")
    require(digest(json.dumps(log["historical_project_objects"],sort_keys=True).encode())==OLD_HASH,"source and object index")
    require(digest(data["logs/audit.txt"])==TYPE_HASH,"type record")
    require(digest(data["evidence/first-read.json"])==START_HASH,"input record")
    require(set(k.removeprefix("lean/").removesuffix(".lean") for k in data if k.endswith(".lean"))==set(src),"unexpected proof")
    controls=json.loads(data["evidence/controls.json"])
    init=json.loads(data["evidence/first-read.json"])
    require(init["parent"]==PARENT and init["history"]["logs/verification.json"]==R34==log["r34_verification_sha256"],"initial binding")
    require(all(digest(data["scripts/"+k])==v for k,v in controls["script_sha256"].items()),"control scripts")
    require(digest(data["evidence/source.json"])=="eada67d4bcc1b676314f1962b9d134c7293b8d32f8cde2a735907218f257d1f5","catalogue identifier")
    require(digest(data["evidence/second.json"])=="b230e77ab9b98c4f4c7080c4b2c6f1756d1254d1ac7095c4bd1d1eac141aaac9","second control record")
    require(digest(data["evidence/inner_product.json"])=="487e9d6daa3c29ed6b5cb0e5e64b4fffa3cecd412d259610bd9767f2ff0e7be5","Gram controls record")
    if full:
        require(measure()==controls,"controls differ")
        require(results()==json.loads(data["evidence/inner_product.json"]),"inner products differ")
    computed={v["module"]:v for v in log["new_modules"]}
    require(len(src)==len(computed)==log["number_of_project_modules"] and set(src)==set(computed),"inventory")
    require(len(log["historical_project_objects"])==16 and len(HISTORY)==10 and len(names())==74,"expected inventory")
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
    links("General38")
    require(discovered==set(computed),"unreachable new module")
    for n,sh in src.items():
        v=computed[n];cap=v["limit_bytes"]
        require(v["source"]==sh and v["compiler_exit"]==0 and v["slot_peak_commit_bytes"]<=cap and
            ((0<cap<=8*2**30 and v["reserve_bytes"]>=8*2**30) or (cap==12*2**30 and v["reserve_bytes"]==16*2**30)),
            "invalid build "+n)
        require(v["output"]==digest(outputs.get(n,b"")),"compiler output "+n)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",
                       data["logs/audit.txt"].decode(),re.M)
    require(HISTORY+names()==[n for n,_ in queries] and len(HISTORY)==log["historical_queries"] and len(queries)==log["all_queries"] and len(names())==log["public_queries"] and
            all(not b or set(b.split(", "))<=ALLOWED for _,b in queries),"axiom output")
    require(dict(Counter(b for _,b in queries))==log["axiom_lists"],"axiom counts")
    diags=json.loads(data["logs/diagnostics-index.json"])
    require({tag+"."+ext for tag in diags for ext in ("json","txt")}==
            {k.removeprefix("logs/failures/") for k in data if k.startswith("logs/failures/")},"diagnostic inventory")
    require(len(diags)==10==log["failed_inputs"],"diagnostic count")
    for tag,v in diags.items():
        raw=data[f"logs/failures/{tag}.txt"]
        r=json.loads(data[f"logs/failures/{tag}.json"])
        require(digest(raw)==v["portable_sha256"] and r["output"]==v["raw_sha256"],"diagnostic "+tag)
        require(r["slot_peak_commit_bytes"]<=r["limit_bytes"],"failure record")
        if r["module"]=="Rejected38":
            require(r["source"]==digest(data["evidence/Rejected38.lean.txt"]) and r["compiler_exit"]!=0
                    and b"omega could not prove the goal" in raw and b"counterexample" in raw,"bad negative control")
        else:
            require((r["compiler_exit"]!=0 or b"warning:" in raw) and r["source"]!=src[r["module"]],"uncorrected input")
    require(sum(t.startswith("Rejected38-") for t in diags)==1,"missing negative")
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
            item=ZipInfo("Green28-R38/"+k,(2026,12,17,0,0,0))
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
            require(z.namelist()==["Green28-R38/"+n for n in data] and
                    all(z.read("Green28-R38/"+n)==b for n,b in data.items()),"ZIP mismatch")
    print(report)
