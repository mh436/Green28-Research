"""Replay review evidence and independent boundary examples over the integer quadratic basis."""
import json
import subprocess
import sys
from collections import Counter
from fractions import Fraction
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory
from itertools import combinations, product
from check import ROOT, require, save


def complete_rows():
    # u^2=2-2u and 0<u<1. For ordinary counts n,i,j,k and center X+Yu,
    # comparing both coordinates with output e gives i+k=e-X-n and
    # j=e-2Y-n+2k. Nonnegativity therefore bounds k even at zero centers.
    letters=dict(zero=(0,0),unit=(1,0),u=(0,1),v=(1,-1),w=(-2,3))
    result={}
    for name,(x,y) in letters.items():
        rows=[]
        for out,n in product(range(2),repeat=2):
            for k in range(out-x-n+1):
                i=out-x-n-k
                j=out-2*y-n+2*k
                if j>=0:
                    require((2*y+n+j-2*k,x-2*y+i-j+3*k)==(out,0),"actual output coordinates")
                    rows.append([out,"1"*n+"u"*i+"v"*j+"w"*k])
        result[name]=sorted(rows)
    require(result==dict(zero=[[0,""],[1,"1"],[1,"uv"],[1,"vvvw"]],unit=[[1,"v"]],u=[[1,"vw"]],
                         v=[[1,"vvv"]],w=[[1,"vwww"]]),"family II parameter 3")
    return result


def corners():
    offsets=(1,4,16)
    e={sum(ds) for k in range(4) for ds in combinations(offsets,k)}
    incoming=Counter(i+d for i in e for d in offsets)
    require(all(y in e for y,c in incoming.items() if c>=2),"closure")
    require(max(incoming.values())==3 and incoming[21]==3,"full cube")
    require({21-d for d in offsets}=={5,17,20},"terminal faces")
    # Delete just the double-occupancy implication by retaining only the initial star.
    star={0,*offsets}
    s=Counter(i+d for i in star for d in offsets)
    require(max(s.values())==2 and sum(d in star for d in offsets)==3,"capacity alone")
    first=min(y for y,count in s.items() if count>=2 and y not in star)
    require(first==5,"first missing square")
    return dict(offsets=list(offsets),full_vertices=sorted(e),terminal=21,deleted_constraint="closure at multiplicity two",
                first_missing_output=first,overlapping_predecessors=[1,4],star_outdegree=3,star_incoming_cap=2)


def square_checks():
    # Enumerate the same integer positions in both translations, including exterior sources.
    tested = maximal_sources = exterior_sources = 0
    points = set(range(5))
    for size in range(1,6):
        for selection in combinations(sorted(points),size):
            E = set(selection)
            for step_size in [2,3,4]:
                for D in combinations([-3,-2,-1,1,2,3], step_size):
                    incoming = Counter(x+d for x in E for d in D)
                    W = {x for x,n in incoming.items() if n==2}
                    if max(incoming.values())>2 or not W or not W<=E or any(incoming[x]<1 for x in E):
                        continue
                    tested += 1
                    terminal = set()
                    for x in {y-d for y in E for d in D}:
                        shifts = [d for d in D if x+d in E]
                        require(len(shifts)<=2, "Dual multiplicity")
                        if x not in E:
                            exterior_sources += 1
                            require(len(shifts)==1, "Exterior source cannot complete a square")
                        if len(shifts)==2:
                            maximal_sources += 1
                            b=x+sum(shifts)
                            require(b in W and b not in terminal, "Distinct terminals")
                            require({q for q in E if b-q in D}=={b-d for d in shifts}, "Both faces")
                            terminal.add(b)
                    require(terminal==W,"Every W center completes a square")
    require(tested>0 and exterior_sources>0, "Nonempty square control")
    return dict(source_domain=sorted(points),models=tested,maximal_sources=maximal_sources,
                exterior_sources_checked=exterior_sources)


def trace_boundary():
    # In Q(i), (i^2-i) plus its complex conjugate has negative trace.
    g=(0,1)
    real,imag=g[0]*g[0]-g[1]*g[1]-g[0], 2*g[0]*g[1]-g[1]
    require((real,imag)==(-1,-1),"Imaginary quadratic countercontrol")
    half = Fraction(1,2)
    defect = half*half-half
    require(defect==Fraction(-1,4),"Nonintegral countercontrol")
    return dict(nonreal_trace=2*real,nonintegral_defect=str(defect))


def measure():
    result=dict(independent_K3_rows=complete_rows(),cube_boundary=corners(),dual_square_samples=square_checks(),trace_boundary=trace_boundary())
    for key,script,evidence in [("mass","mass-check","mass-evidence"),
                                ("golden","golden-geometry-check","golden-geometry-evidence"),
                                ("ordered_graphs","mass-small-graphs","mass-small-graphs-evidence"),
                                ("reflection","reflection-controls","reflection-controls")]:
        root=ROOT/"review"
        # One supplied checker generates JSON next to its input. Run all supplied
        # programs in a fresh directory to preserve archive bytes during replay.
        source=root/("Green28-R20-"+script+".py")
        with TemporaryDirectory() as tmp:
            entry=Path(tmp)/source.name
            copyfile(source,entry)
            got=json.loads(subprocess.check_output([sys.executable,"-I","-S","-B",str(entry)],cwd=tmp))
        require(got==json.loads((root/("Green28-R20-"+evidence+".json")).read_bytes()),"Archived "+key)
        result[key]=got
    return result

if __name__=="__main__":
    data=measure()
    if "--save" in sys.argv: save(ROOT/"evidence/controls.json",data)
    print(json.dumps(data,indent=2,sort_keys=True))
