"""Generate small exhaustive support proof trees. Lean checks every instruction."""
from collections import Counter, defaultdict
from itertools import product
from pathlib import Path
import argparse
import json
import re

ROOT = Path(__file__).resolve().parents[1]


def shapes():
    return [(p,q,r,u) for p,q,r,u in product(range(6), repeat=4)
            if q<=u and p+u+r<=5 and p+q>0 and p+r>0]


def cells(ranges):
    return {11*m+e for m,(lo,hi) in enumerate(ranges) for e in range(lo,hi+1)}


def setup(shape):
    p,q,r,u = shape
    a = cells([(0,p),(p+r,5-u),(5-u,5-q),(5,5+p)])
    b = cells([(0,q),(q,5-p-r),(5-p-r,5-p)])
    x = {0,11+p+r,22+5-q,33+5+p}
    y = {0,11+u,22+5-p}
    return a,b,x,y,{0,max(a)},{0,max(b)}


def diagonals(a,b):
    d = defaultdict(list)
    for i in sorted(a):
        for j in sorted(b):
            d[i+j].append((i,j))
    return d


def trace(a,b,x,y,ua,ub):
    actual = diagonals(x,y)
    for n,pairs in actual.items():
        if 27<n<38:
            return ("gap",*pairs[0])
    for pairs in actual.values():
        if len(pairs)>1:
            for i,j in pairs:
                if i in ua and j in ub:
                    other = next(pair for pair in pairs if pair!=(i,j))
                    return ("clash",i,j,*other)
    possible = diagonals(a,b)
    if all(len(v)==1 for v in possible.values()):
        return ("done",)
    for n,[(i,j),*other] in possible.items():
        if not other and i in x and j in y and (i not in ua or j not in ub):
            return ("mark",i,j,trace(a,b,x,y,ua|{i},ub|{j}))
    # Prefer the branch most likely to violate a forbidden or already saturated coefficient.
    choices = []
    for side,options,opp in (("sa",a-x,y),("sb",b-y,x)):
        for k in sorted(options):
            sums = [k+l for l in opp]
            score = sum(1000*(27<n<38) + 100*any(i in ua and j in ub for i,j in actual.get(n,[]))
                        + len(possible[n]) for n in sums)
            choices.append((score,side,k))
    if not choices:
        raise ArithmeticError(("unresolved full support",a,b))
    _,side,k = max(choices)
    if side=="sa":
        return (side,k,trace(a-{k},b,x,y,ua,ub),trace(a,b,x|{k},y,ua,ub))
    return (side,k,trace(a,b-{k},x,y,ua,ub),trace(a,b,x,y|{k},ua,ub))


def stats(node):
    counts=Counter({node[0]:1})
    for child in node[1:]:
        if isinstance(child,tuple):
            counts.update(stats(child))
    return counts


def lean(node):
    args = [lean(x) if isinstance(x,tuple) else str(x) for x in node[1:]]
    return "(." + node[0] + " " + " ".join(args) + ")" if args else "."+node[0]


def dispatch(rows,depth=0):
    if depth==4:
        return ["exact case_"+"_".join(map(str,rows[0]))]
    var=("p","q","r","u")[depth]
    keys=sorted({sh[depth] for sh in rows})
    if len(keys)==1:
        return [f"have ev : {var}={keys[0]} := by omega",f"subst {var}",*dispatch(rows,depth+1)]
    alternatives=" ∨ ".join(f"{var}={k}" for k in keys)
    lines=[f"rcases (show {alternatives} by omega) with "+" | ".join(["rfl"]*len(keys))]
    for key in keys:
        branch=dispatch([sh for sh in rows if sh[depth]==key],depth+1)
        lines.extend(["· "+branch[0],*["  "+line for line in branch[1:]]])
    return lines


def emit(target):
    target.mkdir(parents=True,exist_ok=True)
    total = Counter()
    coverage = []
    bodies = defaultdict(list)
    for idx,sh in enumerate(shapes()):
        tr = trace(*setup(sh))
        counts = stats(tr)
        total.update(counts)
        coverage.append(dict(shape=sh,nodes=sum(counts.values()),steps=dict(counts)))
        p,q,r,u = sh
        ns = f"case_{p}_{q}_{r}_{u}"
        bodies[p].append(f"private def {ns}_tree : Trace := {lean(tr)}\n"
                         f"theorem {ns} : Certified {p} {q} {r} {u} :=\n"
                         f"  ⟨{ns}_tree, (rfl : check {ns}_tree (initial {p} {q} {r} {u}) = true)⟩\n")
    for p,rows in bodies.items():
        (target/f"CentralCases{p}.lean").write_bytes((
            'import CentralCheck\n\nnamespace Green28R12\nset_option maxRecDepth 16000\n'
            'set_option maxHeartbeats 4000000\n\n'+"\n".join(rows)+'\nend Green28R12\n').encode())
    imports="".join(f"import CentralCases{p}\n" for p in sorted(bodies))
    statement="theorem certified_all (p q r u : Nat) (qu : q≤u) (room : u+p+r≤5) (pq : 0<p+q) (pr : 0<p+r) :\n    Certified p q r u := by\n"
    proof="".join("  "+line+"\n" for line in dispatch(shapes()))
    (target/"CentralRoster.lean").write_bytes((imports+"\nnamespace Green28R12\n\n"+
        "set_option maxHeartbeats 4000000 in\n"+statement+proof+"\nend Green28R12\n").encode())
    public=[]
    for module in ("CentralCheck","CentralTable","CentralGeometry","FifthCentral","TouchingWindow","ShortCheck","ShortShape"):
        source=(ROOT/"lean"/(module+".lean")).read_text(encoding="utf-8")
        public.extend(re.findall(r"^theorem ([\w.]+)",source,re.M))
    public.append("certified_all")
    case_names=["case_"+"_".join(map(str,sh)) for sh in shapes()]
    audit=["import ShortShape","import TouchingWindow","","open Green28R12","",
           "example : check (.gap 0 11) (initial 5 0 0 0) = false := rfl",
           "example : check .done (initial 5 0 0 0) = false := rfl",""]
    audit.extend("#check Green28R12."+n for n in public)
    audit.extend("#print axioms Green28R12."+n for n in public+case_names)
    (target/"AuditR12.lean").write_bytes(("\n".join(audit)+"\n").encode())
    return coverage,total


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out",type=Path,default=ROOT/"generated")
    cli.add_argument("--coverage",type=Path)
    args=cli.parse_args()
    rows,totals=emit(args.out)
    if args.coverage:
        args.coverage.write_bytes((json.dumps(rows,indent=2)+"\n").encode())
    print(len(rows),max(x["nodes"] for x in rows),sum(totals.values()),dict(totals))

