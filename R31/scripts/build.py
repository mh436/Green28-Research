"""Compile only the independent C grid traversal. No Lean or external solver."""
import argparse, os, subprocess, shutil
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
EXE=ROOT/".build"/("ranks.exe" if os.name=="nt" else "ranks")
SOURCE=ROOT/"scripts"/"ranks.c"
def build(home):
    EXE.parent.mkdir(exist_ok=True)
    opts=["-O3","-std=c11","-Wall","-Wextra","-Werror"]
    if home:
        home=home.resolve()
        lib=home/"lib"
        target=next((lib/"clang").glob("*/lib/windows/libclang_rt.builtins-x86_64.a"))
        cmd=[home/"bin/clang.exe",*opts,"-fuse-ld=lld","-nostdlib","-L"+str(lib),
             lib/"crt2.o",lib/"crtbegin.o",SOURCE,"-lmingw32","-lmingwex","-lmsvcrt",
             "-lkernel32",target,lib/"crtend.o","-o",EXE]
    else:
        cmd=[os.getenv("CC") or shutil.which("clang") or "gcc",*opts,SOURCE,"-o",EXE]
    subprocess.run(cmd,check=True)
    print("Built",EXE.name)
if __name__=="__main__":
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument("--windows-clang-home",type=Path)
    build(a.parse_args().windows_clang_home)
