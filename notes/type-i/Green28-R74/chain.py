"""One-path negative controls, exact arithmetic in Z[a] / (a^3+a-1)."""
import json
from itertools import product
from collections import defaultdict
one=(1,0,0)
zero=(0,0,0)
a=(0,1,0)
h=(1,-1,0)
def mul(x,y):
    c=[0]*5
    for i,j in product(range(3),repeat=2):c[i+j]+=x[i]*y[j]
    for i in (4,3):
        c[i-3]+=c[i]
        c[i-2]-=c[i]
    return tuple(c[:3])
def add(x,y):return tuple(i+j for i,j in zip(x,y))
def run(n):
    r=4;d=16;e=24;S=40;g=110
    D=(n-1)*g;p=(D-r-S)//2
    U=set(range(0,D+1,g));V={p,p+e,p+S}
    assert D==2*p+r+S and U.isdisjoint(V) and p>=2*g+S
    A={s:one for s in U}|{v:a for v in V}
    B={0:one,p:h,p+g:a,5*D:one}
    assert all(B.get(s-l,zero)==zero for s in U for l in (e,S))
    C=defaultdict(lambda:zero)
    for i,x in A.items():
        for j,y in B.items():C[i+j]=add(C[i+j],mul(x,y))
    assert all(x in (one,a,mul(a,a),mul(a,h))for x in C.values())
    assert all(C[y+i]==one for y in (0,5*D,p)for i in U)
    assert all(B.get(p+i-j,zero)==(h if i==j else a if i-j==g else zero)for i in U for j in U)
    assert C[p+e]==a and min(i for i,x in C.items() if x!=one)==p+e
    assert len(C)==3*n+12
    return dict(K=n,D=D,p=p,first_failure=p+e,occupied=len(C),nonunit=sum(x!=one for x in C.values()))
print(json.dumps([run(n) for n in [7,8,9,12,31,64,127]],indent=2,sort_keys=True))
