"""Rebuild R01--R06 from an empty project object directory and audit the public results."""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from graphlib import TopologicalSorter
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
from zipfile import ZipFile

sys.dont_write_bytecode = True
from certificate_data import DIGEST, raw_data
from coverage import pairs, source as coverage_source
from leaf_proofs import generate as generate_leaves
from resolution_proofs import emit

ROOT = Path(__file__).resolve().parents[1]
REPO = ROOT.parent/"Green28-Research"
COMMIT = "de51ed1e6f27ccba2ecca66b8fd4416e82176f73"
R05_SUMS = "e282dd87a8db62204029e6bab8db70d45670527017bc4f428b585c8584ab7e27"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
QUERY = re.compile(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$", re.M)
FORBIDDEN = re.compile(r"\b(?:sorry|admit|sorryAx|axiom|unsafe|native_decide|ofReduceBool|run_cmd|implemented_by|extern|opaque)\b")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def git(root, *args):
    return subprocess.check_output(["git","--no-optional-locks","-C",str(root),*args],encoding="utf8").strip()


def check_queries(report, names, only=True):
    results = QUERY.findall(report)
    if Counter(name for name,_ in results) != Counter(names):
        raise ValueError("Wrong query inventory\n"+report)
    if only and len(report.splitlines())!=len(results):
        raise ValueError("Unexpected non-audit output\n"+report)
    for name, used in results:
        if used and not set(used.split(", "))<=ALLOWED:
            raise ValueError((name,used))
    return len(results)


def write(path, text):
    path.write_text(text, encoding="utf8", newline="\n")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--baseline",type=Path,default=REPO/".tools/r04-anonymous")
    ap.add_argument("--r05",type=Path,default=ROOT.parent/"Green28-R05")
    ap.add_argument("--packages",type=Path,default=REPO/"lean/.lake/packages")
    ap.add_argument("--lean",type=Path,default=REPO/".tools/lean-4.12.0-windows/bin/lean.exe")
    ap.add_argument("--jobs",type=int,default=3,choices=range(1,9))
    args=ap.parse_args()
    base,r05,packages,lean = [p.resolve() for p in (args.baseline,args.r05,args.packages,args.lean)]
    gen,logs = ROOT/"generated",ROOT/"logs"
    gen.mkdir(exist_ok=True)
    logs.mkdir(exist_ok=True)
    cache=ROOT/".build"
    cache.mkdir(exist_ok=True)
    run=Path(tempfile.mkdtemp(dir=cache,prefix="clean-"))
    obj=run/"objects"
    obj.mkdir()
    if git(base,"rev-parse","HEAD")!=COMMIT or git(base,"status","--porcelain","--untracked-files=no"):
        raise ValueError("Expected clean fixed R04 checkout")
    r05manifest=r05/"logs/SHA256SUMS.txt"
    if digest(r05manifest)!=R05_SUMS:
        raise ValueError("Expected the R05 delivery manifest")
    for line in r05manifest.read_text(encoding="utf8").splitlines():
        expected,name=line.split("  ",1)
        if digest(r05/name)!=expected:
            raise ValueError("R05 input mismatch: "+name)
    bundle=base/"R02/evidence/finite32-certificates.zip"
    if digest(bundle)!=DIGEST:
        raise ValueError("R02 certificate archive digest mismatch")
    manifest=json.loads((base/"lean/lake-manifest.json").read_text(encoding="utf8"))
    libraries=[]
    for pkg in manifest["packages"]:
        package=packages/pkg["name"]
        if git(package,"rev-parse","HEAD")!=pkg["rev"]:
            raise ValueError("Dependency revision mismatch: "+pkg["name"])
        lib=package/".lake/build/lib"
        if lib.is_dir():
            libraries.append(lib)
    env=os.environ.copy()
    env.pop("LEAN_SRC_PATH",None)
    env.pop("LEAN_SYSROOT",None)
    env["LEAN_PATH"]=os.pathsep.join(map(str,[obj,*libraries]))
    env["LLVM_PROFILE_FILE"]=str(run/"profile-%p.profraw")

    def invoke(*cmd, stdin=None):
        r=subprocess.run([str(lean),*map(str,cmd)],cwd=run,env=env,input=stdin,encoding="utf8",
                         stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=1200)
        if r.returncode:
            raise RuntimeError(str(cmd[-1])+"\n"+r.stdout)
        return r.stdout.strip()

    version=invoke("--version")
    if "version 4.12.0," not in version or "dc2533473114" not in version:
        raise ValueError(version)
    progress=(logs/"build.txt").open("w",encoding="utf8",newline="\n")
    def note(line):
        print(line,flush=True)
        print(line,file=progress,flush=True)
    note(version)
    note("Empty project object directory; R04 commit "+COMMIT)
    rows=[]
    with ZipFile(bundle) as archive:
        for m,n in pairs():
            row=emit(base,archive,m,n,gen)
            stem=f"{m:02}-{n:02}"
            row["lrat_sha256"]=sha256(archive.read(stem+".lrat")).hexdigest()
            row["lean_source_sha256"]=digest(gen/(row["module"]+".lean"))
            rows.append(row)
    if len(rows)!=110 or sum(r["rup_additions"] for r in rows)!=17336 or sum(r["profiles"] for r in rows)!=8:
        raise ValueError("Unexpected coverage totals")
    for m,n in [(1,1),(2,3)]:
        raw_data(base,m,n,gen)
    generate_leaves(bundle,run/"LeafCases.lean")
    if (run/"LeafCases.lean").read_bytes()!=(ROOT/"lean/LeafCases.lean").read_bytes():
        raise ValueError("Leaf proofs differ from regenerated source")
    if (ROOT/"lean/Coverage.lean").read_text(encoding="utf8")!=coverage_source():
        raise ValueError("Coverage table differs from regenerated source")
    archived=(base/"R04/evidence/all-axioms.txt").read_bytes()
    historic=re.findall(r"^## (.+)$",archived.decode(),re.M)
    mods={}
    for folder in ["lean","R02/lean","R03/lean","R04/lean"]:
        for filename in git(base,"ls-files",folder).splitlines():
            path=base/filename
            if not filename.endswith(".lean") or filename in historic or path.stem=="lakefile":
                continue
            name=".".join(path.relative_to(base/folder).with_suffix("").parts)
            mods[name]=(base/folder,path)
    mods["ThirdLayerCheck"]=(r05/"review",r05/"review/ThirdLayerCheck.lean")
    for path in sorted((r05/"lean").glob("*.lean")):
        if path.stem!="ThirdAudit":
            mods[path.stem]=(path.parent,path)
    for folder in [ROOT/"lean",gen]:
        for path in sorted(folder.glob("*.lean")):
            mods[path.stem]=(folder,path)
    code={n:f.read_text(encoding="utf8") for n,(_,f) in mods.items()}
    for name,content in {**code,**{p:(base/p).read_text(encoding="utf8") for p in historic}}.items():
        if FORBIDDEN.search(content):
            raise ValueError("Disallowed proof shortcut in "+name)
    graph=TopologicalSorter({n:set(re.findall(r"^import\s+(\S+)",s,re.M))&mods.keys() for n,s in code.items()})
    graph.prepare()

    def compile_mod(name):
        root,filename=mods[name]
        output=obj.joinpath(*name.split(".")).with_suffix(".olean")
        output.parent.mkdir(parents=True,exist_ok=True)
        result=invoke("--root="+str(root),"-o",output,filename)
        if result and not all(QUERY.fullmatch(line) for line in result.splitlines()):
            raise ValueError(f"{name}\n{result}")
        for label,values in QUERY.findall(result):
            if values and not set(values.split(", "))<=ALLOWED:
                raise ValueError((label,values))
        return name

    def priority(name):
        # Build the real-coefficient pilot at the first opportunity.
        return (1 if name.startswith("Pair") and name!="Pair07x13" else 0,name)

    ready,active=[],set()
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while graph.is_active():
            ready.extend(graph.get_ready())
            ready.sort(key=priority)
            while ready and len(active)<args.jobs:
                active.add(pool.submit(compile_mod,ready.pop(0)))
            done,active=wait(active,return_when=FIRST_COMPLETED)
            for job in done:
                name=job.result()
                graph.done(name)
                note("Compiled "+name)

    chunks=[]
    baseline_count=0
    for file in historic:
        src=(base/file).read_text(encoding="utf8")
        out=invoke("--stdin",stdin=src)
        baseline_count+=check_queries(out,re.findall(r"^#print axioms (\S+)$",src,re.M),False)
        chunks.append("## "+file+"\n"+out+"\n")
    history=(version+"\n\n"+"\n".join(chunks)).encode()
    if archived!=history:
        raise ValueError("Changed historical audit")
    note(f"R01-R04 {baseline_count} queries, byte match "+sha256(history).hexdigest())
    src=(r05/"lean/ThirdAudit.lean").read_text(encoding="utf8")
    historical5=invoke("--stdin",stdin=src)
    check_queries(historical5,re.findall(r"^#print axioms (\S+)$",src,re.M))
    if (historical5+"\n").encode()!=(r05/"logs/r05-axioms.txt").read_bytes():
        raise ValueError("Changed R05 audit")
    review=["Green28Review."+x for x in ("cubic_factor","narrow_ends","large_deficit")]
    report=invoke("--stdin",stdin="import ThirdLayerCheck\n"+"\n".join("#print axioms "+n for n in review))
    check_queries(report,review)
    if (report+"\n").encode()!=(r05/"logs/review-axioms.txt").read_bytes():
        raise ValueError("Changed review audit")
    note("Review 3 and R05 21 queries, both logs match byte for byte")

    # Audit every public R06 theorem, including every unlabelled and decoded refutation.
    names=[]
    for name,(folder,path) in mods.items():
        if folder==gen:
            suffixes=["unsat","decoded","covered"] if name.startswith("Pair") else ["unsat"]
            names.extend("Green28R06."+name+"."+s for s in suffixes)
        elif folder==ROOT/"lean":
            names.extend("Green28R06."+n for n in re.findall(r"^(?:@\[[^\]]*\]\s+)?theorem ([\w.]+)",code[name],re.M))
    def request(lines):
        return invoke("--stdin",stdin="import Final\nimport Raw01x01\nimport Raw02x03\n"+"\n".join(lines)+"\n")
    # Small batches keep individual proof-audit environments bounded.
    reports=[]
    for start in range(0,len(names),48):
        labels=names[start:start+48]
        out=request(["#print axioms "+name for name in labels])
        check_queries(out,labels)
        reports.append(out)
    write(logs/"r06-axioms.txt","\n".join(reports)+"\n")
    final=["Green28R06.fair_through_twenty_one","Green28R06.third_two_blocks_k"]
    statement=invoke("--stdin",stdin=(ROOT/"audit/FinalAudit.lean").read_text(encoding="utf8"))
    check_queries(statement,final,False)
    write(logs/"final-theorems.txt",statement+"\n")
    pilot_src=(ROOT/"audit/PilotAudit.lean").read_text(encoding="utf8")
    pilot_report=invoke("--stdin",stdin=pilot_src)
    check_queries(pilot_report,re.findall(r"^#print axioms (\S+)$",pilot_src,re.M),False)
    write(logs/"pilot.txt",pilot_report+"\n")
    for row in rows:
        row["kernel_checked"]=True
        row["route"]="RUP proof terms; decoded formula equality; real coefficient model"
    result={"r04_commit":COMMIT,"r05_manifest_sha256":R05_SUMS,"r02_bundle_sha256":DIGEST,
            "lean":version,"mathlib":next(p["rev"] for p in manifest["packages"] if p["name"]=="mathlib"),
            "degree_pairs":len(rows),"rup_additions":sum(r["rup_additions"] for r in rows),
            "residual_profiles":sum(r["profiles"] for r in rows),"public_r06_queries":len(names),"pairs":rows}
    write(logs/"coverage.json",json.dumps(result,indent=2)+"\n")
    note(f"R06 {len(names)} public axiom queries; 110 pairs; 17336 RUP additions; 8 excluded words")
    note("Both final theorem types and transitive axiom lists recorded")
    progress.close()


if __name__=="__main__":
    main()
