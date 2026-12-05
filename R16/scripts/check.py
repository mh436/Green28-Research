"""Check only changed R16 modules. The site config supplies paths to audited caches."""
import argparse
import ctypes
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import re
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]
PARENT = "bcfbc1ee47f2d5f9e29d8fcbafc068e788bd68ce"
GUARD = "c605ee14778bb84fa2d91585bf1ff53170b5a5d2a027f3e4e13c4e2521bd478f"
DENIED = r"\b(sorry|admit|sorryAx|axiom|native_decide|unsafe|extern|implemented_by|ofReduceBool|run_cmd)\b"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def digest(data):
    return sha256(data).hexdigest()


def save(path, item):
    path.write_bytes((json.dumps(item, indent=2, sort_keys=True) + "\n").encode())


def require(ok, message):
    if not ok:
        raise ValueError(message)


def imports(data):
    return [d for s in re.findall(rb"^import\s+([^\r\n]+)", data, re.M)
            for d in s.decode().partition("--")[0].split()]


def verifier(config, targets, build):
    conf = json.loads(config.read_bytes())
    guardfile, lean, packages, history = [Path(conf[k]).resolve() for k in ("guard","lean","packages","history")]
    roots = [Path(x).resolve() for x in conf["object_roots"]]
    corroborating = [Path(x).resolve() for x in conf.get("corroborating_roots",[])]
    def git(*args):
        return subprocess.check_output(["git","--no-optional-locks","-C",str(history),*args])
    def blob(path):
        return git("show", PARENT + ":" + path)
    parent = json.loads(blob("R15/logs/verification.json"))
    require(digest(guardfile.read_bytes()) == GUARD == parent["guard_sha256"], "Unexpected shared guard")
    require(digest(lean.read_bytes()) == parent["compiler_executable_sha256"], "Unexpected compiler")
    spec = importlib.util.spec_from_file_location("shared_green28_guard", guardfile)
    guard = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(guard)
    pinned = parent["pinned_packages"]
    libs = []
    for pkg,pin in pinned.items():
        folder = packages/pkg
        rev = subprocess.check_output(["git","--no-optional-locks","-C",str(folder),"rev-parse","HEAD"]).decode().strip()
        require(rev == pin, "Package revision mismatch: " + pkg)
        lib = folder/".lake/build/lib"
        if lib.is_dir(): libs.append(lib)
    accepted = {n:{k:v[k] for k in ("source","object")} for n,v in parent["historical_project_objects"].items()}
    accepted.update({m["module"]:{k:m[k] for k in ("source","object")} for m in parent["new_modules"]})
    previous = json.loads(blob("R14/logs/verification.json"))
    for name, item in previous["historical_project_objects"].items():
        accepted.setdefault(name,{k:item[k] for k in ("source","object")})
    old = json.loads(blob("R10/logs/verification.json"))
    names = {r["module"]:r["source"] for r in old["sources"] if r["origin"] == "baseline"}
    folders = ["lean", *[f"R{r:02}/{s}" for r in (2,3,4,5,6,8,9,11,12,13,14,15) for s in ("lean","generated")]]
    for path in git("ls-tree","-r","--name-only",PARENT,*folders).decode().splitlines():
        if path.endswith(".lean"):
            key = path[5:-5].replace("/",".") if path.startswith("lean/") else Path(path).stem
            names.setdefault(key,path)
    old6 = set(re.findall(rb"^Compiled ([\w.]+)",blob("R06/logs/build.txt"),re.M))
    old10 = set(re.findall(rb"^\[([\w.]+)\] exit 0",blob("R10/logs/build.txt"),re.M))
    out = build/"objects"
    log = build/"run"
    out.mkdir(parents=True,exist_ok=True)
    log.mkdir(parents=True,exist_ok=True)
    frozen = ROOT/"logs/verification.json"
    frozen_old = json.loads(frozen.read_bytes())["historical_project_objects"] if frozen.exists() else {}
    reused = {}
    def historical(name):
        if name in reused: return
        src = blob(names[name])
        rel = Path(*name.split(".")).with_suffix(".olean")
        ob = next((r/rel for r in roots if (r/rel).is_file()),None)
        require(ob is not None, "Historical object missing: " + name)
        pair = {"source":digest(src), "object":digest(ob.read_bytes())}
        if name in accepted:
            require(accepted[name] == pair, "R15 historical hash mismatch: " + name)
        else:
            require(name.encode() in old6 or name.encode() in old10, "Historical success record missing: " + name)
            if not frozen.exists():
                require(any((r/rel).is_file() and (r/rel).resolve()!=ob.resolve()
                            and digest((r/rel).read_bytes())==pair["object"] for r in corroborating),
                        "No corroborating historical object during initial freeze: " + name)
        if frozen.exists():
            require(frozen_old.get(name) == dict(pair,path=names[name]), "Frozen cache differs: " + name)
        reused[name] = dict(pair,path=names[name])
        for dep in imports(src):
            if dep in names: historical(dep)
    sources = {p.stem:p for folder in ("lean","generated","compact") for p in (ROOT/folder).glob("*.lean")}
    visiting = set()
    order = []
    def visit(name):
        if name in order: return
        require(name in sources and name not in visiting,"Unknown input or import cycle: " + name)
        visiting.add(name)
        for dep in imports(sources[name].read_bytes()):
            if dep in sources: visit(dep)
            elif dep in names: historical(dep)
        visiting.remove(name)
        order.append(name)
    for target in targets: visit(target)
    save(log/"history-latest.json",reused)
    keys = {}
    pending = []
    for name in order:
        src = sources[name].read_bytes()
        require(not re.search(DENIED,src.decode()),"Unexpected proof escape: " + name)
        deps = {d:keys[d] if d in keys else reused[d]["object"] for d in imports(src) if d in keys or d in reused}
        keys[name] = digest(json.dumps([digest(src),deps,pinned,GUARD,PARENT],sort_keys=True).encode())
        saved = log/(name+".json")
        ob = out/(name+".olean")
        raw = log/(name+".txt")
        rec = json.loads(saved.read_bytes()) if saved.exists() else {}
        if (rec.get("key")==keys[name] and rec.get("compiler_exit")==0 and ob.is_file() and raw.is_file()
                and rec["object"]==digest(ob.read_bytes()) and rec["output"]==digest(raw.read_bytes())): continue
        pending.append(name)
    if not pending:
        print("Matching successful records; zero compiler runs.")
        return
    env = dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[out,*roots,*libs])),
               LEAN_NUM_THREADS="1",LLVM_PROFILE_FILE=str(out/"profile-%p.profraw"))
    try:
        with guard.slot() as reserve:
            for name in pending:
                src = sources[name]
                ob = out/(name+".olean")
                start = time.monotonic()
                rc,raw = guard.run_compiler([str(guard.compiler_binary(lean)),"--root",str(src.parent),
                                             "-o",str(ob),str(src)],reserve,env=env)
                expected = re.findall(r"^#print axioms (\S+)$",src.read_text(encoding="utf8"),re.M)
                observed = re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw,re.M)
                valid = [n for n,_ in observed]==expected and all(not h or set(h.split(", "))<=ALLOWED for _,h in observed)
                if rc or not valid or re.search(r"\b(warning|error):",raw):
                    (log/(name+".diagnostic.txt")).write_bytes(raw.encode())
                    (log/(name+"-"+keys[name][:12]+"-"+digest(raw.encode())[:12]+".diagnostic.txt")).write_bytes(raw.encode())
                    print(raw,flush=True)
                    raise SystemExit(rc or 1)
                limits = guard.ExtendedLimits()
                require(bool(guard.kernel.QueryInformationJobObject(None,9,ctypes.byref(limits),ctypes.sizeof(limits),None))
                        and limits.BasicLimitInformation.LimitFlags & 0x200 and limits.JobMemoryLimit==8*2**30,
                        "Missing 8-GiB Windows job cap")
                (log/(name+".txt")).write_bytes(raw.encode())
                save(log/(name+".json"),dict(module=name,key=keys[name],compiler_exit=rc,source=digest(src.read_bytes()),
                     object=digest(ob.read_bytes()),output=digest(raw.encode()),elapsed_seconds=round(time.monotonic()-start,3),
                     slot_peak_commit_bytes=int(limits.PeakJobMemoryUsed),limit_bytes=int(limits.JobMemoryLimit),
                     reserve_bytes=reserve))
                print("Checked",name,flush=True)
    except (guard.VerificationBusy,OSError) as err:
        (log/"guard-stop.txt").write_bytes((str(err)+"\n").encode())
        raise SystemExit(str(err))


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--config",type=Path,required=True)
    cli.add_argument("--build",type=Path,default=ROOT/".build")
    cli.add_argument("modules",nargs="+")
    args=cli.parse_args()
    verifier(args.config,args.modules,args.build.resolve())
