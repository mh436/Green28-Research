"""Check new R37 modules against the R36 tree and audited R33/R32 caches under the machine-wide adaptive guard."""
import argparse,ctypes,hashlib,importlib.util,json,os,re,subprocess,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
PARENT="e6c4f3cca4904572daebb98c7c8508a3453ab79f"
GUARD="6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e"
ALLOWED={"propext","Classical.choice","Quot.sound"}
DENIED=r"\b(sorry|admit|sorryAx|axiom|native_decide|unsafe|extern|implemented_by|ofReduceBool|run_cmd|skipKernelTC)\b"
def scan(src):return not re.search(DENIED,src.decode())
def digest(b):return hashlib.sha256(b).hexdigest()
def require(v,msg):
    if not v:raise ValueError(msg)
def save(path,value):path.write_bytes((json.dumps(value,sort_keys=True,indent=2)+"\n").encode())
def imports(s):return [i for l in re.findall(rb"^import\s+([^\r\n]+)",s,re.M) for i in l.decode().split("--")[0].split()]
BASE="db1607208c495012e41d634245279d6c47584671d34037b829e124310d8db0a7"
R33="9163514f00661c6a742ca47beddaaaefb7f1c91fd52ae4507bf82149af5dc5b0"
R31="54565d3a1bf95ff9e6a1a50c7dfd17f53f53aa4f23991b5f0441e00a3f07ba50"
R32="8a8511ddcaff7fe7686c5de245205de0ec414164fe9bd0fb86f3163b185728eb"
def inherited(blob):
    direct=blob("R36/logs/verification.json")
    data=blob("R33/logs/verification.json")
    require(digest(direct)==BASE and digest(data)==R33 and digest(blob("R31/logs/verification.json"))==R31,"R36, R33 and R31 records")
    old=json.loads(direct);scope=json.loads(data)
    for k in ["toolchain","compiler_executable_sha256","pinned_packages","guard_sha256"]:
        require(old[k]==scope[k],"R33 lock "+k)
    inventory=dict(scope["historical_project_objects"])
    for v in scope["new_modules"]:
        n=v["module"]
        inventory[n]=dict(path="R33/"+("generated/" if n.startswith("Case") else "lean/")+n+".lean",source=v["source"],object=v["object"])
    data=blob("R32/logs/verification.json")
    require(digest(data)==R32,"R32 spectrum input")
    side=json.loads(data)
    for k in ["toolchain","compiler_executable_sha256","pinned_packages","guard_sha256"]:
        require(old[k]==side[k],"R32 lock "+k)
    for n,v in side["historical_project_objects"].items():
        require(inventory.get(n,v)==v,"conflicting object "+n)
        inventory[n]=v
    for v in side["new_modules"]:
        n=v["module"]
        inventory[n]=dict(path="R32/lean/"+n+".lean",source=v["source"],object=v["object"])
    return old,inventory
def oldsource(conf,blob,path):
    for ver in ("R27","R28","R33"):
        if path.startswith(ver+"/generated/"):
            return (Path(conf[ver.lower()+"_generated"])/Path(path).name).read_bytes()
    return blob(path)
