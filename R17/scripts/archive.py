"""Offline replay, source regeneration, archive checksums and deterministic review ZIP."""
import argparse
from collections import Counter
import gzip
import json
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from assemble import PAIRS, case, content as assembled
from audit import content as audit_source, names
from check import ALLOWED, DENIED, GUARD, PARENT, ROOT, UPSTREAM, digest, require
from controls import check as boundary_controls
from strict_controls import enumerate_diameters
from contact_controls import controls as contact_controls
from emit import generate
from interior_algebra import generate as scalar_sources
from four_interiors import replay as four_replay
sys.path.insert(0,str(ROOT/"baseline/R16/scripts"))
from rup_check import verify as verify_rup

ZIP=ROOT/"Green28-R17-review.zip"
DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R17_REPORT.md","REPRODUCE.md",
           "LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")


def payload():
    files=list(DOCUMENTS)
    for folder in ("lean","generated","evidence","review","scripts","logs","proofs","baseline"):
        files.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/folder).rglob("*")
                     if p.is_file() and "__pycache__" not in p.parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(files)}


def verify(data,regenerate):
    require(digest(data["scripts/lean_guard.py"])==GUARD,"Shared guard bytes")
    log=json.loads(data["logs/verification.json"])
    records={r["module"]:r for r in log["new_modules"]}
    src={Path(k).stem:digest(b) for k,b in data.items() if k.endswith(".lean")}
    require(len(src)==sum(k.endswith(".lean") for k in data),"Module-name collision")
    require(len(records)==len(log["new_modules"]) and set(records)==set(src)|{UPSTREAM},"Kernel module inventory")
    require({n:r["source"] for n,r in records.items() if n!=UPSTREAM}==src,"Wrong source digest")
    require(records[UPSTREAM]["source"]==log["upstream_source"]["source_sha256"],"Pinned upstream mathlib source")
    require(log["number_of_project_modules"]==len(src) and log["parent"]==PARENT and
            log["work_threads"]==1 and log["guard_sha256"]==GUARD and log["historical_modules_recompiled"]==0,"Run provenance")
    require(json.loads(data["review/Green28-R16-independent-review.json"])["candidate"]==PARENT,"Prior review commit")
    require(all(not re.search(DENIED,b.decode()) for k,b in data.items() if k.endswith(".lean")),"Unexpected declaration in Lean sources")
    require(all(digest(data["baseline/"+k])==v for k,v in log["baseline_helpers"].items()),"Pinned transcription helpers")
    require(all(r["compiler_exit"]==0 and 0<r["slot_peak_commit_bytes"]<=r["limit_bytes"] and
                ((0<r["limit_bytes"]<=8*2**30 and r["reserve_bytes"]>=8*2**30) or
                  (r["limit_bytes"]==12*2**30 and r["reserve_bytes"]==16*2**30)) for r in records.values()),
            "Compiler exit or Windows job constraints")
    require(log["peak_job_commit_bytes"]==max(r["slot_peak_commit_bytes"] for r in records.values()),"Peak aggregate")
    diag=json.loads(data["logs/diagnostics-index.json"])
    require(len(diag)==log["failed_inputs"],"Failure inventory")
    for tag,entry in diag.items():
        record=json.loads(data["logs/failures/"+tag+".json"])
        require(record["output"]==entry["raw_sha256"] and digest(data["logs/failures/"+tag+".txt"])==entry["portable_sha256"],
                "Compiler diagnostic "+tag)
    raw=data["logs/audit.txt"]
    require(all(r["output"]==digest(raw if n=="AuditR17" else b"") for n,r in records.items()),"Output transcript hash")
    reports=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw.decode(),re.M)
    require([n for n,_ in reports]==names() and len(reports)==log["public_queries"],"Public statement inventory")
    require(all(not a or set(a.split(", "))<=ALLOWED for _,a in reports),"Axiom outside allowlist")
    type_names=[l.split()[0].split(".{")[0] for l in raw.decode().split("\n'",1)[0].splitlines()
                if l and not l[0].isspace()]
    require(type_names==names(),"Full types differ from axiom query names")
    require(audit_source()==data["lean/AuditR17.lean"] and assembled()==data["lean/SupportSeventeen.lean"],"Top-level source bindings")
    require(json.loads(json.dumps(boundary_controls()))==json.loads(data["logs/controls.json"]),"Independent exact controls")
    require(enumerate_diameters()==json.loads(data["logs/strict-controls.json"]),"Two-corner bound controls")
    require(json.loads(json.dumps(contact_controls()))==json.loads(data["logs/contact-controls.json"]),"Double-contact controls")
    require(four_replay(json.loads(gzip.decompress(data["evidence/four-interiors.json.gz"])))==
            json.loads(data["logs/four-interiors.json"]),"Four-interior exact coverage")
    require(json.loads(data["logs/frontier-replay.json"])==dict(python="standard library",solver_calls=0,
            factor_sizes=30,terminal_systems=1995,realizable_signed_tables=2,summary_matches=True),"Alternate replay record")
    sizes=json.loads(data["logs/size-pairs.json"])
    require([(v["r"],v["c"]) for v in sizes]==PAIRS,"Size-pair coverage")
    files=set()
    totals=Counter()
    with TemporaryDirectory() as tmp:
        out=Path(tmp)
        for row in sizes:
            r,c=row["r"],row["c"]
            if (r,c)==(3,3):
                require(row["method"]=="R16 direct lemma","3 by 3 sector")
                continue
            path=ROOT/f"evidence/{r:02}-{c:02}-k17.json.gz"
            b=data[path.relative_to(ROOT).as_posix()]
            d=json.loads(gzip.decompress(b))
            require((d["r"],d["c"],d["K"])==(r,c,17) and digest(b)==row["sha256"],"Certificate header or digest")
            require(row["module"]==case(r,c) and row["module"] in row["input_modules"] and
                    all(n.startswith(case(r,c)) for n in row["input_modules"]),"Individual module binding")
            require(Counter(t[0] for _,t,_ in d["base"])==row["rule_counts"] and
                    (len(d["base"]),verify_rup(d))==(row["roots"],row["rup"]),"Retained real or resolution counts")
            if not totals:
                key,cl,_=d["steps"][-1]
                tampered=dict(d,steps=[*d["steps"][:-1],[key,cl,[]]])
                try:verify_rup(tampered)
                except ValueError:pass
                else:raise ValueError("Accepted missing final derivation")
            files.update("generated/"+n+".lean" for n in row["input_modules"])
            totals.update(roots=row["roots"],rup=row["rup"])
            if regenerate:generate(path,out)
        expected={k for k in data if k.startswith("generated/")}
        require(files==expected,"Generated source inventory differs from certificate bindings")
        if regenerate:
            generated={"generated/"+p.name:p.read_bytes() for p in out.glob("*.lean")}
            require(generated=={k:data[k] for k in expected},"Generated Lean source bytes differ")
            scalars=scalar_sources(out/"interior")
            require(all(data["lean/"+n+".lean"]==b for n,b in scalars.items()),"Five-column scalar proof differs")
    require((totals["roots"],totals["rup"])==(log["retained_root_clauses"],log["retained_rup_additions"]),"Root/step totals")
    return f"{len(src)} R17 modules, {len(reports)} type/axiom pairs, {len(PAIRS)} sizes, {totals['rup']} RUP steps"


def run(pack,regenerate):
    data=payload()
    result=verify(data,regenerate)
    manifest="".join(f"{digest(b)}  {k}\n" for k,b in data.items()).encode()
    if pack:(ROOT/"SHA256SUMS").write_bytes(manifest)
    require((ROOT/"SHA256SUMS").read_bytes()==manifest,"Manifest differs")
    data["SHA256SUMS"]=manifest
    if pack:
        with ZipFile(ZIP,"w") as z:
            for k,b in sorted(data.items()):
                entry=ZipInfo("Green28-R17/"+k,(1980,1,1,0,0,0))
                entry.create_system=3
                entry.external_attr=0o100644<<16
                z.writestr(entry,b,compress_type=ZIP_DEFLATED,compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.exists():
        with ZipFile(ZIP) as z:
            require(sorted(z.namelist())==sorted("Green28-R17/"+k for k in data),"ZIP inventory")
            require(all(z.read("Green28-R17/"+k)==b for k,b in data.items()),"ZIP contents")
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP digest")
    print(f"{len(data)} entries; {result}; zero Lean processes started.")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--pack",action="store_true")
    p.add_argument("--regenerate",action="store_true")
    a=p.parse_args()
    run(a.pack,a.regenerate)
