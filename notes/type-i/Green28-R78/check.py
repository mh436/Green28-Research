"""R78. Only integer coefficient and index checks. No historical search."""
import json
from itertools import product
from collections import Counter

zero,one,h,a=(0,0),(1,0),(1,-1),(0,1)
def add(*args):
    return tuple(map(sum,zip(*args)))

def fourth():
    data=[]
    for prev in [zero,one,h,a]:
        for z,b in product(range(2),repeat=2):
            total=add(prev,(z,b))
            if total not in (zero,one,a,h): continue
            for v in ([zero,one] if total==zero else [(1-total[0],-total[1])]):
                data.append(v)
    assert set(data)=={zero,one,h,a}
    for w in data:
        for z,b in product(range(2),repeat=2):
            assert add(w,h,h,(z,b))!=one
    assert add(h,h,(-1,2))==one
    return dict(four=sorted(set(data)),illegal_extra=(-1,2))

def indices():
    n=Counter()
    for r,d in product(range(1,10),range(3,18)):
        e=2*r+d
        S=e+d
        for rho in range(1,d-1):
            for t in range(1,d-rho):
                x=S-rho
                u=2*S+x
                v=4*S+t
                A=d-rho-t
                q0=4*S+2*x+2*r+d
                assert 0<A<d<x
                assert u+S+d==v+A and q0>u+S+2*d
                assert u+2*d-v<0 and 2*d-S<0 and S+x+2*d<u
                n['double']+=1
                for y in range(x,S+x-d):
                    assert S+y+d<u and x+y+d<u and u+y+d<q0
                    assert S+y+d-y-A==v-u and u+y+d-y-A==v-S
                    i=y+A-S
                    j=y-e
                    assert u+y+d-v==i<S
                    assert u-S+y+d-u==j<S
                    assert i-d==y-(v-u) and j-d==y-S
                    assert y+d-2*S<0
                    if y<S:
                        n['old']+=1
                    else:
                        n['extended']+=1
                        if i>=d:n['v_passes_d']+=1
                        if x+y>=2*S:n['fold']+=1
                for y in range(x,S):
                    for left,middle in product(range(2),repeat=2):
                        if left+middle<=1 and left-middle==1:assert left and not middle
    return n

def projection():
    # Audit third.md section 3 independently. Work in each direction.
    rec=[]
    last=[]
    for r,t,A in product(range(1,9),repeat=3):
        R=r+t+A
        if R not in (8,9) or t==r or t%A==0 or A==2*r:continue
        N=min(z for z in (r,R,R+r,2*R,2*R-r,2*R+r) if z%A==0)
        for rho in range(1,N-t-A+1):
            d=rho+t+A
            b,e,S=2*r,2*r+d,2*r+2*d
            x=S-rho
            I=set(range(0,d,A))
            z=I|{x+i for i in I}|{S+2*d}|{2*x+i for i in I if i<rho}
            for i in I:
                if i<rho:assert i+A in I and x+i<S
            ban={r,d,e,S,r+d,S-r,S+r}
            if not any(i-j in ban for ss in (z,{0,t,t+b,x,S+e+t}) for i in ss for j in ss) and S+b not in z:
                last.append((r,t,A,rho))
            rec.append((r,t,A,rho))
    assert len(rec)==84
    assert last==[(2,1,6,5),(2,1,6,7),(2,1,6,9),(3,1,5,4)]
    return dict(total=len(rec),last=last)

if __name__=='__main__':
    print(json.dumps(dict(row=fourth(),indices=indices(),audit=projection()),
                     sort_keys=True,indent=2))
