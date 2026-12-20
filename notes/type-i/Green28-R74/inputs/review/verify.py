"""Read finite consequences of the hand proofs. No search for actual dice.
Mode 0 covers negative L, 1 covers a zero terminal with J<2S, 2 also allows J>=2S.
Keep z,w<2S in mode 0 even in the relaxed comparison. A second control drops it.
"""
from itertools import product
from fractions import Fraction as Q
from pathlib import Path
import json
from collections import Counter

def mark(bits):
    a,b,c,d,e,f=bits
    return (a+b+c,b+d+e,c+e+f),a+c+f

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))
def add(x,y):
    return tuple(a+b for a,b in zip(x,y))
def ok(x,y):return not any(i*j for i,j in zip(x,y))
def encode(x):return sum(i<<n for n,i in enumerate(x))
M={v:mark(v) for v in product(range(2),repeat=6) if max(mark(v)[0])<=1}
low=[v for v in M if not v[5]]
G={v:M[v][1] for v in M}
V={v:M[v][0] for v in M}
F={v:sum(V[v]) for v in M}

def source(mode,drop=False,relax2s=False):
    table=[]
    for w,P in product(M if relax2s else low,M):
        if mode and any(w[1:]):continue
        if (mode==1 and P[5]) or not ok(P,w) or F[P]!=2*F[w] or G[P]<G[w]:continue
        for z,J in product(M if relax2s else low,M):
            if mode and any(z[1:]):continue
            if (mode==1 and J[5]) or G[J]<G[z] or not ok(J,z) or not ok(J,w):continue
            FK=2*F[J]+2*F[w]-3*F[z]
            if not 0<=FK<=3:continue
            for K in M:
                if F[K]!=FK or not ok(K,J) or not ok(K,w) or not ok(K,P):continue
                Lk=G[K]-G[J]+G[z]-G[w]
                Lp=G[P]-G[w]
                if Lk<0:continue
                if not mode and (Lk+Lp<1 or not drop and ((F[z]==1 and not z[0]) or (F[w]==1 and not w[0]))):continue
                vec=add(sub(sub(V[K],V[w]),sub(V[J],V[z])),sub(V[P],V[w]))
                for Q in M:
                    if V[Q]!=vec or (G[Q]!=Lk+Lp if mode else G[Q]>=Lk+Lp) or not ok(Q,K) or not ok(Q,P):continue
                    table.append([list(map(encode,[z,w,J,P,K,Q])),Lk,Lp,G[Q]-Lk-Lp])
    return table
def bracket():
    l,h=Q(68232,10**5),Q(68233,10**5)
    assert l**3+l < 1 < h**3+h
    return l,h
