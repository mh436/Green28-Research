"""Check new R14 modules through the shared guard and the independently audited R13 baseline."""
import argparse
from hashlib import sha256
from pathlib import Path
import importlib.util
import json
import os
import re
import subprocess
import sys
import time
from inventory import AUDIT, declarations, audit_name_matches, output_rows

ROOT=Path(__file__).resolve().parents[1]
GUARD="c605ee14778bb84fa2d91585bf1ff53170b5a5d2a027f3e4e13c4e2521bd478f"
R10="04a5fa4e2c2ec2038ad74e3ab77c8f1e9dd315646b9e5b8da5510d0b169a658e"
STANDARD={"propext","Classical.choice","Quot.sound"}

def digest(path):
    return sha256(path.read_bytes()).hexdigest()

def write(path,value):
    path.write_bytes((json.dumps(value,indent=2)+"\n").encode())

def job_peak(guard):
    if os.name!="nt":
        return None
    import ctypes as C
    limits=guard.ExtendedLimits()
    query=guard.kernel.QueryInformationJobObject
    if query(None,9,C.byref(limits),C.sizeof(limits),None) and limits.BasicLimitInformation.LimitFlags & 0x200:
        return {"job_commit_peak_bytes":int(limits.PeakJobMemoryUsed),"job_limit_bytes":int(limits.JobMemoryLimit)}
    return None

