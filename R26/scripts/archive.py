"""Replay the finite controls, regenerate sources, and verify or pack the compact R26 review ZIP."""
import argparse
from collections import Counter
from decimal import Decimal
import json
from pathlib import Path
import re
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from audit import content as audit_source, names, HISTORY
from check import ALLOWED,DENIED,GUARD,PARENT,ROOT,digest,imports,require
from controls import measure

DOCUMENTS=(".gitattributes",".gitignore","LICENSE.md","LICENSE-MIT","R26_REPORT.md","REPRODUCE.md",
           "LEAN_VERIFICATION.md","NOVELTY_REVIEW.md","API_USAGE.json")
ZIP=ROOT/"Green28-R26-review.zip"

def payload():
    files=list(DOCUMENTS)
    for folder in ("evidence","lean","logs","proofs","review","scripts"):
        files.extend(p.relative_to(ROOT).as_posix() for p in (ROOT/folder).rglob("*")
                     if p.is_file() and "__pycache__" not in p.parts)
    return {k:(ROOT/k).read_bytes() for k in sorted(files)}

def verify(data,regen):
    require(digest(data["scripts/lean_guard.py"])==GUARD,"Guard digest")
    l=json.loads(data["logs/verification.json"])
    require((l["parent"],l["guard_sha256"],l["work_threads"],l["historical_modules_recompiled"])==
            (PARENT,GUARD,1,0),"Incorrect recorded baseline or job")
    require(l["historical_queries"]==len(HISTORY),"Historical query count")
    require(json.loads(data["review/Green28-R25-independent-review.json"])["candidate"]==PARENT,"Official R25 parent")
    handoff=json.loads(data["logs/handoff.json"])
    require(handoff["public_parent"]==PARENT and all(digest(data["review/"+k])==h
            for k,h in handoff["review_inputs_sha256"].items()),"Review handoff bindings")
    src={Path(k).stem:digest(b) for k,b in data.items() if k.endswith(".lean")}
    rec={r["module"]:r for r in l["new_modules"]}
    require(len(src)==l["number_of_project_modules"]==len(rec)==len(l["new_modules"]) and set(src)==set(rec),"Source inventory")
    require(not (set(src)&set(l["historical_project_objects"])),"A new module shadows a parent input")
    require(all(rec[n]["source"]==h and rec[n]["compiler_exit"]==0 for n,h in src.items()),"Source/compile binding")
    mathlib=json.loads(data["evidence/mathlib-imports.json"])
    direct={m for n in src for m in imports(data["lean/"+n+".lean"]) if m.startswith("Mathlib.")}
    require(mathlib["mathlib_revision"]==l["pinned_packages"]["mathlib"] and set(mathlib["modules"])==direct,
            "Mathlib import inventory")
    receipt=json.loads(data["review/Green28-R26-API-receipt.json"])
    cost=json.loads(data["API_USAGE.json"])
    require(cost["review_side_returned_usage_estimate_usd"]==receipt["new_received_estimated_usd"] and
            cost["review_side_returned_answers"]==len(receipt["items"]) and
            cost["review_side_complete_answers"]==receipt["complete_answers"] and
            cost["review_side_partial_answers"]==sum(r["response_status"]!="completed" for r in receipt["items"]) and cost["research_side_new_paid_calls"]==0,
            "Separate research and review API accounting")
    for item in receipt["items"]:
        for role in ("prompt", "answer"):
            if role not in item:
                require(role == "answer" and item["response_status"] != "completed", "Missing completed response")
                continue
            source = item[role]
            body = data["review/" + source["name"]]
            require(len(body)==source["bytes"] and digest(body)==source["sha256"], "Cloud source " + role)
    require(sum(Decimal(item["estimated_usd"]) for item in receipt["items"]) ==
            Decimal(receipt["new_received_estimated_usd"]), "Review cost sum")
    balance = Decimal(receipt["reported_balance_usd"])
    pending = Decimal(receipt["historical_pending_at_checkpoint_usd"])
    allowed = Decimal(receipt["new_call_limit_usd"])
    received = Decimal(receipt["new_received_estimated_usd"])
    previous = Decimal(cost["r25_estimate_since_balance_checkpoint_usd"])
    require(previous == Decimal("4.628792") and balance-pending == allowed and
            allowed-previous == Decimal(cost["allowance_at_r26_start_usd"]) and
            allowed-previous-received == Decimal(receipt["available_for_further_calls_usd"]),
            "Review-side checkpoint including the previous round")
    require(cost["review_side_prior_pending_usd"]==receipt["historical_pending_at_checkpoint_usd"] and
            cost["remaining_estimate_at_checkpoint_usd"]==receipt["available_for_further_calls_usd"],
            "Separate historical reservation and checkpoint")
    history=l["historical_project_objects"]
    keys={}
    def dependency_key(name):
        if name in history:
            return history[name]["object"]
        if name not in keys:
            edges={}
            for dep in imports(data["lean/"+name+".lean"]):
                if dep in rec or dep in history:
                    edges[dep]=dependency_key(dep)
                else:
                    require(dep.startswith(("Mathlib","Lean","Std","Init")),"Unbound import "+dep)
            key=digest(json.dumps([PARENT,GUARD,l["pinned_packages"],src[name],edges],sort_keys=True).encode())
            require(key==rec[name]["key"],"Dependency key differs for "+name)
            keys[name]=key
        return keys[name]
    dependency_key("AuditR26")
    require(keys.keys()==src.keys(),"Some R26 sources are absent from the compiled audit import closure")
    require(all(not re.search(DENIED,b.decode()) for k,b in data.items() if k.endswith(".lean")),"Unexpected trust primitive")
    require(data["lean/AuditR26.lean"]==audit_source(),"Audit module")
    raw=data["logs/audit.txt"]
    parsed=re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]+)\])$",raw.decode(),re.M)
    require([n for n,_ in parsed]==names() and len(parsed)==l["public_queries"] and
            all(not a or set(a.split(", "))<=ALLOWED for _,a in parsed) and
            dict(Counter(a for _,a in parsed))==l["axiom_lists"],"Declaration or axiom inventory")
    headers=[line.split()[0].split(".{")[0] for line in raw.decode().split("\n'",1)[0].splitlines()
             if line and not line[0].isspace()]
    require(headers==names(),"Declaration type inventory")
    require(all(r["output"]==digest(raw if n=="AuditR26" else b"") for n,r in rec.items()),"Compiler transcripts")
    diag=json.loads(data["logs/diagnostics-index.json"])
    require(len(diag)==l["failed_inputs"],"Failure inventory")
    runs=list(rec.values())
    for key,d in diag.items():
        r=json.loads(data["logs/failures/"+key+".json"])
        require(r["output"]==d["raw_sha256"] and digest(data["logs/failures/"+key+".txt"])==d["portable_sha256"],"Diagnostic binding")
        runs.append(r)
    require(all(0<r["slot_peak_commit_bytes"]<=r["limit_bytes"] and (
        0<r["limit_bytes"]<=8*2**30 and r["reserve_bytes"]>=8*2**30 or
        r["limit_bytes"]==12*2**30 and r["reserve_bytes"]==16*2**30) for r in runs),"Guard limits")
    require(max(r["slot_peak_commit_bytes"] for r in runs)==l["all_attempt_peak_bytes"],"Aggregate job peak")
    controls=measure()
    require(controls==json.loads(data["evidence/controls.json"]),"Arithmetic and geometric controls")
    baseline=json.loads(data["review/Green28-R25-independent-review.json"])
    require(handoff["public_r25_bundle_sha256"]==baseline["archive_sha256"]["Green28-R25.bundle"],"Public R25 bundle")
    if regen:
        require(data["lean/AuditR26.lean"]==audit_source(),"Reconstructed audit source differs")
    return f"{len(src)} new modules, {len(parsed)} type/axiom pairs, source bindings, ten-value bound, quartic geometry and exact controls matched"

