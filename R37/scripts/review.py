"""Run the reviewer's verifier in a private copy. Optional full traversals are explicit."""
import argparse,json,shutil,subprocess,sys
from tempfile import TemporaryDirectory
from pathlib import Path
from check import ROOT,require

def main(all_cases,home):
    scratch=ROOT/".build"
    scratch.mkdir(exist_ok=True)
    source=ROOT/"external"
    with TemporaryDirectory(dir=scratch) as tmp:
        dst=Path(tmp)/"verify"
        skip=[".build","__pycache__"]
        if all_cases:skip+=["rank25","rays25","full24.json","full25.json"]
        shutil.copytree(source,dst,ignore=shutil.ignore_patterns(*skip))
        def run(name,*args):
            subprocess.run([sys.executable,"-X","utf8","-B","-S",name,*args],check=True,cwd=dst)
        if all_cases:
            opts=["--windows-clang-home",home.resolve()] if home else []
            for build,driver in [("build25.py","collect25.py"),("buildrays.py","double25.py")]:
                run(build,*opts)
                run(driver)
            for directory in ["rank25","rays25"]:
                files=sorted((source/directory).glob("*.txt"))
                require(len(files)==45,"raw group count")
                for f in files:
                    require(f.read_bytes().splitlines()==(dst/directory/f.name).read_bytes().splitlines(),"C output "+f.name)
        run("verify25.py")
        for f in ("full24.json","full25.json","proof24.json","proof25.json","small25.json"):
            read=lambda root:json.loads((root/f).read_bytes())
            old,new=read(source),read(dst)
            if all_cases and f=="small25.json":
                for group in (old,new):
                    for row in group["cases"]:
                        for arm in ("a","b"):
                            for k in ("binary","exe","seconds","raw"):row[arm].pop(k,None)
            require(old==new,"reviewer data "+f)
            print(f,"same JSON; identical bytes:",(source/f).read_bytes()==(dst/f).read_bytes())

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--enumerate",action="store_true",help="Long optional rebuild of both searches")
    parser.add_argument("--windows-clang-home",type=Path)
    a=parser.parse_args()
    main(a.enumerate,a.windows_clang_home)
