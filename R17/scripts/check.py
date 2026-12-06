"""Check new R17 modules against the audited R16 object cache under the machine-wide adaptive guard."""
import argparse,ctypes,hashlib,importlib.util,json,os,re,subprocess,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
PARENT="23e09ec84e5d408fcccb34a28262c1966d99e6f0"
GUARD="6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e"
ALLOWED={"propext","Classical.choice","Quot.sound"}
UPSTREAM="FinGroupR17"
UPSTREAM_PATH="Mathlib/Algebra/Group/Fin/Basic.lean"
DENIED=r"\b(sorry|admit|sorryAx|axiom|native_decide|unsafe|extern|implemented_by|ofReduceBool|run_cmd|skipKernelTC)\b"
def digest(b):return hashlib.sha256(b).hexdigest()
def require(v,msg):
    if not v:raise ValueError(msg)
def save(path,value):path.write_bytes((json.dumps(value,sort_keys=True,indent=2)+"\n").encode())
def imports(s):return [i for l in re.findall(rb"^import\s+([^\r\n]+)",s,re.M) for i in l.decode().split("--")[0].split()]
def run(site,targets):
    conf=json.loads(site.read_bytes());history=Path(conf["history"]).resolve()
    def git(*args):return subprocess.check_output(["git","--no-optional-locks","-C",str(history),*args])
    def blob(p):return git("show",PARENT+":"+p)
    r16=json.loads(blob("R16/logs/verification.json"))
    guard_file=Path(conf["guard"]).resolve();compiler=Path(conf["lean"]).resolve()
    require(digest(guard_file.read_bytes())==GUARD and digest(compiler.read_bytes())==r16["compiler_executable_sha256"],"Guard or compiler hash")
    spec=importlib.util.spec_from_file_location("green28_guard",guard_file);g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g)
    pinned=r16["pinned_packages"];packages=Path(conf["packages"]).resolve();libs=[]
    for pkg,pin in pinned.items():
        p=packages/pkg;require(subprocess.check_output(["git","--no-optional-locks","-C",str(p),"rev-parse","HEAD"]).decode().strip()==pin,"Package revision "+pkg)
        if (p/".lake/build/lib").is_dir():libs.append(p/".lake/build/lib")
    cache=[Path(p).resolve() for p in conf["object_roots"]]
    old={n:(x["path"],x["source"],x["object"]) for n,x in r16["historical_project_objects"].items()}
    present={x["module"]:x for x in r16["new_modules"]}
    for name in git("ls-tree","-r","--name-only",PARENT,"R16/lean","R16/generated","R16/compact").decode().splitlines():
        if name.endswith(".lean"):
            n=Path(name).stem;m=present[n];old[n]=(name,m["source"],m["object"])
    local={p.stem:p for folder in ("lean","generated") for p in (ROOT/folder).glob("*.lean")}
    mathroot=packages/"mathlib"
    standin=ROOT/".build/upstream"/(UPSTREAM+".lean")
    standin.parent.mkdir(parents=True,exist_ok=True)
    canonical=subprocess.check_output(["git","--no-optional-locks","-C",str(mathroot),"show",pinned["mathlib"]+":"+UPSTREAM_PATH])
    canonical=canonical.replace(b"\r\n",b"\n")
    require((mathroot/UPSTREAM_PATH).read_bytes().replace(b"\r\n",b"\n")==canonical,"Edited upstream Fin source")
    # Preserve the successful R17 input on checkouts with either Git line-ending policy.
    upstream_bytes=canonical.replace(b"\n",b"\r\n")
    if not standin.exists() or standin.read_bytes()!=upstream_bytes:standin.write_bytes(upstream_bytes)
    local[UPSTREAM]=standin
    runlog=ROOT/".build/run";out=ROOT/".build/objects";out.mkdir(parents=True,exist_ok=True);runlog.mkdir(parents=True,exist_ok=True)
    cachelog=runlog/"verified-history.json";prev=json.loads(cachelog.read_bytes()) if cachelog.exists() else {}
    reused={};keys={};order=[]
    def visit(n):
        if n in keys:return
        if n in old:
            path,sh,oh=old[n];rel=Path(*n.split(".")).with_suffix(".olean");ob=next((p/rel for p in cache if (p/rel).is_file()),None)
            require(ob is not None,"Missing old module "+n)
            stable=ROOT/".build"/"ancestry"/sh
            if stable.exists():src=stable.read_bytes()
            else:
                src=blob(path);require(digest(src)==sh,"Source does not match the R16 manifest")
                stable.parent.mkdir(parents=True,exist_ok=True);stable.write_bytes(src)
            require(digest(src)==sh and digest(ob.read_bytes())==oh,"Stale old module "+n)
            keys[n]=oh;reused[n]=dict(path=path,source=sh,object=oh)
            for dep in imports(src):
                if dep in old:visit(dep)
            return
        require(n in local,"Unknown module "+n);src=local[n].read_bytes();require(not re.search(DENIED,src.decode()),"Prohibited source "+n)
        if n==UPSTREAM:require(src==upstream_bytes,"Changed upstream input")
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
        if r.get("key")==keys[n] and oo.is_file() and raw.is_file() and digest(oo.read_bytes())==r["object"] and digest(raw.read_bytes())==r["output"]:continue
        require((n,keys[n]) not in failed_inputs,"Previously failed unchanged input; correct "+n+" before another compiler call")
        pending.append(n)
    if not pending:print("Existing records agree; no compiler started.");return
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
                (runlog/(name+".txt")).write_bytes(raw.encode());save(runlog/(name+".json"),dict(state,object=digest(ob.read_bytes())))
                print("Checked",name,flush=True)
    except (g.VerificationBusy,OSError) as e:save(runlog/"guard-stop.json",dict(reason=str(e),system_memory=list(g.system_memory())));raise SystemExit(str(e))
if __name__=="__main__":
    c=argparse.ArgumentParser(description=__doc__);c.add_argument("--config",type=Path,required=True);c.add_argument("modules",nargs="+");a=c.parse_args();run(a.config,a.modules)
