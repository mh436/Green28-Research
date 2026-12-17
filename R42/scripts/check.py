"""Check new R42 modules against the R41 tree and audited R41 caches under the machine-wide adaptive guard."""
import argparse,ctypes,hashlib,importlib.util,json,os,re,subprocess,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
PARENT="ef28004a04beeef6132d3067af56078b9330e6f3"
GUARD="6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e"
ALLOWED={"propext","Classical.choice","Quot.sound"}
DENIED=r"\b(sorry|admit|sorryAx|axiom|native_decide|unsafe|extern|implemented_by|ofReduceBool|run_cmd|skipKernelTC)\b"
def scan(src):return not re.search(DENIED,src.decode())
def digest(b):return hashlib.sha256(b).hexdigest()
def require(v,msg):
    if not v:raise ValueError(msg)
def save(path,value):path.write_bytes((json.dumps(value,sort_keys=True,indent=2)+"\n").encode())
def imports(s):return [i for l in re.findall(rb"^import\s+([^\r\n]+)",s,re.M) for i in l.decode().split("--")[0].split()]
BASE="5ad0f46ad6fec66d3d1ecc84611f155a1e5e40a499db071912fd396eb81e24af"
R34="8539fa0a3199c6dcd7f143b6227f770ab52ef8c54f78dec7da3c27ab9a000705"
R32="8a8511ddcaff7fe7686c5de245205de0ec414164fe9bd0fb86f3163b185728eb"
def inherited(blob):
    raw=blob("R41/logs/verification.json")
    ref=blob("R34/logs/verification.json")
    require(digest(raw)==BASE and digest(ref)==R34,"binding")
    direct=json.loads(raw);prior=json.loads(ref)
    for k in ["toolchain","compiler_executable_sha256","pinned_packages","guard_sha256"]:
        require(prior[k]==direct[k],"R34 lock "+k)
    inventory=dict(direct["historical_project_objects"])
    for v in direct["new_modules"]:
        n=v["module"]
        inventory[n]=dict(path="R41/lean/"+n+".lean",source=v["source"],object=v["object"])
    side=blob("R32/logs/verification.json")
    require(digest(side)==R32,"R32 binding")
    ref21=json.loads(side)
    for k in ["toolchain","compiler_executable_sha256","pinned_packages","guard_sha256"]:
        require(ref21[k]==direct[k],"R32 lock "+k)
    for n,v in ref21["historical_project_objects"].items():
        require(inventory.get(n,v)==v,"conflicting historical records for "+n)
        inventory[n]=v
    for v in ref21["new_modules"]:
        n=v["module"]
        inventory[n]=dict(path="R32/lean/"+n+".lean",source=v["source"],object=v["object"])
    old=blob("R39/logs/verification.json")
    require(digest(old)=="ab044e8a65939efc884e99f9a9a702ef0fb31992ef099e8a91db25e3ec465679","R39 binding")
    prev=json.loads(old)
    for k in ["toolchain","compiler_executable_sha256","pinned_packages","guard_sha256"]:
        require(prev[k]==direct[k],"R39 lock "+k)
    for v in prev["new_modules"]:
        n=v["module"]
        inventory[n]=dict(path="R39/lean/"+n+".lean",source=v["source"],object=v["object"])
    return direct,inventory
def oldsource(conf,blob,path):
    return blob(path)
def run(site,targets,rebuild=False):
    conf=json.loads(site.read_bytes());history=Path(conf["history"]).resolve()
    def git(*args):return subprocess.check_output(["git","--no-optional-locks","-C",str(history),*args])
    def blob(p):return git("show",PARENT+":"+p)
    r41,source_records=inherited(blob)
    guard_file=Path(conf["guard"]).resolve();compiler=Path(conf["lean"]).resolve()
    require(digest(guard_file.read_bytes())==GUARD and digest(compiler.read_bytes())==r41["compiler_executable_sha256"],"Guard or compiler hash")
    spec=importlib.util.spec_from_file_location("green28_guard",guard_file);g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g)
    pinned=r41["pinned_packages"];packages=Path(conf["packages"]).resolve();libs=[]
    for pkg,pin in pinned.items():
        p=packages/pkg;require(subprocess.check_output(["git","--no-optional-locks","-C",str(p),"rev-parse","HEAD"]).decode().strip()==pin,"Package revision "+pkg)
        if (p/".lake/build/lib").is_dir():libs.append(p/".lake/build/lib")
    extra=[Path(p).resolve() for p in conf.get("library_overlay",[])]
    libs=[p for p in extra if p.is_dir()]+libs
    cache=[Path(p).resolve() for p in conf["object_roots"]]
    old={n:(x["path"],x["source"],x["object"]) for n,x in source_records.items()}
    local={p.stem:p for folder in ("lean","generated") for p in (ROOT/folder).glob("*.lean")}
    if "Rejected42" in targets:
        require(targets==["Rejected42"],"Run the negative control in isolation")
        bad=ROOT/".build/negative/Rejected42.lean"
        bad.parent.mkdir(exist_ok=True,parents=True)
        bad.write_bytes((ROOT/"evidence/Rejected42.lean.txt").read_bytes())
        local["Rejected42"]=bad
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
            if orig.is_file():src=orig.read_bytes()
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
    if "AuditR42" in targets and len(pending)==len(local):
        require(rebuild,"A full R42 compilation from an empty object set requires --rebuild")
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
                require(name!="Rejected42","The negative control was accepted")
                (runlog/(name+".txt")).write_bytes(raw.encode());save(runlog/(name+".json"),dict(state,object=digest(ob.read_bytes())))
                print("Checked",name,state["elapsed_seconds"],state["slot_peak_commit_bytes"],flush=True)
    except (g.VerificationBusy,OSError) as e:save(runlog/"guard-stop.json",dict(reason=str(e),system_memory=list(g.system_memory())));raise SystemExit(str(e))
if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", type=Path, required=True)
    parser.add_argument("--rebuild", action="store_true", help="Authorize a full build from empty R42 objects")
    parser.add_argument("modules", nargs="+")
    options = parser.parse_args()
    run(options.config, options.modules, options.rebuild)