def run(site,targets,rebuild=False):
    conf=json.loads(site.read_bytes());history=Path(conf["history"]).resolve()
    def git(*args):return subprocess.check_output(["git","--no-optional-locks","-C",str(history),*args])
    def blob(p):return git("show",PARENT+":"+p)
    r36,source_records=inherited(blob)
    guard_file=Path(conf["guard"]).resolve();compiler=Path(conf["lean"]).resolve()
    require(digest(guard_file.read_bytes())==GUARD and digest(compiler.read_bytes())==r36["compiler_executable_sha256"],"Guard or compiler hash")
    spec=importlib.util.spec_from_file_location("green28_guard",guard_file);g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g)
    pinned=r36["pinned_packages"];packages=Path(conf["packages"]).resolve();libs=[]
    for pkg,pin in pinned.items():
        p=packages/pkg;require(subprocess.check_output(["git","--no-optional-locks","-C",str(p),"rev-parse","HEAD"]).decode().strip()==pin,"Package revision "+pkg)
        if (p/".lake/build/lib").is_dir():libs.append(p/".lake/build/lib")
    extra=[Path(p).resolve() for p in conf.get("library_overlay",[])]
    libs=[p for p in extra if p.is_dir()]+libs
    cache=[Path(p).resolve() for p in conf["object_roots"]]
    old={n:(x["path"],x["source"],x["object"]) for n,x in source_records.items()}
    local={p.stem:p for folder in ("lean","generated") for p in (ROOT/folder).glob("*.lean")}
    if "Rejected37" in targets:
        require(targets==["Rejected37"],"Run the negative control in isolation")
        bad=ROOT/".build/negative/Rejected37.lean"
        bad.parent.mkdir(exist_ok=True,parents=True)
        bad.write_bytes((ROOT/"evidence/Rejected37.lean.txt").read_bytes())
        local["Rejected37"]=bad
    runlog=ROOT/".build/run";out=ROOT/".build/objects";out.mkdir(parents=True,exist_ok=True);runlog.mkdir(parents=True,exist_ok=True)
    cachelog=runlog/"verified-history.json";prev=json.loads(cachelog.read_bytes()) if cachelog.exists() else {}
    reused={};keys={};order=[]
    def visit(n):
        if n in keys:return
        if n in old:
            path,sh,oh=old[n];rel=Path(*n.split(".")).with_suffix(".olean");ob=next((p/rel for p in cache if (p/rel).is_file()),None)
            require(ob is not None,"Missing old module "+n)
            stable=ROOT/".build"/"ancestry"/sh
            orig=history.parent/'ancestry'/sh
            if "/generated/" in path:src=oldsource(conf,blob,path)
            elif orig.is_file():src=orig.read_bytes()
            elif stable.exists():src=stable.read_bytes()
            else:
                src=oldsource(conf,blob,path);require(digest(src)==sh,"Source differs from dependency record")
                stable.parent.mkdir(parents=True,exist_ok=True);stable.write_bytes(src)
            with ob.open("rb") as fd:object_hash=hashlib.file_digest(fd,"sha256").hexdigest()
            require(digest(src)==sh and object_hash==oh,"Stale old module "+n)
            keys[n]=oh;reused[n]=dict(path=path,source=sh,object=oh)
            for dep in imports(src):
                if dep in old:visit(dep)
            return
        require(n in local,"Unknown module "+n);src=local[n].read_bytes();require(scan(src),"Prohibited source "+n)
        deps={}
        for d in imports(src):
            if d in local or d in old:visit(d);deps[d]=keys[d]
            else:require(d.startswith(("Mathlib","Lean","Std","Init")),"Unbound project import "+d)
        keys[n]=digest(json.dumps([PARENT,GUARD,pinned,digest(src),deps],sort_keys=True).encode());order.append(n)
    for t in targets:visit(t)
    prev.update(reused);save(cachelog,prev);save(runlog/"history-latest.json",reused)
    pending=[]
    failed_inputs={(d["module"],d["key"]) for p in (ROOT/"logs/failures").glob("*.json")
                 for d in [json.loads(p.read_bytes())]}
    for n in order:
        path=runlog/(n+".json");oo=out/Path(*n.split(".")).with_suffix(".olean");raw=runlog/(n+".txt");r=json.loads(path.read_bytes()) if path.exists() else {}
        if r.get("key")==keys[n] and oo.is_file() and raw.is_file():
            with oo.open("rb") as fd:object_hash=hashlib.file_digest(fd,"sha256").hexdigest()
            if object_hash==r["object"] and digest(raw.read_bytes())==r["output"]:continue
        require((n,keys[n]) not in failed_inputs,"Previously failed unchanged input; correct "+n+" before another compiler call")
        pending.append(n)
    if not pending:print("Existing records agree; no compiler started.");return
    if "AuditR37" in targets and len(pending)==len(local):
        require(rebuild,"A full R37 compilation from an empty object set requires --rebuild")
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[out,*cache,*libs])),LEAN_NUM_THREADS="1")
    def limits():
        lim=g.ExtendedLimits();require(bool(g.kernel.QueryInformationJobObject(None,9,ctypes.byref(lim),ctypes.sizeof(lim),None)) and lim.BasicLimitInformation.LimitFlags&0x200,"Missing Windows job limit")
        return int(lim.JobMemoryLimit),int(lim.PeakJobMemoryUsed)
    try:
        sys_before=list(g.system_memory())
        with g.slot() as reserve:
            for name in pending:
                p=local[name];ob=out/Path(*name.split(".")).with_suffix(".olean");ob.parent.mkdir(parents=True,exist_ok=True);beg=time.monotonic();memory=list(g.system_memory());cap,_=limits()
                require((0<cap<=8*2**30 and reserve>=8*2**30) or (cap==12*2**30 and reserve==16*2**30),"Incorrect slot limits")
                rc=-1;raw="";exception=None
                try:rc,raw=g.run_compiler([str(g.compiler_binary(compiler)),"--root",str(p.parent),"-o",str(ob),str(p)],reserve,env=env)
                except (g.VerificationBusy,OSError) as exc:exception=exc;raw=str(exc)
                limit,peak=limits();state=dict(module=name,key=keys[name],source=digest(p.read_bytes()),compiler_exit=rc,output=digest(raw.encode()),limit_bytes=limit,slot_peak_commit_bytes=peak,reserve_bytes=reserve,memory_on_acquire=sys_before,memory_before=memory,memory_after=list(g.system_memory()),elapsed_seconds=round(time.monotonic()-beg,3))
                expect=re.findall(r"^#print axioms (\S+)$",p.read_text(encoding="utf8"),re.M)
                obs=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw,re.M)
                ok=[a for a,_ in obs]==expect and all(not b or set(b.split(", "))<=ALLOWED for _,b in obs)
                if rc or not ok or re.search(r"\b(warning|error):",raw):
                    fail=ROOT/"logs/failures";fail.mkdir(parents=True,exist_ok=True)
                    tag=name+"-"+str(time.time_ns());(fail/(tag+".txt")).write_bytes(raw.replace(str(p.parent)+os.sep,"").replace(p.as_posix(),p.name).encode())
                    (runlog/(tag+".original.txt")).write_bytes(raw.encode());save(fail/(tag+".json"),state)
                    print(raw,flush=True)
                    if exception:raise exception
                    raise SystemExit(rc or 1)
                require(name!="Rejected37","The negative control was accepted")
                (runlog/(name+".txt")).write_bytes(raw.encode());save(runlog/(name+".json"),dict(state,object=digest(ob.read_bytes())))
                print("Checked",name,state["elapsed_seconds"],state["slot_peak_commit_bytes"],flush=True)
    except (g.VerificationBusy,OSError) as e:save(runlog/"guard-stop.json",dict(reason=str(e),system_memory=list(g.system_memory())));raise SystemExit(str(e))
if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", type=Path, required=True)
    parser.add_argument("--rebuild", action="store_true", help="Authorize a full build from empty R37 objects")
    parser.add_argument("modules", nargs="+")
    options = parser.parse_args()
    run(options.config, options.modules, options.rebuild)
