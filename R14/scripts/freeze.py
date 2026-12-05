"""Export observed R14 verification records and compare imported project inputs to the reviewed R13 Git baseline."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from inventory import declarations, output_rows, audit_name_matches

ROOT=Path(__file__).resolve().parents[1]
PARENT="74f16b06741ab25d15101eda4cf519a6196d31ec"
PUBLIC_BASE="7a850d39eafe8217bc00bc6464f77d5b65de7800"
def digest(data):
    return sha256(data).hexdigest()
def read(path):
    return json.loads(path.read_bytes())
def save(path,obj):
    path.write_bytes((json.dumps(obj,indent=2)+"\n").encode())
def require(condition,message):
    if not condition:
        raise ValueError(message)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--base-git",type=Path,required=True)
    p.add_argument("--build",type=Path,default=ROOT/".build")
    args=p.parse_args()
    def git(*cmd):
        return subprocess.check_output(["git","--no-optional-locks","-C",str(args.base_git),*cmd])
    def blob(path):
        return git("show",PARENT+":"+path)
    require(git("rev-parse",PARENT+"^").decode().strip()==PUBLIC_BASE,"Incorrect R13 parent")
    r10=json.loads(blob("R10/logs/verification.json"))
    r11=json.loads(blob("R11/logs/verification.json"))
    r13=json.loads(blob("R13/logs/verification.json"))
    sources={row["module"]:row["source"] for row in r10["sources"] if row["origin"]=="baseline"}
    sources["FifthWide"]="R11/lean/FifthWide.lean"
    paths=git("ls-tree","-r","--name-only",PARENT,"R12/lean","R12/generated","R13/lean").decode().splitlines()
    sources.update({Path(p).stem:p for p in paths if p.endswith(".lean")})
    historical=read(args.build/"run/history-latest.json")
    old=dict(r13["historical_project_objects"])
    old.update({m["module"]:{"source":m["source"],"object":m["object"]} for m in r13["final_modules"]})
    for name,rec in historical.items():
        require(old.get(name)==rec and digest(blob(sources[name]))==rec["source"],"Historical mismatch: "+name)
    rows=declarations(ROOT/"lean")
    logs=ROOT/"logs"; logs.mkdir(exist_ok=True)
    audit=(args.build/"run/AuditR14.txt").read_bytes()
    (logs/"audit.txt").write_bytes(audit)
    responses=output_rows(audit.decode())
    require(len(rows)==len(responses) and all(audit_name_matches(x,r[0]) for x,r in zip(rows,responses)),
            "Audit declaration mismatch")
    modules=[]
    for src in sorted((ROOT/"lean").glob("*.lean")):
        name=src.stem
        rec=read(args.build/"run"/(name+".json"))
        require(rec["source"]==digest(src.read_bytes()) and rec["compiler_exit"]==0,"Invalid source record: "+name)
        require(rec["object"]==digest((args.build/"objects"/(name+".olean")).read_bytes()),"Object mismatch: "+name)
        require(rec["output"]==digest((args.build/"run"/(name+".txt")).read_bytes()),"Transcript mismatch: "+name)
        require(rec["job_peak_since_slot_acquisition"]["job_limit_bytes"]==8*2**30 and rec["reserve_bytes"]>=8*2**30,
                "Job limit or reserve differs")
        modules.append(rec)
    with TemporaryDirectory(dir=args.build) as tmp:
        out=Path(tmp)/"window-evidence.json"
        subprocess.run([sys.executable,"-X","utf8","-B",str(ROOT/"review/window-check.py"),str(out)],
                       check=True,stdout=subprocess.DEVNULL)
        require(out.read_bytes()==(ROOT/"review/window-evidence.json").read_bytes(),"Supplied checker differs")
        subprocess.run([sys.executable,"-X","utf8","-B",str(ROOT/"scripts/boundaries.py"),"--out",str(logs/"boundaries.json")],check=True)
    save(logs/"verification.json",dict(parent=PARENT,base_parent=PUBLIC_BASE,toolchain=r11["historical_toolchain"],
        compiler_executable_sha256=r11["compiler_launcher_sha256"],guard_sha256=r13["guard_sha256"],
        pinned_packages=r13["pinned_packages"],historical_project_objects=historical,
        checked_against_parent_git_blobs=len(historical),historical_modules_recompiled=0,final_modules=modules,
        kinds=dict(Counter(x["kind"] for x in rows)),private_theorems=sum(x["private"] for x in rows),
        transitive_axiom_queries=len(responses),axiom_lists=dict(Counter(s for _,s in responses)),
        max_successful_job_commit_peak_bytes=max(m["job_peak_since_slot_acquisition"]["job_commit_peak_bytes"] for m in modules),
        work_threads=1,researcher_paid_api_calls=0,researcher_additional_usd=0,
        reviewer_window_replay_byte_equal=True,window_checker_sha256=digest((ROOT/"review/window-check.py").read_bytes()),
        window_evidence_sha256=digest((ROOT/"review/window-evidence.json").read_bytes()),
        parent_review_sha256=digest((ROOT/"review/R13-independent-review.json").read_bytes())))
    print(f"{len(modules)} successful modules; {len(responses)} queries; {len(historical)} baseline objects.")
if __name__=="__main__":
    main()
