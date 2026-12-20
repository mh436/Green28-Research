"""R57. Direct coefficient audit, scalar truth table and critical index tests."""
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

def truth():
    # Z_N, Z_(N-S) already zero. Test (9), (10), L_N>=0.
    rows=[]
    for t,c,f,g,d,l in product(range(2),range(2),range(2),range(3),range(2),range(3)):
        if c+f<1+l or g<c:continue
        if t and (c or g!=1):continue
        N=d-g+t-f
        if N<0:continue
        rows.append([t,c,f,g,d,l,N])
        assert d==1 and N==0 and c+f==1 and l==0
    # Omitting g=1 when t=1 would admit d=0.
    assert 0-0+1-1==0
    return rows
def check():
    rng=Random(5701);ct=Counter();extra=None
    for r,d in product(range(1,7),range(2,11)):
        if d<=r:continue
        b=2*r;e=b+d;S=e+d
        for x in sorted({1,d,r+d-1}):
            u=S+x
            for inc in sorted({-x,-1,0,r-1,r,r+1,b}):
                p=3*u+inc;h=min(p,3*u)
                n=p+S+1
                E=mask(n,[h]+[t for t in range(h,n) if rng.randrange(6)==0])
                U=plus(mask(n,[0,u,2*u]),E)
                P=mask(n,[0,e,S]);R=mask(n,[0,S,2*S])
                Z=[rng.randrange(2) for _ in range(n)]
                Z[0]=1
                F=mul(P,mul(P,Z));G=mul(R,Z)
                L=div(G,U);EL=mul(E,L);EZ=mul(E,Z);Y=div(div(F,U),U)
                if 2*x>=d:ct['beyond_third_range']+=1
                assert S+2*e+2*x==2*u+b<min(p,3*u)
                assert p-e<h and p-S<h
                for k in (0,d-r):
                    N=p-d+k;A=N+S;y=N-3*u
                    assert y<=r and A-b-u<h and N-b<h
                    assert A-h<min(2*S,h) and A-3*u<h
                    assert N-u<h and N-h<S
                    eq=G[A]-G[A-u]+coeff(L,A-3*u)+coeff(EL,A-u)-EL[A]
                    assert L[A]==eq
                    assert L[N]==G[N]-G[N-u]+coeff(Z,y)-EZ[N]
                    assert Y[N-u]==F[N-u]-2*F[N-2*u]+coeff(F,y)
                    assert Y[N-2*u]==F[N-2*u]-2*coeff(F,y)
                    if y>=0:
                        assert x+y<S
                        if x<=y:assert 2*x+y<S
                        ct['nonnegative_y']+=1
                    ct['two_rows']+=1
                    if extra is None and L[A]!=G[A]-G[A-u]+coeff(L,A-3*u) and y>=0:
                        extra=dict(r=r,d=d,x=x,p=p,A=A,E=[i for i,z in enumerate(E) if z],
                                   Z=[i for i,z in enumerate(Z) if z],actual=L[A],naive=G[A]-G[A-u]+coeff(L,A-3*u))
    assert extra is not None
    return dict(truth=truth(),indices=dict(ct),drop_E_formal=extra)
if __name__=='__main__':
    print(json.dumps(check(),indent=2,sort_keys=True))
