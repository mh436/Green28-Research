"""Check the R05/R06 release, then compile and axiom-audit the R07 extension."""
import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

sys.dont_write_bytecode=True
from generate import DIGEST, ROOT, generate, write
from controls import check as corruption_controls, compare_trace

BASE="de51ed1e6f27ccba2ecca66b8fd4416e82176f73"
RELEASE="2d2b2e5cbd53312a44c588608fc52abb88e67502"
R05_TREE="7b941ef7a42c657a678326c0993934f9d9a20ddb"
R06_TREE="50679380a58621ebe0aab4a0203b7e4cc75d8f2c"
QUERY=re.compile(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$")
TRUST={"propext","Classical.choice","Quot.sound"}
FORBIDDEN=re.compile(r"\b(?:sorry|admit|sorryAx|axiom|native_decide|ofReduceBool|unsafe|run_cmd|implemented_by|extern|opaque)\b")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def git(folder,*args):
    return subprocess.check_output(["git","--no-optional-locks","-C",str(folder),*args],encoding="utf8").strip()


def check_axioms(content,expected):
    names=[]
    for line in content.splitlines():
        item=QUERY.fullmatch(line)
        if not item:
            raise ValueError("Unexpected non-audit output: "+line)
        name,dependencies=item.groups()
        if dependencies and not set(dependencies.split(", "))<=TRUST:
            raise ValueError((name,dependencies))
        names.append(name)
    if sorted(names)!=sorted(expected):
        raise ValueError(("Axiom query inventory mismatch",len(names),len(expected)))
    return names


def rebuild(args):
    work=ROOT/".build"
    work.mkdir(exist_ok=True)
    run=Path(tempfile.mkdtemp(dir=work,prefix="r07-"))
    checkout=(args.verified_release or args.release).resolve()
    if git(checkout,"rev-parse","HEAD")!=RELEASE:
        raise ValueError("Select the archived R05/R06 release candidate at "+RELEASE)
    if args.verified_release:
        release=checkout
    else:
        release=run/"release"
        subprocess.run(["git","clone","--local","--no-hardlinks","--quiet",str(checkout),str(release)],check=True)
        cmd=[sys.executable,"-B",str(release/"replay_r06.py"),"--jobs",str(args.jobs)]
        for flag,path in [("--lean",args.lean),("--packages",args.packages)]:
            if path:
                cmd.extend([flag,str(path.resolve())])
        subprocess.run(cmd,cwd=release,check=True)
    if git(release,"status","--porcelain","--untracked-files=no"):
        raise ValueError("Modified tracked files in the R05/R06 checkout")
    if git(release,"rev-parse","HEAD:R05")!=R05_TREE or git(release,"rev-parse","HEAD:R06")!=R06_TREE:
        raise ValueError("The candidate's archived R05 or R06 tree differs from the reviewed input")
    verified=json.loads((release/".replay/verified.json").read_text("utf8"))
    if (verified["baseline"],verified["modules"],verified["compared_generated_sources"],verified["r05_files_verified"],
        verified["r05_build_crlf"])!=(BASE,161,112,22,44):
        raise ValueError("Prior clean release replay missing")
    baseline=release/".replay/baseline"
    if git(baseline,"rev-parse","HEAD")!=BASE or digest(baseline/"R02/evidence/finite32-certificates.zip")!=DIGEST:
        raise ValueError("Wrong R04 input")
    old_objects=release/verified["new_project_object_directory"]
    old_run=old_objects.parents[2]
    if not (old_objects/"Final.olean").is_file() or len(list(old_objects.rglob("*.olean")))!=161:
        raise ValueError("R06 project object inventory differs")
    for name,expected in verified["audit_sha256"].items():
        if digest(old_run/"logs"/name)!=expected or digest(release/"R06/logs"/name)!=expected:
            raise ValueError("R06 replay log mismatch: "+name)
    packages=args.packages.resolve() if args.packages else baseline/"lean/.lake/packages"
    manifest=json.loads((baseline/"lean/lake-manifest.json").read_text("utf8"))
    libs=[]
    for dep in manifest["packages"]:
        p=packages/dep["name"]
        if git(p,"rev-parse","HEAD")!=dep["rev"]:
            raise ValueError("Wrong dependency: "+dep["name"])
        if (p/".lake/build/lib").is_dir():
            libs.append(p/".lake/build/lib")
    if args.lean:
        lean=args.lean.resolve()
    else:
        prefix=subprocess.check_output(["lean","--print-prefix"],cwd=baseline/"lean",encoding="utf8").strip()
        lean=Path(prefix)/"bin/lean.exe"
    objects=run/"objects"
    objects.mkdir()
    env=os.environ.copy()
    env["LEAN_NUM_THREADS"]="1"
    for name in ("LEAN_SYSROOT","LEAN_SRC_PATH"):
        env.pop(name,None)
    env["LEAN_PATH"]=os.pathsep.join(map(str,[objects,old_objects,*libs]))
    env["LLVM_PROFILE_FILE"]=str(run/"profile-%p.profraw")

    def invoke(*arguments,source=None):
        proc=subprocess.run([str(lean),*map(str,arguments)],cwd=run,env=env,input=source,encoding="utf8",
                            stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=1800)
        if proc.returncode:
            raise RuntimeError(str(arguments[-1])+"\n"+proc.stdout[-16000:])
        return proc.stdout.strip()

    version=invoke("--version")
    if "version 4.12.0, x86_64-w64-windows-gnu, commit dc2533473114" not in version:
        raise ValueError(version)
    gen=run/"generated"
    rows=generate(release,gen)
    gold={p.split("/")[1]:s for s,p in (line.split("  ",1) for line in (ROOT/"generated.sha256").read_text("utf8").splitlines())}
    filenames={p.name for p in gen.glob("*.lean")}
    if filenames!=set(gold):
        raise ValueError("Unexpected generated file set")
    for name in filenames:
        if gold[name]!=digest(gen/name):
            raise ValueError("Changed generated Lean source: "+name)
    if rows!=json.loads((ROOT/"logs/degree-pairs.json").read_text("utf8")):
        raise ValueError("Changed profile, degree or source inventory")
    trace_rows=compare_trace(baseline/"R02/evidence/finite32-certificates.zip",gen,rows)
    write(run/"trace-inventory.json",json.dumps(trace_rows,indent=2)+"\n")
    files={p.stem:p for folder in (ROOT/"lean",gen) for p in folder.glob("*.lean") if p.stem!="R07Audit"}
    code={n:p.read_text("utf8") for n,p in files.items()}
    audit=(ROOT/"lean/R07Audit.lean").read_text("utf8")
    for name,source in {**code,"R07Audit":audit}.items():
        if FORBIDDEN.search(source):
            raise ValueError("Disallowed proof primitive in "+name)
    deps={n:set(re.findall(r"^import\s+(\S+)",s,re.M))&files.keys() for n,s in code.items()}
    logs=run/"logs"
    logs.mkdir(exist_ok=True)
    scans=logs/"pair-axioms"
    scans.mkdir(exist_ok=True)
    trace=(logs/"build.txt").open("w",encoding="utf8",newline="\n")
    def note(s):
        print(s,flush=True)
        print(s,file=trace,flush=True)
    note(version)
    note("R01–R06 rebuilt into an initially empty object directory: 161 modules, 112 generated sources, four matching audits.")
    note("R07 object directory starts empty. Fixed R02 archive "+DIGEST)
    compiled=set()
    def build_one(name):
        path=files[name]
        out=invoke("--root="+str(path.parent),"-o",objects/(name+".olean"),path)
        if name.startswith("Pair"):
            private=re.findall(r"^private theorem (h\d+)\b",code[name],re.M)
            expected=[f"_private.{name}.0.Green28R07.{name}.{n}" for n in private]
            expected += [f"Green28R07.{name}.{n}" for n in ("unsat","decoded","covered")]
            check_axioms(out,expected)
            write(scans/(name+".txt"),out+"\n")
        elif out:
            raise ValueError(name+"\n"+out)
        return name

    def build_to(target):
        pending=set()
        def include(n):
            if n in compiled or n in pending:
                return
            pending.add(n)
            for needed in deps[n]:
                include(needed)
        include(target)
        active=set()
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            while pending or active:
                ready=sorted(n for n in pending if deps[n]<=compiled)
                for n in ready[:args.jobs-len(active)]:
                    pending.remove(n)
                    active.add(pool.submit(build_one,n))
                if not active:
                    raise ValueError("Cyclic project imports")
                done,active=wait(active,return_when=FIRST_COMPLETED)
                for future in done:
                    n=future.result()
                    compiled.add(n)
                    note("Compiled "+n)

    def milestone(module,theorem,filename):
        build_to(module)
        out=invoke("--stdin",source=f"import {module}\n#check {theorem}\n#print axioms {theorem}\n")
        check_axioms("\n".join(x for x in out.splitlines() if x.startswith("'")),[theorem])
        write(logs/filename,out+"\n")
        note("Verified "+theorem)

    milestone("R07Pilot","Green28R07.pilot_seven_fifteen","pilot.txt")
    milestone("Through23","Green28R07.fair_through_twenty_three","milestone-23.txt")
    build_to("Through24")
    if compiled!=set(files):
        raise ValueError("Uncompiled module")
    public=[]
    for n,s in sorted(code.items()):
        if n.startswith("Pair"):
            public.extend(f"Green28R07.{n}.{th}" for th in ("unsat","decoded","covered"))
        else:
            found=["Green28R07."+th for th in re.findall(r"^theorem ([\w.]+)",s,re.M)]
            public.extend(found)
    results=[]
    for k in range(0,len(public),40):
        batch=public[k:k+40]
        out=invoke("--stdin",source="import Through24\n"+"\n".join("#print axioms "+n for n in batch))
        check_axioms(out,batch)
        results.append(out)
    write(logs/"r07-public-axioms.txt","\n".join(results)+"\n")
    out=invoke("--stdin",source=audit)
    check_axioms("\n".join(x for x in out.splitlines() if x.startswith("'")),re.findall(r"^#print axioms (\S+)$",audit,re.M))
    write(logs/"final-theorems.txt",out+"\n")
    write(logs/"negative-controls.txt",corruption_controls(lean,env,run,gen))
    result={"baseline":BASE,"r05_tree":git(release,"rev-parse","HEAD:R05"),"r06_tree":git(release,"rev-parse","HEAD:R06"),
            "r02_sha256":DIGEST,"version":version,"r06_modules":161,"r07_modules":len(compiled),
            "degree_pairs":len(rows),"rup_additions":sum(r["rup_additions"] for r in rows),
            "algebraic_profiles":sum(r["profiles"] for r in rows),"generated_lean_sources":len(filenames),
            "public_theorems":len(public),"private_rup_and_base_theorems":sum(r["private_theorems"] for r in rows),
            "public_axioms_sha256":digest(logs/"r07-public-axioms.txt"),
            "types_and_axioms_sha256":digest(logs/"final-theorems.txt"),
            "pairs":[{"m":r["m"],"n":r["n"],"rup_additions":r["rup_additions"],"profiles":r["profiles"],
                      "decoded":"rfl","kernel_checked":True,"private_theorems":r["private_theorems"],
                      "query_log_sha256":digest(scans/(r["module"]+".txt"))} for r in rows]}
    write(logs/"verification.json",json.dumps(result,indent=2)+"\n")
    note(f"{len(compiled)} R07 modules; {len(rows)} new splits; {result['rup_additions']} additions; "
         f"{len(public)} public and {result['private_rup_and_base_theorems']} private theorem audits.")
    trace.close()


if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--release",type=Path,default=ROOT/"release/candidate",help="local R05/R06 candidate clone")
    ap.add_argument("--verified-release",type=Path,help="continue phase two of an already completed clean R06 replay")
    ap.add_argument("--lean",type=Path)
    ap.add_argument("--packages",type=Path)
    ap.add_argument("--jobs",type=int,choices=(1,),default=1)
    rebuild(ap.parse_args())
