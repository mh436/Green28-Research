"""Transcribe the supplied sparse LRAT and ordered CNF; all resulting claims are Lean proofs."""
import argparse
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import sys
from zipfile import ZipFile

ROOT=Path(__file__).resolve().parents[1]
ZIP_SHA="30e7fe83b79bbb1571c6922578836e07e95d3088c0a038d288a61d301766d6b3"
SCRIPT_SHA="056fd78abca79f44c2a135fa66719d2a38fefc0bd1a4e58c3b56e40c8c14738b"
WIDTH=24
R06_SCRIPTS={"resolution_proofs.py":"eaf5914fc33cd7ae512cd2d746b388445fef3ac9ec42183077e000f0712d728d",
             "certificate_data.py":"6286058a17f845bc0379033abd0b4a2ad3b422706f725a422aa1923ab504d83c",
             "leaf_proofs.py":"eab28c65c0ffa8637182e8bc79d4acf968a379ae3fc26523f01e9ef93f5e86bb"}

def digest(b):
    return sha256(b).hexdigest()

def require(ok,why):
    if not ok: raise ValueError(why)

def write(path,text):
    path.write_bytes(text.encode("utf8"))

def row_layout(m,n,hs):
    yield 4*m+n+10, f"initialRows {m} {n}"
    for z in range(m+n+1):
        width=min(m,z)-max(0,z-n)+1
        yield width*(width+4), f"rowClauses {m} {n} {z}"
    yield sum(min(m,z)-max(0,z-n)+1 for z in hs), f"forbidden {m} {n} [{','.join(map(str,hs))}]"

def grouped_data(m,n,holes,clauses,seq):
    parts=[]
    addresses={}
    start=0
    group_count=0
    rows=[]
    for ix,(size,semantic) in enumerate(row_layout(m,n,holes)):
        labels=[]
        for pos in range(start,start+size,WIDTH):
            label=f"chunk{group_count}"
            labels.append(label)
            chunk=clauses[pos:min(start+size,pos+WIDTH)]
            parts.append(f"private def {label} : List (List Int) :=\n  ["+
                         ",\n   ".join(seq(c) for c in chunk)+"]")
            for j in range(len(chunk)): addresses[pos+j+1]=(group_count,j)
            group_count+=1
        rows.append(semantic)
        parts.append(f"private def segment{ix} : Chunked := "+seq(labels))
        start+=size
    require(start==len(clauses),"Segment accounting mismatch")
    groups=seq(f"segment{i}" for i in range(len(rows)))
    parts.extend([f"private def groups : List Chunked := {groups}","def data : Chunked := groups.join"])
    decoded=f"(decode {m} {n})"
    todo=[]
    lhs=[]
    rhs=[]
    for i,semantic in enumerate(rows):
        lhs.append(f"(numeric segment{i}).relabel {decoded}")
        rhs.append(semantic)
        todo.append(f"private theorem row{i}_eq : {lhs[-1]} = {semantic} := rfl")
    cons_eq="".join(f"congrArg₂ List.cons row{i}_eq (" for i in range(len(rows)))+"rfl"+")"*len(rows)
    todo.append(f"private theorem parts_ok : (groups.map fun s => (numeric s).relabel {decoded}) = "
                f"semanticParts {m} {n} {seq(holes)} := by\n  change {seq(lhs)} = {seq(rhs)}\n  exact "+cons_eq)
    todo.append(f"theorem decoded : (numeric data).relabel {decoded} = gapFormula {m} {n} {seq(holes)} :=\n"
                f"  (decode_groups groups {decoded}).trans ((congrArg List.join parts_ok).trans "
                f"(join_semantic_parts {m} {n} {seq(holes)}))")
    return parts,addresses,todo

