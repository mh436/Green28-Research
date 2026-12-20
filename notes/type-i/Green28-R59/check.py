"""R59. Integer bounds, direct norm division, and two independent finite checks.
No search over original spacings or actual dice, no external libraries or files.
"""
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

def first_collision(z,w):
    return next(([j,j-c,c] for j in sorted(z) for c in w if j-c in z),None)

def finite(gmax):
    stats=Counter(); leftover=[]; by_d=[]; survivors=[]; domain=set()
    for d in range(1,gmax-1):
        n=good=0
        for r in range(1,d):
            b=2*r;e=b+d;S=e+d;lam=d-r
            for x in range(max(6,r+d+1),r+d+gmax//2+1):
                n+=1
                u=S+x
                if x<S and 2*x-S+min(d,S-x)>gmax:
                    stats['interval']+=1
                    continue
                good+=1
                domain.add((r,d,x))
                a={i*lam for i in range((d+lam-1)//lam+1)}
                z=a|{i+x for i in a if i+x<S}
                # Independent closure by saturation. Nothing shifted by x is below d.
                z2={0}
                while True:
                    base=z2|{i+x for i in z2 if i+x<S}|{i+lam for i in z2 if i<d}
                    if base==z2:break
                    z2=base
                assert z==z2 and max(z)<S
                w=[d,e,S,r,r+d,S-r,u]
                if first_collision(z,w):
                    stats['prefix']+=1
                    continue
                last=first_collision(z|{2*e},w)
                if last:
                    assert last[0]==2*e
                    stats['high_zero']+=1
                    leftover.append([r,d,x,*last])
                else:
                    survivors.append([r,d,x,sorted(z|{2*e})])
        by_d.append([d,n,good])
    # Independent cover by g=p-4S, r,d,x. Do not assume d>r before applying compensation.
    scanned=set()
    for g in range(gmax+1):
        for d in range(1,gmax+1):
            for r in range(1,gmax+1):
                S=2*(r+d)
                for x in range(6,(S+g)//2+1):
                    if 2*x<=S or d==r:continue
                    u=S+x;p=4*S+g
                    assert p<6*u+1-S-2*d
                    assert p<3*u+min(2*u,u+3*S)-S-2*d
                    if d<=r or g<d+2:continue
                    if x<S and p<2*u+S+min(d,S-x):continue
                    scanned.add((r,d,x))
    assert scanned==domain
    return dict(by_d=by_d,first_exclusion=dict(stats),last_pairs=leftover,unresolved=survivors)
def endpoint(data):
    result=[]
    for r,d,x,marks in data["unresolved"]:
        e=2*r+d; S=e+d; u=S+x; p=4*S+12
        m=p-e; n=p-d; eta=n-2*u; theta=p-2*u-S
        assert p<3*u and 0<=theta<=d and eta<=S
        assert S//2<x<S and 0<=m-2*u<S
        assert 2*e in marks and 2*(d-r) in marks
        # The two short witnesses are from different compulsory marks.
        z=set(marks)|{2*e+j for j in marks if j<2*d}|{m}
        assert not first_collision(z,[d,e,S,r,r+d,S-r,u])
        slots=[]
        for l in (m-u,m-u-S,m-u-2*S):
            w=next((j for j in sorted(z) if abs(j-l) in (u,r,d,r+d)),None)
            assert w is not None and l>=0
            slots.append([l,w,abs(l-w)])
        if eta==S:
            assert n-u-2*S==x and n-u-S==u and x in z
            assert all(k-2*2!=0 for k in (2,3))
        result.append(dict(params=[r,d,x,p,u,theta],eta=eta,S=S,exclusions=slots))
    return result
def signs():
    # Simultaneous saturation. Do not presume a unit at 2u.
    triples=[[m,f,g] for m,f,g in product((0,1),repeat=3) if 1>=4-m-f-g]
    assert triples==[[1,1,1]]
    assert all(n-2*a!=0 for n in (1,2,3) for a in (0,2))
    # If the prefix constraint is dropped the missing slot can fill a+h=1.
    extras=[(i,j) for i in range(2) for j in (-1,0,1) if (i,j+1)==(1,0)]
    assert extras==[(1,-1)]
    return dict(losses=triples,formal_without_prefix=dict(coeff_1_a=extras,slot="B_(p+theta)"))
def bounds():
    c=Counter()
    for r in range(1,15):
        for d in range(r+1,29):
            b=2*r;e=b+d;S=e+d
            for x in range(1,S//2):
                u=S+x
                for t in range(x):
                    J=2*e+x+t
                    assert J-x<2*S and J-x-u==b+t-x<e
                    assert S+J<2*u+b and 2*S+x+t<2*u
                    assert S+t<u and x+t<S
                    y=S+t-x
                    assert 0<=y<S and u+y+x==2*S+x+t
                    c["fold"]+=1
                for N in (3*u+S-1-r,3*u+S-1-d):
                    assert N-3*u<S and N-u<3*u and N+S-3*u<2*u
                    if N-3*u+x>=S:c["past_prefix"]+=1
            for x in range(S//2+1,S):
                u=S+x
                for th in range(min(d,S-x)):
                    p=2*u+S+th
                    n=p-d;m=p-e;eta=e+th
                    k=x+d+th; N=p-r;nu=N-2*u
                    assert p<3*u and e-x<r<d
                    assert n-u==2*e+k and m-u==S+k and eta<S
                    assert n-u<2*u and d+th<S and k-S<d
                    assert N-S-u-k==r+d and nu<u
                    assert nu-S==th-r and th-r+x<S and k-(th-r+x)==r+d
                    assert p+e+k==2*p-S-u and p-S-2*u==th
                    assert x+th<S and p-S<3*u
                    c["large"]+=1
                    if th>=r:c["theta_at_least_r"]+=1
                    if k>=S:c["k_at_least_S"]+=1
    return dict(c)
def norm():
    # Independent C*Nminus/Nplus, coefficients through 4p-1. Only C[0:p]=UZ[0:p].
    rng=Random(5904);c=Counter()
    for r,d in product(range(1,4),range(2,6)):
        if d<=r:continue
        b=2*r;e=b+d;S=e+d
        for x in (1,S//2-1,S//2+1,S-1):
            u=S+x;p=2*u+S
            n=4*p
            P=mask(n,[0,e,S]);Q=mask(n,[0,d,S])
            def shift(v,m):return [0]*m+v[:len(v)-m]
            for t in (2*u,2*u+1):
                U=mask(n,[0,u,t,p+1]); Z=[rng.randrange(2) for _ in range(n)]
                UZ=mul(U,Z);C=UZ[:p]+[rng.randrange(2) for _ in range(n-p)]
                U3=mul(U,mul(U,U))
                def N(V):
                    return plus(U3,mul(plus(U,V),mul(V,V)))
                F=mul(P,P);Q2=mul(Q,Q)
                G=mask(n,[0,S,2*S])
                H=sub(F,shift(Q2,b));assert H==sub(G,shift(G,b))
                norm_diff=sub(C,div(mul(C,N(shift(Q,p+r))),N(shift(P,p))))
                assert not any(norm_diff[:2*p])
                D=norm_diff[2*p:]+[0]*(2*p)
                assert D[:p]==div(mul(H,Z),U)[:p]
                left=mul(U,D)
                right=plus(mul(H,Z),div(plus(mul(H,sub(C,UZ)),
                    shift(mul(sub(mul(F,P),shift(mul(Q2,Q),3*r)),Z),p)),U))
                assert left[p:2*p]==right[p:2*p]
                c["truncations"]+=1;c["checked_differences"]+=2*p
    return dict(c)
if __name__=="__main__":
    a=finite(11); b=finite(12)
    assert not a["unresolved"] and len(a["last_pairs"])==7
    assert len(b["unresolved"])==2
    print(json.dumps(dict(g_le_11=a,g_le_12=b,extra_rows=endpoint(b),bounds=bounds(),
                    scalar=signs(),norm=norm()),sort_keys=True,indent=2))
