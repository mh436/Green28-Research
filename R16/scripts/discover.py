"""Optional fresh search for one size pair. Archived proof replay uses only the standard library."""
import argparse
from collections import defaultdict
from fractions import Fraction
import gzip
from itertools import combinations, product
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import time

CAP=16
PLAIN={(3,4),(3,5),(3,6),(4,4),(4,5)}

class Formula:
    def __init__(self,r,c):
        self.r,self.c=r,c
        self.names=[None]
        self.identifiers={}
        self.clauses=[]
        self.origins=[]
        self.equalities={}
        self.cell_pair={}
        self.incident=defaultdict(list)
        self.cells=list(product(range(r),range(c)))
        self.rows=[self.atom(("a",i)) for i in range(r)]
        self.cols=[self.atom(("b",j)) for j in range(c)]
        for v in [self.rows[0],self.rows[-1],self.cols[0],self.cols[-1]]:
            self.add(("unit",v),[v])
        self.add(("frac","a"),[-v for v in self.rows[1:-1]])
        self.add(("frac","b"),[-v for v in self.cols[1:-1]])
        for i,k in combinations(range(r),2):
            for l,j in combinations(range(c),2):
                left,right=(i,j),(k,l)
                v=self.atom(("e",i,j,k,l))
                self.equalities[left,right]=self.equalities[right,left]=v
                self.cell_pair[v]=left,right
                self.incident[left].append(v)
                self.incident[right].append(v)
                if abs(i+j-k-l)>CAP+1-r-c:
                    self.add(("capdist",left,right),[-v])
                self.add(("unitneq",left,right),[-self.rows[i],-self.cols[j],-v])
                self.add(("unitneq",right,left),[-self.rows[k],-self.cols[l],-v])
        for i,j in self.cells:
            self.add(("mateA",i,j),[self.rows[i],*self.incident[i,j]])
            self.add(("mateB",i,j),[self.cols[j],*self.incident[i,j]])
        for i,j in product(range(1,r-1),range(1,c-1)):
            self.add(("first",i,j),[self.rows[i],self.cols[j],*[-v for v in self.rows[1:i]+self.cols[1:j]],
                                     self.equalities[(i,0),(0,j)]])
            self.add(("last",i,j),[self.rows[i],self.cols[j],*[-v for v in self.rows[i+1:-1]+self.cols[j+1:-1]],
                                    self.equalities[(i,c-1),(r-1,j)]])
        if (r,c) not in PLAIN:
            self.rank_clauses()

    def atom(self,key):
        if key not in self.identifiers:
            self.identifiers[key]=len(self.names)
            self.names.append(key)
        return self.identifiers[key]

    def add(self,origin,clause):
        self.origins.append(origin)
        self.clauses.append(clause)

    def rank_clauses(self):
        slack=CAP+1-self.r-self.c
        def threshold(z,h):
            if h<=sum(z):return True
            if h>sum(z)+slack:return False
            return self.atom(("ge",*z,h))
        def simplify(origin,terms):
            clause=[]
            for sign,value in terms:
                if type(value) is bool:
                    if value==(sign==1):return
                else:
                    clause.append(sign*value)
            if not any(-v in clause for v in clause):
                self.add(origin,list(dict.fromkeys(clause)))
        for z in self.cells:
            i,j=z
            for h in range(i+j,i+j+slack+1):
                simplify(("nest",z,h),[(-1,threshold(z,h+1)),(1,threshold(z,h))])
                for w in [(i+1,j),(i,j+1)]:
                    if w[0]<self.r and w[1]<self.c:
                        simplify(("advance",z,w,h),[(-1,threshold(z,h)),(1,threshold(w,h+1))])
        for e,(z,w) in self.cell_pair.items():
            for h in range(min(sum(z),sum(w)),max(sum(z),sum(w))+slack+2):
                for a,b in [(z,w),(w,z)]:
                    simplify(("eqge",e,a,b,h),[(-1,e),(-1,threshold(a,h)),(1,threshold(b,h))])
                simplify(("same",e,z,w,h),[(1,e),(-1,threshold(z,h)),(1,threshold(z,h+1)),
                                                (-1,threshold(w,h)),(1,threshold(w,h+1))])

    def weight_exclusion(self,classes,assignment):
        for line in classes:
            if len(line)!=2:continue
            for (i,l),(k,j) in (line,line[::-1]):
                if self.rows[i] in assignment or self.cols[j] in assignment:continue
                if self.rows[k] not in assignment or self.cols[l] not in assignment:continue
                for other in classes:
                    if len(other)!=2:continue
                    for (t,v),(u,w) in (other,other[::-1]):
                        if t!=i or w!=j or self.cols[v] in assignment or self.rows[u] in assignment:continue
                        lo=self.equalities[(i,l),(k,j)]
                        hi=self.equalities[(i,v),(u,j)]
                        row=[-self.rows[k],-self.cols[l],self.rows[u],self.cols[v],-lo,-hi]
                        row.extend(e for e in self.incident[i,l] if e!=lo)
                        row.extend(e for e in self.incident[i,v] if e!=hi)
                        return ("weight",i,j,k,l,u,v),row
        raise ValueError("Realizable flag table requires a new weight proof")

