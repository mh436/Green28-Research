"""Verify the R27 review directory or make the deterministic review ZIP. Never starts Lean."""
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile, ZipInfo
from collections import Counter
import argparse,json,re
from check import ROOT,PARENT,R17_MANIFEST,GUARD,ALLOWED,DENIED,require,digest
from audit import HISTORY,SECTORS,names,content
from replay import all_sectors,PAIRS
from mass_roots import generate as mass
from controls import measure,rerun_cone
from combine import case_modules

ZIP=ROOT/"Green28-R27-review.zip"
DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R27_REPORT.md",
           "REPRODUCE.md","LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
def payload():
    keys=list(DOCUMENTS)
    for name in ("scripts","review","evidence","lean","proofs","logs"):
        keys.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/name).rglob("*")
                    if p.is_file() and "__pycache__" not in p.parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(keys)}

def verify(data,regen,full):
    log=json.loads(data["logs/verification.json"])
    require(log["parent"]==PARENT and log["supplement_R17"]==R17_MANIFEST,"Unexpected parent")
    require(log["historical_modules_recompiled"]==0 and log["work_threads"]==1 and
            digest(data["scripts/lean_guard.py"])==log["guard_sha256"]==GUARD,"Guard record")
    require(json.loads(data["API_USAGE.json"])["research_side_new_paid_calls"]==0,"Research API record")
    src={Path(k).stem:digest(v) for k,v in data.items() if k.endswith(".lean")}
    for k,raw in data.items():
        require(not k.endswith((".olean",".exe",".dll",".pyc",".pyd",".env")) and not k.startswith("."+"/"),"Unexpected payload")
        if not k.endswith(".gz"):
            require(not re.search(rb'(?i)[a-z]:[\\/]+users[\\/]|sk-(?:proj-)?[a-z0-9_-]{30,}',raw),"Path or credential in "+k)
        if k.endswith(".lean"):require(not re.search(DENIED,raw.decode()),"Source audit "+k)
    require(content()==data["lean/AuditR27.lean"],"Changed audit queries")
    mass_names,mass_bytes=mass()
    require(len(mass_names)==11 and data["lean/Parallel27.lean"]==mass_bytes,"Real-clause transcriptions")
    receipt=json.loads(data["evidence/sectors.json"])
    expected=[(r,c) for r,c in PAIRS if (r,c)!=(3,3)]
    require(receipt["analytic"]==[[3,3]] and [(d["r"],d["c"]) for d in receipt["sectors"]]==expected,"Coverage")
    for d in receipt["sectors"]:
        n="evidence/{r:02}-{c:02}-k18.json.gz".format(**d)
        require(digest(data[n])==d["sha256"],"Changed trace "+n)
    require(len([p for p in data if p.endswith(".gz")])==28,"Sector count")
    computed={v["module"]:v for v in log["new_modules"]}
    generated=json.loads(data["logs/generated.json"])
    if regen:
        actual={}
        for s in SECTORS:
            for n,raw in case_modules(ROOT/"evidence"/(s+"-k18.json.gz")):
                require(not re.search(DENIED,raw.decode()),"Generated source "+n)
                actual[n]=dict(source=digest(raw),bytes=len(raw),sector=s)
        require(actual==generated,"Regeneration changed kernel inputs")
    require(set(v["sector"] for v in generated.values())==set(SECTORS),"Generated cases")
    src.update({n:v["source"] for n,v in generated.items()})
    require(len(src)==len(computed)==log["number_of_project_modules"] and set(src)==set(computed),"Module inventory")
    require(not set(src).intersection(log["historical_project_objects"]),"Historical shadowing")
    for n,sh in src.items():
        v=computed[n]
        require(v["source"]==sh and v["compiler_exit"]==0 and v["slot_peak_commit_bytes"]<=v["limit_bytes"]<=12*2**30,
                "Invalid build "+n)
        require(v["output"]==digest(data["logs/audit.txt"] if n=="AuditR27" else b""),"Unexpected compiler output "+n)
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",
                       data["logs/audit.txt"].decode(),re.M)
    require(names()==[n for n,_ in queries] and len(HISTORY)==log["historical_queries"] and len(queries)==log["public_queries"] and
            all(not b or set(b.split(", "))<=ALLOWED for _,b in queries),"Axiom output")
    require(dict(Counter(b for _,b in queries))==log["axiom_lists"],"Axiom counts")
    diags=json.loads(data["logs/diagnostics-index.json"])
    require(len(diags)==log["failed_inputs"],"Diagnostic count")
    for tag,v in diags.items():
        require(digest(data[f"logs/failures/{tag}.txt"])==v["portable_sha256"] and
                json.loads(data[f"logs/failures/{tag}.json"])["output"]==v["raw_sha256"],"Diagnostic "+tag)
    require(json.loads(data["evidence/controls.json"])["geometry_sha256"]==digest(data["review/cone18.json"]),"Review data")
    if full:
        require(all_sectors(ROOT/"evidence")==receipt,"Root and RUP verification")
        controls,screen=measure()
        require(controls==json.loads(data["evidence/controls.json"]) and screen==json.loads(data["evidence/first-screen.json"]),"Controls")
        rerun_cone()
    return f"{len(src)} Lean source hashes, {len(queries)} queries, {len(expected)} trace hashes. Regenerated={regen}, full exact replay={full}, Lean processes=0."

def pack(data):
    with ZipFile(ZIP,"w") as z:
        for k,b in data.items():
            item=ZipInfo("Green28-R27/"+k,(2026,12,15,0,0,0))
            item.create_system=3;item.external_attr=0o100644<<16
            z.writestr(item,b,compress_type=ZIP_STORED if k.endswith(".gz") else ZIP_DEFLATED,compresslevel=6)
    ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    for opt in ("pack","full","regenerate"):parser.add_argument("--"+opt,action="store_true")
    a=parser.parse_args()
    data=payload()
    report=verify(data,a.regenerate,a.full)
    if a.pack:pack(data)
    if ZIP.is_file():
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP digest")
        with ZipFile(ZIP) as z:
            require(z.namelist()==["Green28-R27/"+n for n in data] and
                    all(z.read("Green28-R27/"+n)==b for n,b in data.items()),"ZIP mismatch")
    print(report)
