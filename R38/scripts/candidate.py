"""Create one R38 commit in an isolated object directory, then restore its incremental bundle."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from check import inherited, PARENT, ROOT, digest, require, save

REF="refs/heads/codex/r38"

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
    zip_path=ROOT/"Green28-R38-review.zip"
    require(zip_path.is_file(),"Run archive.py --pack first")
    replay(ROOT/"scripts/archive.py")
    build=ROOT/".build"
    build.mkdir(exist_ok=True)
    repo=build/"history.git"
    init(repo,parent_repo,True)
    with ZipFile(zip_path) as z:
        entries={n.removeprefix("Green28-R38/"):z.read(n) for n in z.namelist()}
    provenance=json.loads(entries["logs/verification.json"])
    historical,previous=inherited(lambda n:git(repo,"show",PARENT+":"+n))
    for n,v in provenance["historical_project_objects"].items():
        require(all(previous[n][k]==v[k] for k in ("path","source","object")),"Parent source/object binding "+n)
    for name,expected in json.loads(entries["evidence/first-read.json"])["history"].items():
        require(digest(git(repo,"show",PARENT+":R34/"+name))==expected,"R34 provenance "+name)
    checked=list(provenance["historical_project_objects"].items())
    batch=git(repo,"cat-file","--batch",data="".join(PARENT+":"+v["path"]+"\n" for _,v in checked).encode())
    cursor=0
    for n,v in checked:
        end=batch.index(b"\n",cursor)
        _,kind,num=batch[cursor:end].split()
        cursor=end+1+int(num)
        require(kind==b"blob" and digest(batch[end+1:cursor])==v["source"] and batch[cursor:cursor+1]==b"\n",n)
        cursor+=1
    require(cursor==len(batch),"Trailing source data")
    require(historical["toolchain"]==provenance["toolchain"] and
            historical["pinned_packages"]==provenance["pinned_packages"] and
            historical["compiler_executable_sha256"]==provenance["compiler_executable_sha256"],
            "Recorded toolchain differs from the pinned R37 toolchain")
    env=dict(os.environ,GIT_INDEX_FILE=str(build/"r38.index"))
    git(repo,"read-tree",PARENT,env=env)
    update=[]
    for n,data in sorted(entries.items()):
        require((ROOT/n).read_bytes()==data,"Loose/ZIP bytes differ: "+n)
        oid=git(repo,"hash-object","-w","--stdin",data=data).decode().strip()
        update.append(f"100644 {oid}\tR38/{n}\n")
    git(repo,"update-index","--index-info",data="".join(update).encode(),env=env)
    tree=git(repo,"write-tree",env=env).decode().strip()
    git(repo,"diff","--check",PARENT,tree)
    exists=subprocess.run(["git","-C",str(repo),"show-ref","--verify","--quiet",REF]).returncode==0
    if exists:
        commit=git(repo,"rev-parse",REF).decode().strip()
        require(git(repo,"rev-parse",commit+"^{tree}").decode().strip()==tree,"Candidate already exists with different content")
    else:
        commit=git(repo,"-c","user.name=Green28-Research","-c","user.email=codex@localhost","-c","commit.gpgSign=false",
                   "commit-tree",tree,"-p",PARENT,"-m","Exclude both cubic palettes via integral coefficient inner products and a linear-coordinate criterion").decode().strip()
        git(repo,"update-ref",REF,commit,"0"*40)
    require(git(repo,"rev-parse",commit+"^").decode().strip()==PARENT,"Wrong parent")
    paths=git(repo,"diff-tree","--no-commit-id","--name-only","-r",PARENT,commit).decode().splitlines()
    require(paths==sorted("R38/"+n for n in entries),"Unexpected changes outside R38")
    git(repo,"diff","--check",PARENT,commit)
    bundle=ROOT/"Green28-R38.bundle"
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
        (work/".git/info/sparse-checkout").write_bytes(b"/.gitattributes\n/R38/\n")
        git(work,"-c","core.autocrlf=true","-c","advice.detachedHead=false","checkout","--quiet","--detach",commit)
        for n,data in entries.items(): require((work/"R38"/n).read_bytes()==data,"Restored bytes differ: "+n)
        require(not git(work,"-c","core.autocrlf=true","status","--porcelain"),"Dirty restored worktree")
        check=replay(work/"R38/scripts/archive.py","--pack","--full")
        require((work/"R38"/zip_path.name).read_bytes()==zip_path.read_bytes(),"Restored ZIP repacks differently")
        negatives=json.loads(replay(work/"R38/scripts/tamper.py"))
        controls=json.loads(entries["evidence/controls.json"])
        check=check.splitlines()[-1]
    save(ROOT/"ARCHIVE.json",dict(parent=PARENT,candidate=commit,tree=tree,ref=REF,entries=len(entries),
         changed_paths=paths,review_zip_sha256=digest(zip_path.read_bytes()),bundle_sha256=sha,
         bundle_bytes=bundle.stat().st_size,review_zip_bytes=zip_path.stat().st_size,restore_check=check,
         restored_identical_files=len(entries),restored_archive_mutations=len(negatives),restored_repack_byte_equal=True,restored_generated_audit_source=True,
         restored_patch_tests=json.loads(entries["evidence/inner_product.json"])["patch_identities"],restored_prefix_checks=[z["p"] for z in controls["prefixes"]],restored_row_counts=[controls["rows"][j]["count"] for j in ("4","5")],replay_site_packages=False,publication="local review candidate"))
    print(commit,sha,digest(zip_path.read_bytes()),sep="\n")

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--parent-repo",type=Path,required=True)
    main(parser.parse_args().parent_repo.resolve())