def discover(form,timeout):
    import z3
    from pysat.solvers import Solver
    X=[z3.Real(f"x{i}") for i in range(form.r)]
    Y=[z3.Real(f"y{j}") for j in range(form.c)]
    theory=z3.Solver()
    theory.set("smt.core.minimize",True)
    theory.add(X[0]==0,Y[0]==0,*[a<b for axis in (X,Y) for a,b in zip(axis,axis[1:])])
    tags={v:z3.Bool(f"p{v}") for v in form.cell_pair}
    for v,((i,j),(k,l)) in form.cell_pair.items():
        theory.add(tags[v]==(X[i]+Y[j]==X[k]+Y[l]))
    start=time.monotonic()
    with Solver(name="cadical195",bootstrap_with=form.clauses) as sat:
        while sat.solve():
            if time.monotonic()-start>timeout:raise TimeoutError("Fresh search budget")
            model=set(sat.get_model())
            positive=[tags[v] for v in tags if v in model]
            result=theory.check(*positive)
            if result==z3.sat:
                negative=[z3.Not(tags[v]) for v in tags if -v in model]
                result=theory.check(*positive,*negative)
            if result==z3.unsat:
                core=[]
                for literal in theory.unsat_core():
                    core.append(int(str(literal.arg(0))[1:]) if z3.is_not(literal) else -int(str(literal)[1:]))
                if not core:raise ValueError("Empty arithmetic core")
                origin,clause=("lin",core),core
            elif result==z3.sat:
                coordinates=theory.model()
                groups=defaultdict(list)
                for i,j in form.cells:
                    val=coordinates.eval(X[i]+Y[j])
                    key=Fraction(val.numerator_as_long(),val.denominator_as_long())
                    groups[key].append((i,j))
                if len(groups)>CAP:
                    raise ValueError("A new unranked witness needs a support packing clause")
                origin,clause=form.weight_exclusion(list(groups.values()),model)
            else:
                raise ValueError("Arithmetic oracle returned unknown")
            form.add(origin,clause)
            sat.add_clause(clause)

def trimmed_trace(form,cadical):
    with TemporaryDirectory() as temp:
        base=Path(temp)/"base.cnf";lrat=Path(temp)/"proof.lrat"
        dimacs=f"p cnf {len(form.names)-1} {len(form.clauses)}\n"
        base.write_bytes((dimacs+"".join(" ".join(map(str,cl))+" 0\n" for cl in form.clauses)).encode())
        result=subprocess.run([str(cadical),"--plain","--lrat","--no-binary","-q",str(base),str(lrat)],capture_output=True)
        if result.returncode!=20:raise ValueError("CaDiCaL did not report UNSAT")
        steps={}
        for text in lrat.read_text().splitlines():
            parts=text.split()
            if parts[1]=="d":continue
            sep=parts.index("0",1)
            steps[int(parts[0])]=(list(map(int,parts[1:sep])),list(map(int,parts[sep+1:-1])))
    last=max(steps)
    if steps[last][0]:raise ValueError("Final clause is nonempty")
    seen=set();stack=[last]
    while stack:
        idx=stack.pop()
        if idx in seen:continue
        seen.add(idx)
        if idx in steps:stack.extend(steps[idx][1])
    base_rows=[(i,form.origins[i-1],form.clauses[i-1]) for i in sorted(seen-steps.keys())]
    return dict(r=form.r,c=form.c,K=CAP,names=form.names,base=base_rows,
                steps=[(i,*step) for i,step in steps.items() if i in seen])

if __name__=="__main__":
    arg=argparse.ArgumentParser(description=__doc__)
    arg.add_argument("r",type=int);arg.add_argument("c",type=int)
    arg.add_argument("--cadical",type=Path,required=True)
    arg.add_argument("--library-root",type=Path,help="Directory holding z3 and pysat for this interpreter")
    arg.add_argument("--out",type=Path,required=True)
    arg.add_argument("--seconds",type=int,default=300)
    args=arg.parse_args()
    if not 3<=args.r<=args.c or args.r+args.c>15 or (args.r,args.c)==(3,3):arg.error("Select a certified computational sector")
    if args.out.exists():arg.error("Select an unused output filename")
    if args.library_root:sys.path.insert(0,str(args.library_root.resolve()))
    form=Formula(args.r,args.c)
    discover(form,args.seconds)
    result=trimmed_trace(form,args.cadical.resolve())
    args.out.write_bytes(gzip.compress(json.dumps(result,separators=(",",":")).encode(),mtime=0))
    print(f"{len(result['base'])} roots and {len(result['steps'])} retained RUP steps")
