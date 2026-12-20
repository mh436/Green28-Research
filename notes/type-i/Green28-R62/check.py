"""R62: finite checks of local deductions. No search over actual dice."""
from collections import Counter
from itertools import product
from pathlib import Path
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

def five():
    # Each coordinate reads a disjoint subset of the six possible positions.
    words=[]
    for bit in product((0,1),repeat=6):
        a,b,c,d,e,f=bit
        T=(a+b+c,b+d+e,c+e+f)
        if max(T)<2:words.append((bit,T,sum(T),a+c+f))
    assert len(words)==14
    assert [(a,b) for a,b in product(range(4),repeat=2)
            if 0<=2*b-a<=3 and 0<=3*b-4*a<=3]==[(0,0),(0,1),(1,2)]
    # Use literal five-letter words; neither the last to first nor the
    # first to last comparison uses any state merging.
    count=Counter()
    def walk(mask,H,y,L):
        n=len(mask)
        if n==5:
            count["final_negative" if L[-1]<0 else "final_nonnegative"]+=1
            return
        for u,T,f,g in words:
            if any(any(a*b for a,b in zip(u,prior)) for prior in mask[-2:]):continue
            if n==0 and u[5]:continue
            if n==0 and f==1 and u[3]:continue
            h=tuple(t-sum(v[k] for v in H[-2:]) for k,t in enumerate(T))
            if any(T[k]+abs(h[k])+sum(abs(v[k]) for v in H[-2:])>2 for k in range(3)):continue
            yy=f-sum(a*b for a,b in zip((2,3,2,1),reversed(y)))
            l=g-sum(L[-2:])
            if n<4 and l<0:continue
            if n>=2 and yy:continue
            if n==4 and any(h):continue
            count['prefix_'+str(n)]+=1
            walk(mask+[u],H+[h],y+[yy],L+[l])
    walk([],[],[],[])
    assert not count['final_negative'] and count['final_nonnegative']
    return dict(count,final_negative=0)

def ladder():
    # A local inductive relaxation. Lower bounds on the predecessor
    # are used, so a descent that really occurs must pass this test.
    a=Counter()
    for prev in (-1,0):
        for z3,z1,z,h,g,H in product(range(2),repeat=6):
            if h*g:continue  # forbidden gap S
            l=z3+z1-z-h+g
            if h and l<prev:continue  # nonempty row
            if prev<0 and (z+H<1 or g or H*h):continue
            assert l>=-1
            if l<0:
                assert z and not g
                a['negative_from_'+str(prev)]+=1
            a['internal_transitions']+=1
        for z,g,H in product(range(2),repeat=3):
            if H or g>z:continue
            l=-1-z+g
            if l<prev:continue
            a['without_propagation']+=1
            if prev<0 and (z+H<1 or g):continue
            a['terminal']+=1
    assert not a['terminal'] and a['without_propagation']>0
    # Check the exact L expansion even for unconstrained masks. At 4S
    # the expression without the next term fails by +Z0.
    for r,d in product(range(1,6),range(1,7)):
        b=2*r;S=b+2*d
        for x in (1,S-1,S+1):
            u=2*S+x
            for t in sorted({b,S-1,S}):
                if u>=3*S+t:continue
                v=3*S+t
                n=4*S+1
                U=mask(n,[0,S,u,v])
                R=mask(n,[0,S,2*S])
                Z=mask(n,[0,x,S-1,S+1,2*S-1,3*S+2])
                L=div(mul(R,Z),U)
                def approx(i):
                    z=lambda k:coeff(Z,k)
                    return z(i)+z(i-2*S)-z(i-3*S)-z(i-u)-z(i-v)+z(i-S-u)+z(i-S-v)
                for i in range(4*S):
                    assert approx(i)==L[i]
                    a['series_terms']+=1
                assert L[4*S]-approx(4*S)==1
                a['four_S_guard']+=1
    return dict(a,terminal=0)

def cross():
    counts=Counter()
    for r,d in product(range(2,14),range(1,12)):
        b=2*r;e=b+d;S=e+d
        for x in range(2*d,S//2):
            u=S+x;J=2*e+x
            assert 2*S<=J<2*u and J-u==b and J-2*S==x-2*d
            assert J-3*r-u<0 and J-3*r<2*S
            # The low configuration Z0,Zx,Z2x,Z(b+x), with Zb=0.
            fixed=[0,x,2*x,b+x]
            forbidden={d,e,S,r,r+d,S-r,u}
            if any(i-j in forbidden for i in fixed for j in fixed):continue
            n=J+1; P=mask(n,[0,e,S]);Q=mask(n,[0,d,S])
            H=sub(mul(P,P),mul(mask(n,[b]),mul(Q,Q)))
            V=sub(mul(P,mul(P,P)),mul(mask(n,[3*r]),mul(Q,mul(Q,Q))))
            U=mask(n,[0,u]);Z=mask(n,fixed)
            K=mask(n,[0,x,b+x,S+x,J])
            a=mul(H,K);v=mul(V,Z)
            assert (a[J],div(a,U)[J],div(v,U)[J])==(0,1,6)
            counts['delta_seven']+=1
    assert counts['delta_seven']
    return counts

def large():
    counts=Counter()
    for r,d in product(range(1,13),range(2,20)):
        b=2*r;e=b+d;S=e+d
        for x in range(S//2+1,S):
            u=S+x
            for t in range(S-x+r):
                p=2*u+S+t
                assert p<3*u+r and t<e
                h=min(p,3*u)
                assert p<=h+b
                if d<=r:continue
                m=p-e;n=p-d;N=p-r;A=p+S+e
                eta=n-2*u;nu=N-2*u;k=d+x+t
                assert n<h and N<h and max(eta,nu)<u and m-2*u<S
                assert A-u-b<h and A-2*u<h and A-u-p==e-x<r
                assert n-u-2*S==t-d+x<S and t-r+x<S
                assert k-S<2*d and 2*e+k-S==n-u-S and m-u==k+S
                assert (N-S-u)-k==r+d and k-(t-r+x)==r+d
                assert p+e+k==2*p-S-u and 2*p-S-2*u==p+t
                assert N-2*S+p+r+S==2*p-S
                counts['indices']+=1
                if p>=3*u:counts['past_three_u']+=1
                if eta>=S:counts['eta_ge_S']+=1
                if x+t>=S:
                    j=x+t-S
                    assert 0<=j<r<d<x and S+d+j==k<u and S+e+j<2*S
                    counts['wrap']+=1
            assert x+(S-x+r)-r==S
            counts['strict_guard']+=1
    assert min(counts.values())>0
    return counts

def main():
    return dict(five=five(),ladder=ladder(),low=cross(),large=large())
if __name__=='__main__':print(json.dumps(main(),indent=2,sort_keys=True))
