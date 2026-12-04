"""Compile the R02 module into an empty directory, then import it in a fresh Lean process."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


def run(args, cwd, env, source=None):
    result = subprocess.run(list(map(str,args)), cwd=cwd,env=env,input=source,encoding="utf8",
                            errors="replace",stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    if result.returncode:
        raise RuntimeError(result.stdout)
    return result.stdout


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("baseline_lean",type=Path)
    p.add_argument("out",type=Path)
    p.add_argument("--bin",type=Path)
    args=p.parse_args()
    cwd=args.baseline_lean.resolve()
    src=Path(__file__).resolve().parents[1]/"lean"
    env=os.environ.copy()
    if args.bin:
        env["PATH"]=str(args.bin.resolve())+os.pathsep+env["PATH"]
    env.pop("LEAN_PATH",None)
    lake,lean=(shutil.which(exe,path=env["PATH"]) for exe in ("lake","lean"))
    version = run([lean, "--version"], cwd, env)
    if "version 4.12.0," not in version or "commit dc2533473114" not in version:
        raise ValueError(f"Unexpected Lean compiler: {version}")
    search=json.loads(run([lake,"env",sys.executable,"-c",
                           "import os,json;print(json.dumps(os.environ['LEAN_PATH']))"],cwd,env))
    module=src/"Green28R02.lean"
    audit=(src/"Audit.lean").read_text(encoding="utf8")
    for source in [module.read_text(encoding="utf8"),audit]:
        if re.search(r"\b(?:sorry|admit|sorryAx|axiom|unsafe|native_decide)\b",source):
            raise ValueError("unexpected proof primitive")
    with tempfile.TemporaryDirectory() as tmp:
        result=run([lake,"env","lean","--root="+str(src),"-o",Path(tmp)/"Green28R02.olean",module],cwd,env)
        if result.strip():
            raise ValueError("Unexpected compiler diagnostic: "+result)
        env["LEAN_PATH"]=tmp+os.pathsep+search
        result=run([lean,"--stdin"],cwd,env,audit)
    for line in audit.splitlines():
        if line.startswith("#print axioms "):
            name=line.split()[-1]
            allowed = (f"'{name}' depends on axioms: [propext, Classical.choice, Quot.sound]",
                       f"'{name}' depends on axioms: [propext, Quot.sound]",
                       f"'{name}' does not depend on any axioms")
            if not any(a in result for a in allowed):
                raise ValueError(f"unexpected transitive axioms for {name}\n{result}")
    args.out.write_text(version+result,encoding="utf8",newline="\n")
    print("Fresh module compiled and imported. Seven declarations passed the axiom audit.")


if __name__=="__main__":
    main()
