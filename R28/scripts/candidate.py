"""Create one R28 commit in an isolated object directory, then restore its incremental bundle."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from check import PARENT, ROOT, digest, require, save

REF="refs/heads/codex/r28"

def git(repo,*args,data=None,env=None):
    return subprocess.check_output(["git","--no-optional-locks","-C",str(repo),*args],input=data,env=env)

def init(path,alternate,bare):
    prefix=path if bare else path/".git"
    if not (prefix/"HEAD").is_file():
        subprocess.run(["git","init","--quiet",*(["--bare"] if bare else []),str(path)],check=True)
    dest=prefix/"objects/info/alternates"
    objects=Path(git(alternate,"rev-parse","--path-format=absolute","--git-path","objects").decode().strip())
    # Historical round caches share objects. List ancestors first so Git can reuse
    # them directly even when their original chain exceeds its recursion limit.
    roots=[]
    seen=set()
    def collect(store):
        store=store.resolve()
        if store in seen:
            return
        seen.add(store)
        links=store/"info/alternates"
        if links.is_file():
            for link in links.read_text(encoding="utf8").splitlines():
                if link and not link.startswith("#"):
                    collect(store/link)
        roots.append(store.as_posix())
    collect(objects)
    value=("\n".join(roots)+"\n").encode()
    if dest.exists():
        previous=dest.read_bytes()
        require(previous in (value,(objects.resolve().as_posix()+"\n").encode()),"Alternate object database differs")
        if previous==value:
            return
    dest.write_bytes(value)

def replay(script,*args):
    return subprocess.check_output([sys.executable,"-X","utf8","-S","-B",str(script),*args]).decode().strip()

def main(parent_repo):
    zip_path=ROOT/"Green28-R28-review.zip"
    require(zip_path.is_file(),"Run archive.py --pack first")
    replay(ROOT/"scripts/archive.py")
    build=ROOT/".build"
    build.mkdir(exist_ok=True)
    repo=build/"history.git"
    init(repo,parent_repo,True)
    with ZipFile(zip_path) as z:
        entries={n.removeprefix("Green28-R28/"):z.read(n) for n in z.namelist()}
    inputs={n.removeprefix("inputs/"):entries.pop(n) for n in list(entries) if n.startswith("inputs/R27/")}
    require(len(inputs)==8 and all(git(repo,"show",PARENT+":"+n)==b for n,b in inputs.items()),"Inherited trace bytes")
    require(digest(git(repo,"show",PARENT+":R27/logs/audit.txt"))==json.loads(entries["evidence/inputs.json"])["prior_audit"],"Parent audit bytes")
    for file in ("combine.py","emit.py","sector_lean.py","rup_check.py","lean_guard.py"):
        require(git(repo,"show",PARENT+":R27/scripts/"+file)==entries["scripts/"+file],"Parent script "+file)
    provenance=json.loads(entries["logs/verification.json"])
    parent_bytes=git(repo,"show",PARENT+":R27/logs/verification.json")
    require(digest(parent_bytes)==provenance["parent_verification_sha256"],"R27 manifest binding")
    historical=json.loads(parent_bytes)
    previous={n:(v["source"],v["object"]) for n,v in historical["historical_project_objects"].items()}
    previous.update({v["module"]:(v["source"],v["object"]) for v in historical["new_modules"]})
    for n,v in provenance["historical_project_objects"].items():
        require(previous[n]==(v["source"],v["object"]),"R27 source/object binding: "+n)
    require(historical["toolchain"]==provenance["toolchain"] and
            historical["pinned_packages"]==provenance["pinned_packages"] and
            historical["compiler_executable_sha256"]==provenance["compiler_executable_sha256"],
            "Recorded toolchain differs from the R27 parent")
    env=dict(os.environ,GIT_INDEX_FILE=str(build/"r28.index"))
    git(repo,"read-tree",PARENT,env=env)
    update=[]
    for n,data in sorted(entries.items()):
        require((ROOT/n).read_bytes()==data,"Loose/ZIP bytes differ: "+n)
        oid=git(repo,"hash-object","-w","--stdin",data=data).decode().strip()
        update.append(f"100644 {oid}\tR28/{n}\n")
    git(repo,"update-index","--index-info",data="".join(update).encode(),env=env)
    tree=git(repo,"write-tree",env=env).decode().strip()
    exists=subprocess.run(["git","-C",str(repo),"show-ref","--verify","--quiet",REF]).returncode==0
    if exists:
        commit=git(repo,"rev-parse",REF).decode().strip()
        require(git(repo,"rev-parse",commit+"^{tree}").decode().strip()==tree,"Candidate already exists with different content")
    else:
        commit=git(repo,"-c","user.name=Green28-Research","-c","user.email=codex@localhost","-c","commit.gpgSign=false",
                   "commit-tree",tree,"-p",PARENT,"-m","Close the eight residual grids and prove fairness through eighteen terms in Lean").decode().strip()
        git(repo,"update-ref",REF,commit,"0"*40)
    require(git(repo,"rev-parse",commit+"^").decode().strip()==PARENT,"Wrong parent")
    paths=git(repo,"diff-tree","--no-commit-id","--name-only","-r",PARENT,commit).decode().splitlines()
    require(paths==sorted("R28/"+n for n in entries),"Unexpected changes outside R28")
    bundle=ROOT/"Green28-R28.bundle"
    git(repo,"bundle","create",str(bundle),REF,"^"+PARENT)
    require(git(repo,"bundle","list-heads",str(bundle)).decode().split()==[commit,REF],"Wrong bundle ref")
    sha=digest(bundle.read_bytes())
    bundle.with_suffix(".bundle.sha256").write_bytes(f"{sha}  {bundle.name}\n".encode())
    with TemporaryDirectory(dir=build) as temp:
        work=Path(temp)/"restore"
        init(work,parent_repo,False)
        require(subprocess.run(["git","-C",str(work),"cat-file","-e",commit+"^{commit}"],capture_output=True).returncode!=0,
                "Restoration must begin without the candidate")
        git(work,"bundle","verify",str(bundle))
        git(work,"bundle","unbundle",str(bundle))
        require(git(work,"rev-list",PARENT+".."+commit).decode().split()==[commit],"Wrong commit sequence")
        git(work,"config","core.sparseCheckout","true")
        git(work,"config","core.sparseCheckoutCone","false")
        (work/".git/info/sparse-checkout").write_bytes(("/.gitattributes\n/R28/\n"+"".join("/"+n+"\n" for n in sorted(inputs))).encode())
        git(work,"-c","core.autocrlf=true","-c","advice.detachedHead=false","checkout","--quiet","--detach",commit)
        for n,data in inputs.items(): require((work/n).read_bytes()==data,"Inherited input differs: "+n)
        for n,data in entries.items(): require((work/"R28"/n).read_bytes()==data,"Restored bytes differ: "+n)
        require(not git(work,"-c","core.autocrlf=true","status","--porcelain"),"Dirty restored worktree")
        check=replay(work/"R28/scripts/archive.py","--pack","--regenerate","--full")
        require((work/"R28"/zip_path.name).read_bytes()==zip_path.read_bytes(),"Restored ZIP repacks differently")
        controls=json.loads(entries["evidence/controls.json"])
        check=check.splitlines()[-1]
    save(ROOT/"ARCHIVE.json",dict(parent=PARENT,candidate=commit,tree=tree,ref=REF,entries=len(entries),
         changed_paths=paths,review_zip_sha256=digest(zip_path.read_bytes()),bundle_sha256=sha,
         bundle_bytes=bundle.stat().st_size,review_zip_bytes=zip_path.stat().st_size,restore_check=check,
         restored_identical_files=len(entries),inherited_trace_files=len(inputs),restored_repack_byte_equal=True,restored_generated_audit_source=True,
         restored_exact_control_groups=sorted(controls),replay_site_packages=False,publication="local review candidate"))
    print(commit,sha,digest(zip_path.read_bytes()),sep="\n")

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--parent-repo",type=Path,required=True)
    main(parser.parse_args().parent_repo.resolve())
