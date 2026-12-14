"""Adversarial and positive controls, independent of the discovery solvers."""
import gzip, json, hashlib
from pathlib import Path
from collections import Counter
from itertools import product
from copy import deepcopy
from tempfile import TemporaryDirectory
import subprocess, sys
from replay import PAIRS, need, impossible, check_roots, verify
from discover import Formula
import discover

ROOT=Path(__file__).resolve().parents[1]
def load(r,c):
    return json.loads(gzip.decompress((ROOT/"evidence"/f"{r:02}-{c:02}-k18.json.gz").read_bytes()))

def rejection(test):
    try:test()
    except ValueError as e:return str(e)
    raise RuntimeError("A corrupted input was accepted")

def evaluate(d,t):
    X,Y=t["X"],t["Y"]
    rank={x:i for i,x in enumerate(sorted(set(i+j for i in X for j in Y)))}
    need(len(rank)==18 and list(rank)==t["sums"],"Rank set")
    vals=[None]
    for name in d["names"][1:]:
        a,*args=name
        if a in ("a","b"):
            val=t["unitsX" if a=="a" else "unitsY"][args[0]]
        elif a=="e":
            i,j,u,v=args
            val=X[i]+Y[j]==X[u]+Y[v]
        else:
            i,j,k=args
            val=rank[X[i]+Y[j]]>=k
        vals.append(bool(val))
    failures=[(i,rule) for i,rule,cl in d["base"] if not any(vals[abs(x)]==(x>0) for x in cl)]
    need(failures and all(rule[0] in ("weight","parallel") for i,rule in failures),"Row mismatch")
    return dict(X=X,Y=Y,rejecting_lean_roots=[f"mass_{len(X)}_{len(Y)}_{i}" for i,rule in failures])

def measure():
    # Do not use a SAT or arithmetic oracle to evaluate these assignments.
    cone=(ROOT/"review/cone18.json").read_bytes()
    raw=json.loads(cone)
    results=[]
    for g in raw["coverage"]:
        if not g["tables"]:continue
        d=load(g["r"],g["c"])
        for t in g["tables"]:results.append(evaluate(d,t))
    need(len(results)==8,"Missing controls")
    for i in range(0,8,2):
        for axis in ("X","Y"):
            points=results[i][axis]
            need([points[-1]-x for x in reversed(points)]==results[i+1][axis],"Reverse mismatch")
    bad=load(3,4)
    bad["steps"][-1][2]=[]
    shortened=rejection(lambda:verify(bad))
    bad=load(3,4)
    bad["base"][0][2][0]*=-1
    altered=rejection(lambda:check_roots(bad))
    feasible=rejection(lambda:impossible([(1,-1,0)],[(1,0,-1)],3))
    need(impossible([(1,-1)],[(2,-2)],2)=="span","Forced equality")
    need(impossible([(1,1)],[],2)=="positive","Positive impossibility")
    fair=[]
    for r,c in [(1,18),(2,9),(3,6)]:
        for scale in (1,10**50+151):
            x=[11+i*scale for i in range(r)]
            y=[19+r*j*scale for j in range(c)]
            co=Counter(i+j for i,j in product(x,y))
            need(len(co)==18 and set(co.values())=={1},"Binary positive control")
            fair.append(dict(pair=[r,c],first=min(co),last=max(co),terms=len(co)))
    discover.CAP=18
    screen=[]
    for r,c in PAIRS:
        f=Formula(r,c)
        screen.append(dict(size=[r,c],variables=len(f.names)-1,base=len(f.clauses)))
    return dict(geometry_sha256=hashlib.sha256(cone).hexdigest(),tables=results,
                true_products=fair,damaged_hint=shortened,damaged_root=altered,feasible_arithmetic=feasible),screen

def rerun_cone():
    with TemporaryDirectory() as td:
        out=Path(td)/"out.json"
        subprocess.run([sys.executable,"-S","-B",str(ROOT/"review/cone_audit.py"),"18",str(out),"--no-diameter"],
                       check=True,stdout=subprocess.DEVNULL)
        need(json.loads(out.read_bytes())==json.loads((ROOT/"review/cone18.json").read_bytes()),"Review cone mismatch")

if __name__=="__main__":
    result,screen=measure()
    if "--cone" in sys.argv:rerun_cone()
    need(screen==json.loads((ROOT/"evidence/first-screen.json").read_bytes()),"First screen differs")
    if "--record" in sys.argv:
        (ROOT/"evidence/controls.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf8",newline="\n")
    else:need(result==json.loads((ROOT/"evidence/controls.json").read_bytes()),"Controls differ")
    print(json.dumps(result,sort_keys=True))