def run(pack,regenerate):
    require(__debug__,"Run Python with assertions enabled")
    data=payload()
    result=verify(data,regenerate)
    manifest="".join(f"{digest(b)}  {k}\n" for k,b in data.items()).encode()
    if pack:(ROOT/"SHA256SUMS").write_bytes(manifest)
    require((ROOT/"SHA256SUMS").read_bytes()==manifest,"Manifest differs")
    data["SHA256SUMS"]=manifest
    if pack:
        with ZipFile(ZIP,"w") as z:
            for k,b in sorted(data.items()):
                entry=ZipInfo("Green28-R26/"+k,(1980,1,1,0,0,0))
                entry.create_system=3
                entry.external_attr=0o100644<<16
                z.writestr(entry,b,compress_type=ZIP_DEFLATED,compresslevel=9)
        ZIP.with_suffix(".zip.sha256").write_bytes(f"{digest(ZIP.read_bytes())}  {ZIP.name}\n".encode())
    if ZIP.exists():
        with ZipFile(ZIP) as z:
            require(sorted(z.namelist())==sorted("Green28-R26/"+k for k in data),"ZIP inventory")
            require(all(z.read("Green28-R26/"+k)==b for k,b in data.items()),"ZIP contents")
        require(ZIP.with_suffix(".zip.sha256").read_text().split()==[digest(ZIP.read_bytes()),ZIP.name],"ZIP digest")
    print(f"{len(data)} entries; {result}; zero Lean processes started.")

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--pack",action="store_true")
    p.add_argument("--regenerate",action="store_true")
    a=p.parse_args()
    run(a.pack,a.regenerate)
