"""Turn each hinted reverse-unit-propagation step into ordinary Lean proof terms.
All intermediate implications, base-clause indices and the decoded formula are
checked by Lean. The Python program supplies witnesses and is outside the TCB.
"""
from hashlib import sha256
import json
from pathlib import Path
import sys
from zipfile import ZipFile

from certificate_data import DIGEST, seq
from leaf_proofs import profile

WIDTH = 24


def read_pair(archive, m, n, base):
    sys.path.insert(0, str(base/"R02/repro"))
    from finite_encoding import SupportCNF
    name = f"{m:02}-{n:02}"
    space = SupportCNF(m,n)
    words = json.loads(archive.read(name+".json"))
    clauses = list(space.clauses) + [space.exclude(w) for w in words]
    lines = archive.read(name+".lrat").decode("ascii").splitlines()
    return words, clauses, lines


def prop(literal):
    return ("p " if literal>0 else "¬p ") + str(abs(literal)-1)


def steps(initial, trace):
    db = {k: c for k,c in enumerate(initial,1)}
    next_id = len(db)
    additions, used_base = [], set()
    for line in trace:
        words = line.split()
        if words[1]=="d":
            for key in map(int,words[2:-1]):
                db.pop(key, None)
            continue
        ints = list(map(int,words))
        sep = ints.index(0,1)
        idx, c, hints = ints[0], ints[1:sep], ints[sep+1:-1]
        if idx<=next_id or ints[-1]!=0 or len(set(c))!=len(c):
            raise ValueError("Malformed RUP record")
        next_id = idx
        known = {-l: f"v{k}" for k,l in enumerate(c)}
        proof = []
        if c:
            proof.append("  intro "+" ".join(known[-l] for l in c))
        for pos, hint in enumerate(hints):
            antecedent = db[hint]
            if hint<=len(initial):
                used_base.add(hint)
            remaining = {v for v in antecedent if -v not in known}
            if any(v in known for v in antecedent) or len(remaining)>1:
                raise ValueError("RUP hint neither unit nor conflicting")
            missing = next(iter(remaining),None)
            args = ["arg" if v==missing else known[-v] for v in antecedent]
            apply = f"h{hint} hm" + "".join(" "+x for x in args)
            if missing is None:
                if pos+1!=len(hints):
                    raise ValueError("Trailing hints after conflict")
                proof.append("  exact "+apply)
                break
            v = f"_s{pos}"
            known[missing] = v
            rhs = ("Classical.byContradiction (fun arg => "+apply+")"
                   if missing>0 else "fun arg => "+apply)
            proof.append(f"  have {v} : {prop(missing)} := {rhs}")
        else:
            raise ValueError("Missing conflict")
        head = f"private theorem h{idx} {{p : Nat → Prop}} (hm : BaseModel data p) : Deny p {seq(c)} := by"
        additions.append(head+"\n"+"\n".join(proof))
        db[idx] = c
    if not additions or db[next_id]:
        raise ValueError("Final clause is not empty")
    return additions, sorted(used_base), next_id


def emit(base, archive, m, n, out):
    words, clauses, lines = read_pair(archive,m,n,base)
    derivations, roots, last = steps(clauses,lines)
    name = f"Pair{m:02}x{n:02}"
    src = ["import Resolution\nimport Encoding", "open Std.Sat",
           "set_option maxRecDepth 100000\nset_option maxHeartbeats 0",
           f"namespace Green28R06.{name}"]
    labels = []
    for start in range(0,len(clauses),WIDTH):
        label=f"chunk{start//WIDTH}"
        labels.append(label)
        src.append(f"private def {label} : List (List Int) :=\n  ["+
                   ",\n   ".join(seq(c) for c in clauses[start:start+WIDTH])+"]")
    src.append("def data : Chunked := "+seq(labels))
    for cid in roots:
        g, k = divmod(cid-1,WIDTH)
        src.append(f"private theorem h{cid} {{p : Nat → Prop}} (hm : BaseModel data p) : "
                   f"Deny p {seq(clauses[cid-1])} := hm {g} {k} _ rfl")
    src.extend(derivations)
    src.append(f"theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h{last} hm)")
    profs = seq(profile(w) for w in words)
    src.append(f"theorem decoded : (numeric data).relabel (decode {m} {n}) = specification {m} {n} {profs} := by rfl")
    src.append(f"theorem covered : (specification {m} {n} {profs}).Unsat :=\n"
               f"  decoded ▸ CNF.unsat_relabel (decode {m} {n}) unsat")
    src.extend(["#print axioms covered", f"end Green28R06.{name}",""])
    out.mkdir(parents=True,exist_ok=True)
    (out/(name+".lean")).write_text("\n\n".join(src),encoding="utf8",newline="\n")
    return {"module":name,"m":m,"n":n,"clauses":len(clauses),
            "rup_additions":len(derivations),"profiles":len(words)}


if __name__=="__main__":
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("baseline",type=Path)
    parser.add_argument("out",type=Path)
    parser.add_argument("m",type=int)
    parser.add_argument("n",type=int)
    args=parser.parse_args()
    bundle=args.baseline/"R02/evidence/finite32-certificates.zip"
    if sha256(bundle.read_bytes()).hexdigest()!=DIGEST:
        raise ValueError("Unexpected certificate digest")
    with ZipFile(bundle) as archive:
        print(emit(args.baseline,archive,args.m,args.n,args.out))
