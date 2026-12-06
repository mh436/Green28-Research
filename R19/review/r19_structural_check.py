"""Independent exact finite controls for the R19 reviewer's unbounded three-family argument.

The main proof is in outputs/Green28-R19-weight-families.txt. This program checks a finite
parameter box, the unrestricted row tables of its surviving candidates, and integer examples
for the many-contacts graph lemma. Requires only the Python standard library.
"""
from collections import Counter
from itertools import product
from math import isqrt
import json

UNIT, ZERO, U, V = (1,0), (0,0), (0,1), (1,-1)

def sign(n):
    return (n > 0) - (n < 0)

def scale(n, x):
    return n*x[0], n*x[1]

def add(x,y):
    return x[0]+y[0], x[1]+y[1]

def sub(x,y):
    return x[0]-y[0], x[1]-y[1]

class Root:
    def __init__(self, trace, norm, branch):
        self.trace = trace
        self.norm = norm
        self.branch = branch
        self.disc = trace**2 - 4*norm

    def sign(self,p):
        a=2*p[0]+self.trace*p[1]
        b=self.branch*p[1]
        if not a:
            return sign(b)
        if not b or sign(a)==sign(b):
            return sign(a)
        return sign(a)*sign(a*a-b*b*self.disc)

    def multiply(self,x,y):
        both=x[1]*y[1]
        return x[0]*y[0]-self.norm*both, x[0]*y[1]+x[1]*y[0]+self.trace*both

    def get_weight(self,slope):
        # There is exactly one integer a satisfying 0<a+slope*u<1.
        lo,hi=-abs(slope)-1,abs(slope)+1
        while hi-lo>1:
            mid=(hi+lo)//2
            if self.sign((mid,slope))>0:
                hi=mid
            else:
                lo=mid
        value=(hi,slope)
        assert self.sign(value)>0 and self.sign(sub(UNIT,value))>0
        return value

    def options(self,z,w):
        """All possible counts (u,v,w) of ordinary fractions solving u*z+sum=1."""
        residual=sub(UNIT,self.multiply(U,z))
        target_u,target_v=sum(residual),residual[0]
        ucoord,vcoord=sum(w),w[0]
        bounds=[n//cost for cost,n in [(ucoord,target_u),(vcoord,target_v)] if cost>0]
        assert bounds
        choices=set()
        for k in range(min(bounds)+1):
            i,j=target_u-ucoord*k, target_v-vcoord*k
            if min(i,j)>=0:
                choices.add((i,j,k))
                value=add(self.multiply(U,z),add(scale(i,U),add(scale(j,V),scale(k,w))))
                assert value==UNIT
        return choices

def classify(trace,norm,w):
    if trace<=-2 and norm==-1 and w==(1,trace):
        return "A",-trace
    if trace==norm<=-1 and w==(norm,1-trace):
        return "B",1-trace
    if trace==norm==-1 and w==(2,-3):
        return "C",1
    return None

def verify_tables(fam,k,rows):
    # Output row order 0,1,e,f,w; tuple order e,f,w. Unit and all-zero trivial
    # options at the zero center are outside options() and are identical in every family.
    common=[(1,1,0),(k,0,1)]
    if fam=="A":
        expected=[common,[(0,1,0),(k-1,0,1)],[(k,0,0)],[(0,1,1),(k-1,0,2)],
                  [(0,1,k),(k-1,0,k+1)]]
    elif fam=="B":
        expected=[common,[(1,0,0)],[(k,0,0)],[(1,0,1)],[(1,0,k)]]
        if k==2:
            expected[3].append((0,1,0))
            expected[4].append((0,1,1))
        rows=[rows[i] for i in (0,1,3,2,4)]
        rows=[{(j,i,z) for i,j,z in group} for group in rows]
    else:
        expected=[[(1,1,0)],[(0,1,0)],[(1,0,0)],[(0,2,0),(1,0,1)],[(0,2,1),(1,0,2)]]
    assert rows==list(map(set,expected)),(fam,k,rows,expected)

def field_controls(box=12,slope_cap=32):
    found=[]
    roots=weights=row_consistent=0
    for trace,norm in product(range(-box,box+1),repeat=2):
        disc=trace**2-4*norm
        if norm==0 or disc<=0 or isqrt(disc)**2==disc:
            continue
        for branch in (-1,1):
            q=Root(trace,norm,branch)
            if q.sign(U)<=0 or q.sign(V)<=0:
                continue
            roots+=1
            for slope in range(-slope_cap,slope_cap+1):
                if abs(slope)<2:
                    continue
                w=q.get_weight(slope)
                weights+=1
                rows=[q.options(x,w) for x in (ZERO,UNIT,U,V,w)]
                if not rows[2] or not rows[3] or not any(k>0 for i,j,k in rows[4]):
                    continue
                row_consistent+=1
                if not any(k>0 for group in rows[:4] for i,j,k in group):
                    continue
                case=classify(trace,norm,w)
                assert case,(trace,norm,w)
                verify_tables(*case,rows)
                found.append(case)
    expected=sorted([("A",k) for k in range(2,box+1)]+[("B",k) for k in range(2,box+2)]+[("C",1)])
    assert sorted(found)==expected
    return dict(trace_norm_box=box,slope_cap=slope_cap,quadratic_roots=roots,weights=weights,
                three_rows_with_partner=row_consistent,after_earliest_weight=len(found),families=sorted(found))

def graph_controls():
    results=[]
    for k in range(2,8):
        offsets=[5**i for i in range(k)]
        t=max(offsets)
        wset={sum(d for b,d in zip(bits,offsets) if b) for bits in product((0,1),repeat=k)}
        # The extra isolated positive displacement tests the strict-vs-equality issue for side sizes.
        units={t-d for d in offsets}|{t+d for d in offsets}|{t+5**(k+2)}
        counts=Counter(x+p for x in wset for p in units)
        assert all(v==(k if n-t in wset else 1) for n,v in counts.items())
        assert {x+t for x in wset}=={n for n,v in counts.items() if v>1}
        degrees=[sum(x+p-t in wset for p in units) for x in wset]
        assert set(degrees)=={k}
        assert len(wset)>=1+k*(k+1)//2
        results.append(dict(k=k,sites=len(wset),left=sum(p<t for p in units),right=sum(p>t for p in units)))
    return results

if __name__=="__main__":
    print(json.dumps(dict(arithmetic=field_controls(),graphs=graph_controls()), indent=2))
