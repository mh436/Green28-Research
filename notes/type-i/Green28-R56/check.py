"""R56. Truncated products are over the integers. Formal tests only."""
from itertools import product
from collections import Counter
from random import Random
import json
def coeff(a,i):
    return a[i] if 0<=i<len(a) else 0
def mask(n,pts):
    s=set(pts)
    return [int(i in s) for i in range(n)]
def mul(a,b):
    out=[0]*len(a)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:len(a)-i]):
                out[i+j]+=x*y
    return out
def plus(a,b): return [x+y for x,y in zip(a,b)]
def sub(a,b): return [x-y for x,y in zip(a,b)]
def div(a,b):
    assert b[0]==1
    out=list(a)
    t=[(j,x) for j,x in enumerate(b) if j and x]
    for i in range(len(a)):
        out[i]-=sum(out[i-j]*x for j,x in t if i>=j)
    return out

def low():
    c=Counter()
    ctrl={}
    for r,d in product(range(1,7),range(1,14)):
        b=2*r;e=b+d;S=e+d
        for x in range(1,d):
            u=S+x;N=2*S
            P=mask(N,[0,e,S]);Q=mask(N,[0,d,S]);U=mask(N,[0,u])
            H=sub(mul(P,P),mul(mask(N,[b]),mul(Q,Q)))
            cubes=sub(mul(P,mul(P,P)),mul(mask(N,[3*r]),mul(Q,mul(Q,Q))))
            for k in range(2*d):
                for old in range(2):
                    z={0,k,b+k}
                    if old and k>=x:z.add(k-x)
                    for t in range(S-x):
                        if t in z:z.add(t+x)
                    if b+k-x in z or int(k-x in z)!=old:continue
                    if any(i-t in z for t in [r,d,r+d,e,S-r,S,S+r,u] for i in z):continue
                    Z=mask(N,z);pz=mul(P,Z)
                    assert max(pz)==1
                    # Direct real coefficient fill of the strip p...p+2S-1
                    B=[];K=[]
                    for i in range(N):
                        w0,w1=B[i-u] if i>=u else (0,0)
                        w1+=pz[i]
                        row=int(bool(w0 or w1))
                        B.append((row-w0,-w1));K.append(row)
                    assert set(B)<={(0,0),(0,1),(1,-1)}
                    J=2*e+k
                    hk=mul(H,K);g=mul(cubes,Z)
                    total=div(plus(hk,g),U)
                    assert total[J]==6+old
                    assert all(K[t]==1 for t in (k,b+k,S+k,J))
                    c['head' if not old else 'switch']+=1
                    if k>=d:c['above_d']+=1
                    if old and k==x and not ctrl:
                        ctrl=dict(r=r,d=d,x=x,k=k,Z=sorted(z),actual=total[J],no_u=hk[J]+g[J])
    assert c['switch'] and ctrl['no_u']==6 and ctrl['actual']==7
    return {'counts':dict(c),'drop_u':ctrl}

def end():
    rng=Random(5606);c=Counter()
    for r,d,x in product(range(1,6),range(2,15),range(1,8)):
        if x>=d:continue
        b=2*r;e=b+d;S=e+d;u=S+x
        p=2*u+d+rng.randrange(x,e)
        n=p+d
        T={p+i for i in range(d) if rng.randrange(3)==0}
        U=mask(n,{0,u,2*u}|T);E=mask(n,T)
        R=mask(n,[0,S,2*S]);P=mask(n,[0,e,S])
        Z=[rng.randrange(2) for _ in range(n)]
        G=mul(R,Z);F=mul(P,mul(P,Z));L=div(G,U);Y=div(div(F,U),U);EZ=mul(E,Z)
        for J in range(n):
            assert L[J]==G[J]-coeff(G,J-u)+coeff(G,J-3*u)-EZ[J]
            c['series']+=1
        for i in range(d-x+1):
            J=p+i;z=J-3*u
            assert z+2*x<d
            assert Y[J-u]==F[J-u]-2*F[J-2*u]+coeff(F,z)
            assert Y[J-2*u]==F[J-2*u]-2*coeff(F,z)
            c['coordinates']+=1
            if z>=0:c['third_shift_nonnegative']+=1
    return dict(c)
if __name__=='__main__':
    print(json.dumps(dict(low=low(),end=end()),indent=2,sort_keys=True))
