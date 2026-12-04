"""Verify the packaged finite result using only Python's standard library."""
import argparse
from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
from zipfile import ZipFile

from finite_encoding import SupportCNF, canonical, forms, sys_id


def require(condition, message):
    if not condition:
        raise ValueError(message)


def lrat(clauses, raw, variables):
    """Accept only additions deducible by hinted reverse unit propagation."""
    db = {i:set(c) for i,c in enumerate(clauses,1)}
    last = len(clauses)
    steps = 0
    for line in raw.splitlines():
        words = line.split()
        if not words:
            continue
        if words[1]==b"d":
            # Keeping previously proved clauses is sound in this RUP-only checker.
            continue
        values = list(map(int,words))
        idx = values[0]
        require(idx>last and values[-1]==0,"bad LRAT clause id or terminator")
        last = idx
        end = values.index(0,1)
        clause = set(values[1:end])
        require(all(0<abs(l)<=variables for l in clause),"literal outside variable range")
        assigned = {-l for l in clause}
        require(all(-l not in assigned for l in assigned),"tautological LRAT addition")
        conflict = False
        for hint in values[end+1:-1]:
            require(hint>0 and hint in db,"non-RUP or missing hint")
            antecedent = db[hint]
            require(antecedent.isdisjoint(assigned),"a satisfied clause cannot propagate")
            unassigned = [lit for lit in antecedent if -lit not in assigned]
            if not unassigned:
                conflict = True
                break
            require(len(unassigned)==1,"hint is not unit")
            assigned.add(unassigned[0])
        require(conflict,"no conflict under negation of the new clause")
        db[idx] = clause
        steps += 1
        if not clause:
            return steps
    raise ValueError("no empty clause in coverage proof")


def algebra(data, cert):
    require(cert["level"] in range(5),"unknown algebraic certificate level")
    eq,pos = forms(data,cert["level"])
    vectors = eq+pos
    sums = Counter()
    pos_weight = Fraction()
    for i, rep in cert["weights"]:
        w = Fraction(rep)
        require(0<=i<len(vectors),"bad algebraic row index")
        if i>=len(eq):
            require(w>=0,"negative weight on a positive polynomial")
            pos_weight += w
        for mon,c in vectors[i]:
            sums[mon] += w*c
    require(pos_weight>0 and all(c==0 for c in sums.values()),"incorrect polynomial identity")


def verify(path, cap=None):
    cache=set()
    detail, subproofs, nsteps, nprofiles = [],0,0,0
    with ZipFile(path) as z:
        declared=json.loads(z.read("range.json"))["max_degree"]
        K=declared if cap is None else cap
        require(0<=K<=declared,"uncovered degree requested")
        templates=json.loads(z.read("algebra.json"))
        for total in range(2,K+1):
            count,steps=0,0
            for m in range(1,total//2+1):
                n=total-m
                stem=f"{m:02}-{n:02}"
                patterns=json.loads(z.read(stem+".json"))
                space=SupportCNF(m,n)
                clauses=list(space.clauses)
                for pair in patterns:
                    require(len(pair)==2,"expected two factors")
                    block=space.exclude(pair)
                    data=canonical(pair)
                    key=sys_id(data)
                    if data not in cache:
                        algebra(data,templates[key])
                        cache.add(data)
                    clauses.append(block)
                steps+=lrat(clauses,z.read(stem+".lrat"),space.variables)
                count+=len(patterns)
                subproofs+=1
            detail.append({"degree":total,"patterns":count,"rup_additions":steps})
            nsteps+=steps
            nprofiles+=count
    return {"max_degree":K,"degree_pairs":subproofs,"patterns":nprofiles,"algebraic_templates":len(cache),
            "rup_additions":nsteps,"bundle_sha256":sha256(path.read_bytes()).hexdigest(),"by_degree":detail}


if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("certificate",type=Path)
    ap.add_argument("--max-degree",type=int)
    ap.add_argument("--out",type=Path)
    a=ap.parse_args()
    result=verify(a.certificate,a.max_degree)
    if a.out:
        a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8",newline="\n")
    print({key:v for key,v in result.items() if key!="by_degree"})
