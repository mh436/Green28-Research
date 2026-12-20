"""Exact R58 checks. The inputs to series identities can be arbitrary masks."""
from itertools import product
from random import Random
from collections import Counter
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

def first_negative():
    # Local relaxation at j=3u+z. Enumerate the six weights in F_z.
    # Order: z, z-e, z-S, z-2e, z-S-e, z-2S. Last slot forced absent.
    hits=[]; naive=[]
    for a,c,t,f,g in product(range(2),repeat=5):
        F=a+2*c+2*t+f+2*g
        if 3*F>3:continue
        G=a+t
        # no conflict before W_z is applied
        if f:naive.append([a,c,t,f,g])
        if G<f:continue
        for gu in range(3):
            if gu>3*F or (a and gu>1):continue
            hits.append([F,G,gu])
            assert G-gu>=0
    assert naive==[[0,0,0,1,0]]
    return dict(feasible_local_F_G_upper=hits,without_W_z=naive)

def main():
    stats=Counter(); rng=Random(5801)
    for r,d in product(range(1,7),range(1,10)):
        b=2*r; e=b+d; S=e+d
        for x in sorted({1,max(1,S//2-1),min(2*d,S//2-1)}):
            u=S+x; bound=4*S+2*x+min(x,r)
            assert bound<=3*u+S<4*u
            assert bound<6*u+1-S-x
            if x>=2*d:
                assert r>d and bound<=5*u-S-d
            n=4*u+1
            Z=[rng.randrange(2) for _ in range(n)]
            E=mask(n,[3*u]+[j for j in range(3*u,n) if rng.randrange(6)==0])
            U=plus(mask(n,[0,u,2*u]),E)
            P=mask(n,[0,e,S]);R=mask(n,[0,S,2*S])
            G=mul(R,Z);F=mul(P,mul(P,Z));EG=mul(E,G)
            L=div(G,U);Y=div(div(F,U),U)
            for j in range(3*u,4*u):
                z=j-3*u
                assert L[j]==G[j]-G[j-u]+G[z]-EG[j]
                assert Y[j-2*u]==F[j-2*u]-2*F[z]
                assert Y[j-u]==F[j-u]-2*F[j-2*u]+F[z]
                stats['series_indices']+=1
                if z>=S:stats['z_at_least_S']+=1
                if z>=2*e:stats['z_at_least_2e']+=1
            if d<=r:continue
            for p in sorted({2*u+S,3*u,4*S,bound-1}):
                for N in [p-d,p-r]:
                    A=N+S; y=N-3*u
                    assert y+x<S and A-p<S and A-u<p and A-3*u<p
                    assert p-S<3*u and N<p and N-2*u>=0
                    stats['paired_indices']+=1
                    if y>=e:stats['even_nonzero_possible']+=1
    # Two minimal formal controls, neither prescribed to be a factorization.
    S=8; u=10; n=4*u+1
    E=mask(n,[3*u]); U=plus(mask(n,[0,u,2*u]),E)
    Z=mask(n,[0]); G=mul(mask(n,[0,S,2*S]),Z)
    j=3*u+S
    assert mul(E,G)[j]==1 and mul(E,Z)[j]==0
    assert div(G,U)[j]==G[j]-G[j-u]+G[S]-1
    # At 4u the terms linear in E beyond -EG reappear, even for Z=1.
    wrong=G[4*u]-G[3*u]+G[u]-mul(E,G)[4*u]
    real=div(G,U)[4*u]
    assert real!=wrong
    return dict(formal_controls=dict(S=S,u=u,U=[0,u,2*u,3*u],Z=[0],
                EG_minus_EZ_at_3u_S=1,at_4u=[real,wrong]),
                scalar=first_negative(),counts=dict(stats))

if __name__=="__main__":print(json.dumps(main(),sort_keys=True,indent=2))
