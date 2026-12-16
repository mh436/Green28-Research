"""Selected original C inputs under Clang undefined-behaviour traps. No full enumeration."""
from pathlib import Path
import argparse, subprocess, time
from check import ROOT,require,save,digest
from geometry import D,masks,request

CASES=[(4,8),(4,16),(5,13),(6,7)]
def compile_one(home,src,out):
    cmd=["clang","-O1","-std=c11","-Wall","-Wextra","-Werror",
         "-fsanitize=undefined","-fsanitize-trap=undefined"]
    if home:
        lib=home/"lib"
        runtime=next((lib/"clang").glob("*/lib/windows/libclang_rt.builtins-x86_64.a"))
        cmd[0]=home/"bin/clang.exe"
        cmd += ["-fuse-ld=lld","-nostdlib","-L"+str(lib),lib/"crt2.o",lib/"crtbegin.o",
                src,"-lmingw32","-lmingwex","-lmsvcrt","-lkernel32",runtime,lib/"crtend.o"]
    else:cmd+=[src]
    subprocess.run([*cmd,"-o",out],check=True)

def run(home):
    if home:home=home.resolve()
    base=ROOT/".build"/"sanitized"
    base.mkdir(exist_ok=True,parents=True)
    rows=[]
    for arm in ("rank25","rays25"):
        src=D/("ranks25.c" if arm=="rank25" else "rays25.c")
        exe=base/(arm+".exe" if home else arm)
        compile_one(home,src,exe)
        for r,c in CASES:
            st=time.monotonic()
            data=None if arm=="rank25" else request(r,c,masks(r,c))
            args=[str(r),str(c),"25"] if arm=="rank25" else []
            output=subprocess.check_output([exe,*args],input=data)
            seconds=round(time.monotonic()-st,3)
            raw=(D/arm/f"case{r:02}-{c:02}.txt").read_bytes()
            require(raw.splitlines()==output.splitlines(),"new C output mismatch")
            item=dict(arm=arm,r=r,c=c,source=digest(src.read_bytes()),actual=digest(output),
                      program=digest(exe.read_bytes()),seconds=seconds,byte_equal=raw==output)
            rows.append(item)
            print(arm,r,c,seconds,"exact bytes",raw==output,flush=True)
    return dict(mode="clang -O1 -fsanitize=undefined -fsanitize-trap=undefined",samples=rows)

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--windows-clang-home",type=Path)
    data=run(parser.parse_args().windows_clang_home)
    save(ROOT/".build"/"samples-replayed.json",data)
