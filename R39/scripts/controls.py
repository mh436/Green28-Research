"""Independent exact arithmetic on local boxes, shifted products and sharp witnesses."""
from itertools import product
from collections import Counter
from pathlib import Path
import json
from check import ROOT,require,digest,save

def mul(f,g):
    h=[0]*(len(f)+len(g)-1)
    for i,v in enumerate(f):
        for j,w in enumerate(g):
            h[i+j]+=v*w
    return h

def dot(d,r):
    return sum(a*b for a,b in zip(d,r))

def excess(p):
    return sum(x*(x-1) for x in p)

def witness(f,g,p):
    d=mul(f,f)
    r=[0]*(2*p)+mul(g,g)
    q=[0]*p+mul(f,g)
    require(mul(d,r)==mul(q,q),"square identity")
    require(d[0]==r[2*p]==q[p]==1,"leading positions")
    require(dot(d,r)==-excess(q)==-2,"sharp excess")
    return dict(f=f,g=g,p=p,D=d,R=r,Q=q,dot=dot(d,r),excess=excess(q))

def products():
    polys=list(product((-1,0,1),repeat=2))
    stats=Counter()
    for f,g,h,t in product(polys,repeat=4):
        d,r,p,q=mul(f,g),mul(h,t),mul(f,h),mul(g,t)
        require(mul(d,r)==mul(p,q),"swapped products")
        loss=excess(p)+excess(q)
        stats['products']+=1
        for lag in range(-3,4):
            corr=dot([0]*max(lag,0)+d,[0]*max(-lag,0)+r)
            require(2*corr+loss>=0,"defect inequality")
            stats['lag_tests']+=1
            stats['binary_lag_tests']+=int(loss==0)
            stats['negative']+=int(corr<0)
    return dict(stats)

def boxes():
    # a=i/16. Enumerate all integral d in the closed coefficient interval.
    h=16
    M=h*h
    totals=Counter()
    for i in range(1,h):
        for m in range(13):
            b=m*M+i*i
            for k in range(-14,16):
                c=k*M-i*h
                edge=m==0 and k==2 and c<M+b
                if not (edge or (m>=1 and -b<c<M+b)):
                    continue
                for r,q in product(range(-14,15),range(2)):
                    t=c*q+b*r
                    for d in range(-(t//M),(M-t)//M+1):
                        require(0<=d*M+t<=M,"box calculation")
                        require(d*r<=0,"unexpected positive pair")
                        totals["edge" if edge else "band"]+=1
                        if d*r!=0:
                            continue
                        if edge:
                            w=d+2*q
                            require(w>=0 and (r>=0 or w==2),"edge rule")
                        elif c<0:
                            require(r==0 or (r==1 and q==1 and d==0),"submask rule")
                        else:
                            require(r!=1,"unsaturated unit")
                        totals["orthogonal"]+=1
    return dict(totals)

def measure():
    signed=witness([1,0,-1],[1],1)
    double=witness([1,0,1,0,0,1],[1,0,-1,0,1,1],4)
    require(double["Q"].count(2)==1 and set(double["Q"])=={0,1,2},"single double")
    # Both strict walls in the real two-parameter box are sharp locally.
    walls=[]
    for b,c,d,r in [(2,-2,1,1),(2,3,-1,-1)]:
        require(d*r>0 and 0<=d+c+b*r<=1,"boundary")
        walls.append(dict(b=b,c=c,d=d,r=r,q=1))
    return dict(signed=signed,one_double=double,boundary=walls,products=products(),boxes=boxes(),
        script_sha256={"controls.py":digest(Path(__file__).read_bytes())})

if __name__=="__main__":
    data=measure()
    path=ROOT/"evidence/controls.json"
    if path.is_file():require(json.loads(path.read_bytes())==data,"controls differ")
    else:save(path,data)
    print(data["products"],data["boxes"])