def render(base,out,only=None):
    for filename,expected in R06_SCRIPTS.items():
        require(digest((base/"R06/scripts"/filename).read_bytes())==expected,"Unexpected R06 source: "+filename)
    sys.path.insert(0,str(base/"R06/scripts"))
    from resolution_proofs import steps
    from certificate_data import seq
    supplied=ROOT/"review/Green28-R15-gap-check.py"
    archive=ROOT/"review/Green28-R15-gap-certificates.zip"
    require(digest(archive.read_bytes())==ZIP_SHA and digest(supplied.read_bytes())==SCRIPT_SHA,"Unexpected inputs")
    mod=importlib.util.spec_from_file_location("supplied_gap_check",supplied)
    check=importlib.util.module_from_spec(mod)
    mod.loader.exec_module(check)
    out.mkdir(parents=True,exist_ok=True)
    records=[]
    with ZipFile(archive) as z:
        rows=json.loads(z.read("index.json"))["pairs"]
        expected=[(m,N-m,hs) for N,cap,hs in ((25,11,[12]),(30,13,[14,15]),(35,15,[16,17])) for m in range(5,cap+1)]
        require([(r["m"],r["n"],r["holes"]) for r in rows]==expected,"Incorrect coverage")
        for r in rows:
            m,n,holes=r["m"],r["n"],r["holes"]
            if only and only!=(m,n): continue
            variables,core,extra=check.formula(m,n,holes)
            clauses=core+extra
            trace=z.read(r["trace"])
            require((variables,len(core),len(extra),len(trace))==
                    (r["variables"],r["core_clauses"],r["gap_clauses"],r["clause_bytes"])
                    and all(1<=abs(lit)<=variables for cl in clauses for lit in cl),"Formula or trace inventory mismatch")
            require(digest(check.dimacs(variables,clauses))==r["dimacs_sha256"] and
                    digest(trace)==r["trace_sha256"],"CNF or trace mismatch")
            proof,roots,last=steps(clauses,trace.decode("ascii").splitlines())
            require(len(proof)==r["retained_steps"],"RUP count mismatch")
            name=f"FifthGap{m:02}x{n:02}"
            namespace="Green28R15."+name
            parts=["import Resolution\nimport GapSemantics","open Std.Sat Green28R06 Green28",
                   "set_option maxRecDepth 100000\nset_option maxHeartbeats 0",
                   "namespace "+namespace]
            hs=seq(holes)
            if (m,n)==(6,19):
                labels=[]
                for start in range(0,len(clauses),WIDTH):
                    label=f"chunk{start//WIDTH}"
                    labels.append(label)
                    parts.append(f"private def {label} : List (List Int) :=\n  ["+
                                 ",\n   ".join(seq(c) for c in clauses[start:start+WIDTH])+"]")
                parts.append("def data : Chunked := "+seq(labels))
                addresses={i:divmod(i-1,WIDTH) for i in roots}
                equality=[f"theorem decoded : (numeric data).relabel (decode {m} {n}) = gapFormula {m} {n} {hs} := rfl"]
            else:
                parts[0]="import GapRows"
                data,addresses,equality=grouped_data(m,n,holes,clauses,seq)
                parts+=data
            for cid in roots:
                g,k=addresses[cid]
                parts.append(f"private theorem h{cid} {{p : Nat → Prop}} (hm : BaseModel data p) : "
                             f"Deny p {seq(clauses[cid-1])} := hm {g} {k} _ rfl")
            parts.extend(proof)
            parts.extend([f"theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h{last} hm)",
                *equality,
                f"theorem covered : (gapFormula {m} {n} {hs}).Unsat :=\n  decoded ▸ CNF.unsat_relabel (decode {m} {n}) unsat",
                f"theorem solves {{A B : Poly}} (c : Normalized A B) (da : A.natDegree={m}) (db : B.natDegree={n})\n"
                f"    (zero : ∀ z ∈ ({hs} : List Nat), (A*B).coeff z=0) : Binary A ∧ Binary B :=\n"
                "  factors_of_certificate c da db zero covered",
                "end "+namespace,""])
            path=out/(name+".lean")
            write(path,"\n\n".join(parts))
            records.append(dict(module=name,m=m,n=n,holes=holes,steps=len(proof),clauses=len(clauses),
                                cited_input_clauses=len(roots),trace_sha256=r["trace_sha256"],dimacs_sha256=r["dimacs_sha256"],
                                generated_sha256=digest(path.read_bytes())))
    require(bool(records),"Unknown pair")
    return records

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--baseline",type=Path,required=True)
    cli.add_argument("--out",type=Path,default=ROOT/"generated")
    cli.add_argument("--pair",nargs=2,type=int)
    cli.add_argument("--records",type=Path)
    args=cli.parse_args()
    rows=render(args.baseline.resolve(),args.out,tuple(args.pair) if args.pair else None)
    if args.records: write(args.records,json.dumps(rows,indent=2)+"\n")
    print(len(rows),"pairs,",sum(r["steps"] for r in rows),"RUP additions.")
