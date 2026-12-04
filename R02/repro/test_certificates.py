"""Adversarial tests for the R02 proof checker and a direct truth-table cross-check."""
from itertools import product
import argparse
import json
from pathlib import Path
from zipfile import ZipFile

from check_finite import algebra, lrat
from finite_encoding import SupportCNF, canonical, sys_id


def satisfies_by_propagation(clauses, values):
    assigned = set(values)
    while True:
        before=len(assigned)
        for clause in clauses:
            if any(l in assigned for l in clause):
                continue
            rest=[l for l in clause if -l not in assigned]
            if not rest:
                return False
            if len(rest)==1:
                assigned.add(rest[0])
        if before==len(assigned):
            # All auxiliary variables are functions of the fixed input labels.
            if any(not any(l in assigned for l in c) for c in clauses):
                raise ValueError("Boolean check left an auxiliary variable undecided")
            return True


def direct_rule(a,b):
    if "f" not in a:
        return False
    for h in range(len(a)+len(b)-1):
        edges=[(u,v) for i,u in enumerate(a) for j,v in enumerate(b)
               if i+j==h and u!="0" and v!="0"]
        units=edges.count(("1","1"))
        if (len(edges)==1 and not units) or (len(edges)>1 and units):
            return False
    return True


def expect_failure(action):
    try:
        action()
    except ValueError as e:
        return str(e)
    raise ValueError("a corrupted proof was accepted")


def main(bundle,out):
    tested=0
    for m,n in [(1,3),(2,3),(3,4),(4,4)]:
        cnf=SupportCNF(m,n)
        for trits in product("01f",repeat=m+n-2):
            a="1"+"".join(trits[:m-1])+"1"
            b="1"+"".join(trits[m-1:])+"1"
            assignment=[]
            for labels,word in [(cnf.left,a),(cnf.right,b)]:
                for (p,u),v in zip(labels,word,strict=True):
                    assignment.extend([p if v!="0" else -p,u if v=="1" else -u])
            assert direct_rule(a,b)==satisfies_by_propagation(cnf.clauses,assignment)
            tested+=1
    with ZipFile(bundle) as z:
        name=next(n for n in z.namelist() if n.endswith(".json") and n[0].isdigit() and json.loads(z.read(n)))
        profiles=json.loads(z.read(name))
        m,n=map(int,name[:-5].split("-"))
        space=SupportCNF(m,n)
        data=canonical(profiles[0])
        cert=json.loads(z.read("algebra.json"))[sys_id(data)]
        bad={"level":cert["level"],"weights":[]}
        altered=expect_failure(lambda:algebra(data,bad))
        coverage=expect_failure(lambda:lrat(space.clauses+[space.exclude(w) for w in profiles[1:]],
                                            z.read(name[:-5]+".lrat"),space.variables))
        empty=expect_failure(lambda:lrat([[1]],b"2 0 1 0\n",1))
    result={"complete_trit_assignments_checked":tested,"rejected_empty_algebraic_identity":altered,
            "rejected_missing_profile":coverage,"rejected_unsupported_empty_clause":empty}
    out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8",newline="\n")
    print(result)


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("certificate",type=Path)
    p.add_argument("out",type=Path)
    a=p.parse_args()
    main(a.certificate,a.out)