L,H=bracket()
def frac_at(n,x):
    assert int((n*L)//1)==int((n*H)//1)
    return n*x-((n*L)//1)
def vertices(k):
    return [sum(frac_at(n,x) for n in k) for x in (L,H)]
def valid(c):
    lo,hi=sorted(vertices(c))
    assert hi<=1 or lo>1
    return hi<=1

def intervals():
    # Coarse bounds deliberately include superfluous possibilities -6 and -3.
    # The arguments of f are n=[a]c_t. The small slot is represented by n=1.
    C={7:[0],8:[0],6:[0,-1],5:[-1,0,1],4:[-1,0,1,2],3:list(range(-2,3)),
          2:list(range(-4,4)),1:list(range(-6,7))}
    far={1:[-1,1],2:[-1]}
    rows={}
    # R71 obtains heights 6, 5 from two actual rows (height 7 can contribute).
    for j in range(4,0,-1):
        tails=[()]
        for k in range(1,5):
            for row in product(far.get(j,[]),repeat=k):
                if valid(row):tails.append(row)
        assert all(len(c)<=3 for c in tails) # Four contributions already exceed 1
        entries=[]
        for x,y,v,w in product(C[j+1],C[j+2],tails,[0,1]):
            ns=(x,y,*v,w)
            if valid(ns):
                assert -sum(ns) in C[j]
                entries.append((-sum(ns),x,y,v,w))
        rows[j]=entries
    assert {x for n,x,y,v,w in rows[1] if n==6}=={-4}
    assert {(x,y) for n,x,y,v,w in rows[2] if n==-4}=={(2,2)}
    assert {(x,y) for n,x,y,v,w in rows[4] if n==2}=={(-1,-1)}
    possible12={1-ell-y for ell in (0,1) for y in (0,-1) if valid((-1,y,ell)) and 1-ell-y in C[5]}
    assert possible12=={0,1}
    possible11={n for n,x,y,v,w in rows[3] if x==2 and y in possible12}
    assert possible11=={-2}
    for x in (L,H):
        assert Q(497,1000)<4*x*x-2*x<1-2*x+2*x*x<Q(567,1000)
        assert 2*frac_at(-1,x)>Q(567,1000)
        assert all(frac_at(n,x)>=3*x-2 for n in C[1] if n!=0)
    allowed=[]
    for k in product(C[1],C[2],[0,-1,2]):
        low,high=sorted(vertices(k))
        if low>Q(567,1000) or high<Q(497,1000):continue
        allowed.append(k)
        for x in (L,H):
            # 1-2a^2-A is linear minus a quadratic. Bound the quadratic and
            # linear parts separately on the bracket.
            margin=sum(frac_at(n,x) for n in k)+2*x-4*L**2
            assert margin<3*L-2
            assert 2*x*(1-x)+sum(frac_at(n,x) for n in k)<1
    assert allowed==[(-4,-4,0),(6,3,2)]
    # Second row at R+u-v. All remaining terms except one are a or h.
    trial=[(n,x,y) for n,x,y in product(C[3],range(4),range(2))
           if vertices([-4,n]+[-1]*x+[1]*y)==[1,1]]
    assert not trial
    assert min(vertices([6,-2,-1]))>1
    return dict(bracket=[str(L),str(H)],coarse_root_tuples=list(allowed),
        extra_complements=trial,z12=sorted(possible12),z11=sorted(possible11),
        contradiction_in_second_case=[str(f) for f in vertices([6,-2,-1])])

def steps():
    bad=[]
    control=[]
    for i,j,k in product(M,repeat=3):
        if not i[0] or i[5] or not ok(i,j) or not ok(j,k):continue
        if G[j]!=G[i] or F[j]!=2*F[i] or G[k]:continue
        triple=list(map(encode,[i,j,k]))
        control.append(triple)
        if sub(V[j],V[i])==V[k]:bad.append(triple)
    assert control and not bad
    return dict(forbidden=bad,without_vector_equation=control)

def sweep(lim):
    count=Counter()
    for r,d in product(range(1,lim+1),repeat=2):
        b=2*r
        S=b+2*d
        e=b+d
        M0=e+S
        base=6*S+1 if d<=r+1 else 5*S+d+2
        assert 11*S//2+2*r+2>=base and 11*S+1>=base and 6*S+3>=base
        assert base>=(21*S+3)//4+3 and 2*base+r+S>=(47*S+3)//4+5
        assert base>=5*S+r+4 and 2*base+r+S>=11*S+3*r+8
        count['merged_sizes']+=1
        for x in range(1,S):
            u=x+S
            kappa=min(b,x)
            assert 6*u+1>=base and 6*u+1>5*u+b+1
            assert 4*u+kappa<=5*u
            count['spacings']+=1
            for t in range(kappa):
                s=4*u+t
                j=u+t-b
                J=u+t
                assert 0<=j<u and s-b<4*u and s-u-b<3*u
                assert J-x==S+t<u and J-2*x<S
                assert S+J<2*u and u+S+J<3*u and x+j==2*u+t-2*e
                # Review addendum. If the R65 and R71 fifth labels coincide:
                assert (6*u+kappa)+u-(3*u)==4*u+kappa
                delta=(4*u+kappa)-s
                assert delta>0 and 0<=t<b<e and 0<=j<u
                if kappa==x:
                    assert x-t==delta
                    count['equality_x']+=1
                else:
                    assert 0<=x+j==S+2*x+t-b==2*u+t-2*e
                    assert (x+b)-(x+t)==delta and s-u==3*u+t
                    count['equality_b']+=1
                    if J>=2*S:count['equality_b_above']+=1
                count['terminal_indices']+=1
                if J>=2*S:count['terminal_after_2S']+=1
            if 2*x<=S:continue
            cutoff=min(r,S-x)
            gap=min(x-S//2,d,b)
            assert gap>=1 and gap<=kappa and cutoff<=kappa
            assert e-x+gap<=cutoff and e-x+min(x-S//2,d)==cutoff
            assert 6*u+x-e==7*u-M0
            for y in range(max(0,e-x+gap)):
                p=7*u+y-M0
                assert p>=5*u+b+1 and p<6*u+gap
                assert y<r and x+y<S
                assert 2*u+x+y<3*u and M0+u<3*u
                assert p+M0-(4*u+y+1)<3*u
                count['extended_height_indices']+=1
                if x+y>e:count['above_e']+=1
                for k in (y,x+y):
                    I=2*e+k
                    assert I<2*u and I-2*S<b and I-3*r-u<0
                    assert k<S and 2*x+y<u
                    assert 4*u+(k!=y)*kappa>p+S+k-(3*u+y)
                    count['low_windows']+=1
    return dict(limit=lim,counts=dict(sorted(count.items())))

def report():
    v=source(0)
    assert v==[[[1,0,4,0,32,0],1,0,-1]]
    c=source(0,True)
    w=source(0,True,True)
    assert len(c)==3 and len(w)==4
    a,b=source(1),source(2)
    assert len(a)==3 and len(b)==4
    assert all(not (s[0][4]&8) for s in a)
    assert [s[0] for s in b if not s[0][0]]==[[0]*6]
    assert [s[0] for s in b if s not in a]==[[1,0,34,0,12,1]]
    force_2e=[s[0] for s in b if s[0][4]&8]
    after_diff=[s for s in force_2e if not s[5]&1]
    assert len(force_2e)==1 and not after_diff
    return dict(review_edge=dict(force_2e=force_2e,after_diff=after_diff),negative=v,zero_short=a,zero_all=b,drop_early=len(c),drop_early_and_2S=len(w),
                transfer=steps(),heights=intervals(),boundary=sweep(36),
                scope="Exact local comparisons and index identities. The unbounded conclusions require the written arguments.")

if __name__=='__main__':
    if not __debug__:raise SystemExit('Enable assertions')
    raw=json.dumps(report(),sort_keys=True,indent=2)+'\n'
    Path(__file__).with_suffix('.json').write_bytes(raw.encode('ascii'))
    print(raw,end='')
