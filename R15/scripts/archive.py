"""Check the frozen R15 evidence without Lean. Use --pack to make the deterministic ZIP."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED

from audit import content, inventory, IMPORTED
from generate import ZIP_SHA, SCRIPT_SHA, render
from check import PARENT, ALLOWED

ROOT=Path(__file__).resolve().parents[1]
ZIP=ROOT/"Green28-R15-review.zip"

def digest(b): return sha256(b).hexdigest()

def require(ok,msg):
    if not ok: raise ValueError(msg)

def payload():
    names=[".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R15_REPORT.md","LEAN_VERIFICATION.md","REPRODUCE.md"]
    for folder in ("lean","generated","proofs","scripts","logs","review"):
        names.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/folder).iterdir() if p.is_file())
    return {n:(ROOT/n).read_bytes() for n in sorted(names)}

def verify(files):
    logs=json.loads(files["logs/verification.json"])
    modules={r["module"]:r for r in logs["new_modules"]}
    src={Path(n).stem:digest(b) for n,b in files.items() if n.endswith(".lean")}
    require(src=={n:r["source"] for n,r in modules.items()},"Source/module inventory mismatch")
    require(logs["parent"]==PARENT and logs["historical_modules_recompiled"]==0,"Parent or historical count")
    require(all(r["compiler_exit"]==0 and r["reserve_bytes"]>=8*2**30 and r["limit_bytes"]==8*2**30
                and 0<r["slot_peak_commit_bytes"]<=r["limit_bytes"] for r in modules.values()),"Invalid guarded record")
    require(logs["peak_job_commit_bytes"]==max(r["slot_peak_commit_bytes"] for r in modules.values()),"Peak mismatch")
    require(content()==files["lean/AuditR15.lean"],"Audit source mismatch")
    audit=files["logs/audit.txt"]
    require(all(r["output"]==digest(audit if n=="AuditR15" else b"") for n,r in modules.items()),"Transcripts differ")
    expected=[n for _,_,n in inventory()]+list(IMPORTED)
    raw=audit.decode()
    queries=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw,re.M)
    types=[line.split()[0].split(".{")[0] for line in raw.split("\n'",1)[0].splitlines() if line and not line[0].isspace()]
    require(expected==types==[n for n,_ in queries] and all(not a or set(a.split(", "))<=ALLOWED for _,a in queries),
            "Types, audit names or transitive dependencies differ")
    require(dict(Counter(a for _,a in queries))==logs["axiom_lists"],"Axiom distribution differs")
    require(logs["new_public_queries"]==len(inventory()) and logs["historical_queries"]==len(IMPORTED),"Audit counts")
    path="review/Green28-R15-gap-certificates.zip"
    require(digest(files[path])==ZIP_SHA and files[path+".sha256"].decode().split()==[ZIP_SHA,Path(path).name],
            "Certificate digest mismatch")
    require(digest(files["review/Green28-R15-gap-check.py"])==SCRIPT_SHA and
            json.loads(files["review/Green28-R14-independent-review.json"])["R14"]==PARENT,"Review input mismatch")
    pairs=json.loads(files["logs/pairs.json"])
    with ZipFile(ROOT/path) as z:
        rows=json.loads(z.read("index.json"))["pairs"]
        require(len(z.namelist())==28 and len(rows)==len(pairs)==27,"Certificate inventory")
        for a,b in zip(rows,pairs):
            require((a["m"],a["n"],a["holes"],a["retained_steps"])==(b["m"],b["n"],b["holes"],b["steps"])
                    and a["trace_sha256"]==b["trace_sha256"]==digest(z.read(a["trace"]))
                    and a["dimacs_sha256"]==b["dimacs_sha256"] and b["generated_sha256"]==src[b["module"]],
                    "Certificate/source correspondence differs")
            proof_source=files["generated/"+b["module"]+".lean"]
            ids=list(map(int,re.findall(rb"^private theorem h(\d+) ",proof_source,re.M)))
            source_steps=[k for k in ids if k>b["clauses"]]
            trace_steps=[int(line.split(None,1)[0]) for line in z.read(a["trace"]).splitlines()
                         if line.split()[1]!=b"d"]
            require(len(ids)==len(set(ids)) and source_steps==trace_steps and len(source_steps)==b["steps"]
                    and len(ids)-len(source_steps)==b["cited_input_clauses"],"Generated proof IDs differ from the trace")
    actual=[(p["m"],p["n"],p["holes"]) for p in pairs]
    require(actual==[(m,N-m,h) for N,cap,h in ((25,11,[12]),(30,13,[14,15]),(35,15,[16,17])) for m in range(5,cap+1)]
            and sum(p["steps"] for p in pairs)==9157,"Coverage differs")
    return f"{len(modules)} new modules; {len(queries)} types and axiom queries; 27 pairs, 9157 RUP additions"

def run(pack=False,baseline=None):
    data=payload()
    result=verify(data)
    if baseline:
        with TemporaryDirectory() as tmp:
            rows=render(baseline.resolve(),Path(tmp))
            require(rows==json.loads(data["logs/pairs.json"]),"Regenerated certificate sources differ")
    manifest="".join(f"{digest(b)}  {n}\n" for n,b in data.items()).encode()
    if pack: (ROOT/"SHA256SUMS").write_bytes(manifest)
    require(manifest==(ROOT/"SHA256SUMS").read_bytes(),"SHA256SUMS")
    data["SHA256SUMS"]=manifest
    if pack:
        with ZipFile(ZIP,"w") as z:
            for n,b in sorted(data.items()):
                zi=ZipInfo("Green28-R15/"+n,(1980,1,1,0,0,0))
                zi.create_system=3
                zi.external_attr=0o100644<<16
                z.writestr(zi,b,compress_type=ZIP_DEFLATED,compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.exists():
        with ZipFile(ZIP) as z:
            require(sorted(z.namelist())==sorted("Green28-R15/"+n for n in data),"ZIP entries")
            require(all(z.read("Green28-R15/"+n)==b for n,b in data.items()),"ZIP content mismatch")
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP checksum")
    print(f"{len(data)} entries; {result}; zero Lean processes started.")

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pack",action="store_true")
    parser.add_argument("--baseline",type=Path,help="Also regenerate all certificate modules using the published R06 scripts")
    args=parser.parse_args()
    run(args.pack,args.baseline)