def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("modules",nargs="+")
    for key in ("guard","lean","packages","r10","objects","r11","r11-objects","r12","r12-objects","r13","r13-objects"):
        cli.add_argument("--"+key,type=Path,required=True)
    cli.add_argument("--out",type=Path,default=ROOT/".build")
    args=cli.parse_args()
    if digest(args.guard)!=GUARD:
        raise ValueError("Incorrect shared guard")
    assert digest(args.r10/"R10/logs/verification.json")==R10
    old=json.loads((args.r10/"R10/logs/verification.json").read_bytes())
    old_build=(args.r10/"R10/logs/build.txt").read_text(encoding="utf-8")
    records={s["module"]:s for s in old["sources"] if s["origin"]=="baseline"}
    r11=json.loads((args.r11/"logs/verification.json").read_bytes())
    if digest(args.lean)!=r11["compiler_launcher_sha256"]:
        raise ValueError("Unexpected pinned Lean executable")
    r12_record=args.r12/"logs/verification.json"
    if digest(r12_record)!="5da7e56d62849976b68d53b13f4246262bee755f21f521680809c7f84000aa43":
        raise ValueError("Unexpected R12 verification record")
    r12=json.loads(r12_record.read_bytes())
    r12_new={row["module"]:row for row in r12["final_modules"]}
    r13_record=args.r13/"logs/verification.json"
    if digest(r13_record)!="528c56b3d6d7f582e20ffd2f1c0e514b60cf5e1aa0d03270a3ee17515d64e95d":
        raise ValueError("Unexpected R13 verification record")
    r13=json.loads(r13_record.read_bytes())
    r13_new={row["module"]:row for row in r13["final_modules"]}
    old_objects=args.objects.resolve()
    obj=args.out.resolve()/"objects"; log=args.out.resolve()/"run"
    obj.mkdir(parents=True,exist_ok=True); log.mkdir(parents=True,exist_ok=True)
    guard_spec=importlib.util.spec_from_file_location("r14_shared_guard",args.guard)
    guard=importlib.util.module_from_spec(guard_spec); guard_spec.loader.exec_module(guard)
    sources={p.stem:p for folder in ("lean","generated") for p in (ROOT/folder).glob("*.lean")}
    libs=[]
    for name,pin in sorted(old["packages"].items()):
        pkg=(args.packages/name).resolve()
        if subprocess.check_output(["git","--no-optional-locks","-C",str(pkg),"rev-parse","HEAD"],text=True).strip()!=pin:
            raise ValueError("Unexpected upstream revision: "+name)
        lib=pkg/".lake/build/lib"
        if lib.exists(): libs.append(lib)
    reused={}
    def imports(path):
        return [x for l in re.findall(r"^import\s+([^\n]+)",path.read_text(encoding="utf-8-sig"),re.M)
                for x in l.partition("--")[0].split()]
    def historical(name):
        if name in reused: return reused[name]["object"]
        if name in r13_new:
            src=args.r13/"lean"/(name+".lean")
            ob=args.r13_objects/(name+".olean")
            row=r13_new[name]
            if digest(src)!=row["source"] or digest(ob)!=row["object"] or row["compiler_exit"]!=0:
                raise ValueError("R13 source or object mismatch: "+name)
        elif name in r12_new:
            src=next(f/name_file for f in (args.r12/"lean",args.r12/"generated")
                     for name_file in [name+".lean"] if (f/name_file).is_file())
            ob=args.r12_objects/(name+".olean")
            if digest(src)!=r12_new[name]["source"] or digest(ob)!=r12_new[name]["object"] or r12_new[name]["compiler_exit"]!=0:
                raise ValueError("R12 source or object mismatch: "+name)
        elif name=="FifthWide":
            src=args.r11/"lean/FifthWide.lean"; ob=args.r11_objects/"FifthWide.olean"
            if digest(src)!=r11["new_source_sha256"] or digest(ob)!=r11["new_object_sha256"]:
                raise ValueError("R11 source or object mismatch")
        else:
            row=records[name]; src=args.r10/row["source"]; ob=old_objects.joinpath(*name.split(".")).with_suffix(".olean")
            if digest(src)!=row["sha256"] or f"[{name}] exit 0" not in old_build:
                raise ValueError("Missing historical build: "+name)
        for dep in imports(src):
            if dep in records or dep in r12_new or dep in r13_new or dep=="FifthWide": historical(dep)
        reused[name]={"source":digest(src),"object":digest(ob)}
        if name not in r13_new and reused[name]!=r13["historical_project_objects"].get(name):
            raise ValueError("Object differs from independently audited R13 input: "+name)
        return reused[name]["object"]
    new_order=[]
    def visit(n):
        if n not in sources: raise ValueError("Unknown new module: "+n)
        if n in new_order: return
        for dep in imports(sources[n]):
            if dep in sources: visit(dep)
            elif dep in records or dep=="FifthWide" or dep in r12_new or dep in r13_new: historical(dep)
        new_order.append(n)
    for n in args.modules: visit(n)
    frozen=ROOT/"logs/verification.json"
    if frozen.is_file():
        accepted=json.loads(frozen.read_bytes())["historical_project_objects"]
        if any(name not in accepted or row!=accepted[name] for name,row in reused.items()):
            raise ValueError("The historical project objects differ from the recorded Windows cache")
    write(log/"history-latest.json",reused)
    fingerprints={}; pending=[]
    for n in new_order:
        src=sources[n]; code=src.read_text(encoding="utf-8")
        if re.search(r"\b(sorry|admit|sorryAx|axiom|unsafe|native_decide|ofReduceBool|run_cmd|implemented_by|extern)\b",code):
            raise ValueError("Unapproved proof shortcut in "+n)
        deps={d:fingerprints[d] if d in fingerprints else reused[d]["object"] for d in imports(src)
              if d in sources or d in reused}
        key=sha256(json.dumps([digest(src),deps,GUARD,old["packages"]],sort_keys=True).encode()).hexdigest()
        fingerprints[n]=key
        rec=log/(n+".json"); blob=obj/(n+".olean"); raw=log/(n+".txt")
        saved=json.loads(rec.read_bytes()) if rec.is_file() else {}
        if (saved.get("compiler_exit")==0 and saved.get("key")==key and blob.is_file() and raw.is_file() and
                digest(blob)==saved.get("object") and digest(raw)==saved.get("output")): continue
        pending.append(n)
    if not pending:
        print("All requested new inputs have matching successful records. No compiler started."); return
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[obj,args.r13_objects.resolve(),args.r12_objects.resolve(),args.r11_objects.resolve(),old_objects,*libs])),
             LEAN_NUM_THREADS="1",LLVM_PROFILE_FILE=str(obj/"profile-%p.profraw"))
    try:
        with guard.slot() as reserve:
            for n in pending:
                start=time.monotonic(); src=sources[n]; dest=obj/(n+".olean")
                rc,raw=guard.run_compiler([str(guard.compiler_binary(args.lean.resolve())),"--root",str(src.parent),
                                           "-o",str(dest),str(src)],reserve,env=env)
                expected=re.findall(r"^#print axioms (\S+)\s*$",src.read_text(encoding="utf-8"),re.M)
                audited=output_rows(raw)
                if n==AUDIT:
                    listed=declarations(ROOT/"lean")
                    names_ok=([x["query"] for x in listed]==expected and len(audited)==len(listed) and
                              all(audit_name_matches(x,r[0]) for x,r in zip(listed,audited)))
                else:
                    names_ok=[name for name,_ in audited]==expected
                valid=(names_ok and
                       all(not names or set(names.split(", "))<=STANDARD for _,names in audited))
                if rc or not valid or re.search(r"\b(warning|error):",raw):
                    (log/(n+".diagnostic.txt")).write_bytes(raw.encode())
                    print(raw); raise SystemExit(rc or 1)
                path=log/(n+".txt"); path.write_bytes(raw.encode())
                write(log/(n+".json"),dict(module=n,key=fingerprints[n],source=digest(src),object=digest(dest),
                    output=digest(path),compiler_exit=rc,elapsed_seconds=round(time.monotonic()-start,3),
                    job_peak_since_slot_acquisition=job_peak(guard),reserve_bytes=reserve))
                print("Checked",n,flush=True)
    except (guard.VerificationBusy,OSError) as err:
        (log/"guard-stop.txt").write_bytes((str(err)+"\n").encode())
        raise SystemExit(str(err))

if __name__=="__main__":
    main()
