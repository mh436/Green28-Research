"""Additional R54 audit. Small finite modular proofs and independent local checks.
Python 3.10+, standard library. No whole-die feasibility assumptions in the samples.
"""
from collections import Counter
from itertools import product
from math import gcd
if not __debug__:raise RuntimeError('keep assertions enabled')

# x|F(r,d) iff h|F(r/g,d/g) for a homogeneous integer linear form F,
# where g=gcd(r,d,x) and h=x/g. No rescaling of arbitrary coefficients.
def modtests():
    raw12=[]
    for h in range(1,15):
        small=[]; plus=[]; plus2=[]; narrow=[]; new=[]
        for r,d in product(range(h),repeat=2):
            b=2*r; S=b+2*d; e=b+d; t=d-r
            no={j%h for j in (d,e,r,r+d,S-r,S+r)}
            if (0 not in no and b%h!=0 and 2*d%h and S%h):
                plus.append((r,d))
                if (S+b)%h or b%h not in no:plus2.append((r,d))
            if any(j%h==0 for j in (r,d,r+d,S-r,e,b)):continue
            small.append((r,d))
            if 0 in no or t%h in no or (2*t)%h in no: continue
            if any(j%h==0 for j in (t,2*d,3*r+d,4*r)):continue
            narrow.append((r,d))
            if (2*d-r)%h and S%h:
                new.append((r,d))
        if h<4:assert not small
        if h in (4,5):assert all(r==d and gcd(r,h)==1 for r,d in small)
        if h==6:assert plus==[(1,1),(5,5)]
        if h<=6:assert not plus2
        if h<11:assert not narrow
        if h in (11,13):assert narrow==[(r,d) for r in range(1,h) for d in range(1,h) if (r-2*d)%h==0]
        if h<=13 and h!=12:assert not new
        if h==12:raw12=new
        if h>=6:
            print(f'mod {h:2}: S-branch {len(plus):3} -> {len(plus2):3}, narrow {len(narrow):3} -> {len(new):3}')
    assert len(raw12)==4 and all(gcd(r,12)==1 and d in (5*r%12,7*r%12) for r,d in raw12)
    assert raw12==[(1,7),(5,11),(7,1),(11,5)]
    for r,d in raw12:
        b=2*r; S=b+2*d; t=d-r
        assert 2*t%12==0 and (d-7*r)%12==0
        ban={a%12 for a in (d,r,r+d,S-r,S+r,b+d,2*d,3*r+d,t-d,0,t)}
        assert set(range(12))-ban=={S%12}
        assert len(ban | {S%12})==12
    print('literal x=12 after shifted count: all 4 pairs have 0 possible residues for eta')
    assert len(new)==24 and sum((d-5*r)%14!=0 for r,d in new)==18
    # This example passes the earlier test and fails section 4.
    r,d,x,eta=1,19,14,14
    b=2*r; e=b+d; S=e+d; t=d-r; u=S+x; p=2*u+d+eta
    assert (r%x,d%x) in new and d>5*r and x<d and p<2*u+S
    assert eta>=max(x,min(b+2*x,3*b)) and all((r-i*t)%x for i in range((d+t-1)//t+1))
    j=d-5*r
    assert j%x==0 and b+j<d and (2*e+j,2*t)==(56,36) and 2*e+j-2*t==r+d
    print('x=14 section 4: 24 -> 18 pairs; earlier example excluded at 56,36:',(r,d,x,eta,p))
    # Illustrative bounds for the review.
    r,d=5,1
    b=2*r;e=b+d;S=e+d
    step=lambda eps,L:next(x for x in range(L,50) if all(j%x for j in [b,d,e,r,r+d,S-r]+([2*d,S] if eps else [])))
    assert step(0,4)==4 and step(0,6)==8 and step(1,5)==8 and step(1,10)==13
    u=S+8
    assert 3*u+min(2*u,u+3*S)-S-d==87 and 2*(2*S+13)+r+d==80

# Literal index checks for the shifted equality and for the inequalities
# defining the two count regimes. These loops do not replace the proof.
def indices():
    c=Counter()
    for r in range(1,29):
        for d in range(r+1,65):
            b=2*r; S=b+2*d; e=b+d; t=d-r
            assert 0<t<2*d-r<S and (2*d-r)-t==d
            for x in range(1,d+1):
                u=S+x
                for eta in {x,e-1,d+x-1,d+x,b+2*x,3*b}:
                    if not x<=eta<e:continue
                    p=2*u+d+eta; N=p-r; M=N-b; nu=eta+t
                    assert 2*u<=N<p<3*u and nu<S and N-2*u==nu
                    assert M-u==S+(x+nu-b)
                    if eta<d+x:
                        assert 0<=eta-x<d and eta-x+t<S and eta+t<S
                    else:
                        assert x<b and x+nu-b<S and M-u<2*S # nonnegativity needs L[M-u]>0, not just indices
                    c['shifted indices']+=1
                    if eta>=d+x:
                        assert p>3*S-b and x<b and nu<S
                        if x+nu-b>=2*d:
                            assert r<x<b and x+eta>=d+3*r
                        c['shifted threshold']+=1
                if (d-5*r)%x==0:
                    if d<=5*r:
                        assert 2*t<=3*r+d<S and (3*r+d-2*t)%x==0
                    else:
                        j=d-5*r
                        assert j%x==0 and b+j<d and 2*e+j-2*t==r+d
                        assert S+2*e+j<2*S+d and 2*e+j<2*S
                    c['d-5r indices']+=1
                # Check the extra high chain on the least p allowed in
                # the non-head case, where propagation actually matters.
                if d+x<e:
                    p=2*u+2*d+x
                    for h in range(2*t-x,-1,-x):
                        j=2*e+h+x
                        assert 2*e<j<=2*S-b<2*S
                        assert j-S==b+h+x<=2*d and (2*d-(j-S))%x==0
                        assert j-x<2*S and j+S<min(p,3*u)
                        assert j+S==u+j-x
                        c['continuation indices']+=1
    for S in range(4,60,2):
        for d in range(1,S//2):
            b=S-2*d
            for x in (1,6,11,S,2*S,2*S+1):
                u=S+x
                for k in set((0,d-1,2*d-1)):
                    assert 6*u+1-S-k>2*u+S
                    for v in {u+1,2*u-1,2*u,u+3*S}:
                        if k<d:
                            assert 3*u+v-S-d-k>u+v-S
                            assert 3*u+min(2*u,u+3*S)-S-d-k>max(2*u+S,2*S+b//2)
                        if v<2*u:
                            w=u+v-S
                            assert w<3*u and w-2*u==v-u-S and w<u+v
                        c['count inequalities']+=1
    print(dict(c))

# Compute a coefficient of (H*K + cubes*Z)/U by enumerating ordered
# pairs and triples, directly in Z. A shifted row uses at most one u.
def cubic():
    c=Counter()
    def cv(P,m,Z,k):
        return sum(k-sum(j) in Z for j in product(P,repeat=m))
    for r,d in product(range(1,7),range(1,11)):
        if d==r:continue
        b=2*r; e=b+d; S=e+d; t=d-r
        P=(0,e,S); Q=(0,d,S)
        for x in sorted({3,6,11,12,S+2}):
            u=S+x
            for k in range(2*d):
                J=2*e+k; M=e+S+k
                for low in (0,1):
                    for extra in {-1,k+t,k+t-x,k+2*d,k+r+3*d,k-b,k-b-x,k-t}:
                        z={0,k,b+k if low else J}
                        if extra>=0:z.add(extra)
                        z.update(j for a in list(z) for j in range(a+x,S,x))
                        if k-x in z or b+k-x in z:continue
                        if any(i-j in (r,d,e,S,r+d,S-r,S+r,u) for i in z for j in z):continue
                        if not low and k<d and S+d+k in z:continue
                        zbit=lambda j:int(j in z)
                        PZ={i+j for i in z for j in P}
                        # s<2S. An occupied same-direction signal, current or delayed,
                        # has a nonzero contribution before filling.
                        K={i for i in range(2*S) if i in PZ or i-u in PZ}
                        def term(i):
                            return cv(P,2,K,i)-cv(Q,2,K,i-b)+cv(P,3,z,i)-cv(Q,3,z,i-3*r)
                        def delta(i):return term(i)-term(i-u)
                        assert delta(J)==3+3*low-zbit(k-t)
                        if low:assert delta(J)==6
                        c['J']+=1
                        if not low and k<d:
                            a=delta(M)
                            assert a==7-zbit(k+2*d)-zbit(k+r+3*d)-3*zbit(k+t)+zbit(k+t-x)
                            c['M'+str(a)]+=1
    assert all(c['M'+str(a)]>0 for a in range(4,8))
    print('ordered pair/triple local samples (repetition allowed)',dict(c))
# Exhaust local bits used at the second head and at the propagated
# endpoint. These are relaxed consistency checks, not actual dice.
def second_head():
    c=Counter()
    # RZ_N is at most 1, and L_zeta=1. All 3 L arguments before p.
    for Rn,Ln,Lnu,Lm,Lmu in product(range(2),range(3),range(3),range(3),range(3)):
        if Ln+Lnu+1!=Rn or Ln<Lm or Lm+Lmu<1:continue
        assert Ln==Lnu==Lm==0 and Lmu>=1 and Lnu-Lmu<0
        c['N rows']+=1
    for zw,prev,zb,zhigh in product(range(2),repeat=4):
        if zw-prev<1 or zhigh or zb+zhigh!=0:continue
        assert zw and not prev and zb+zhigh!=1
        c['w+b<S contradiction']+=1
    # At S+j, Z_(S+j)=0 and L_(j-x)=1. Bounds for every other
    # contribution combined. Dropping Z_(j-S)=0 can let Z_j=0.
    for z,earlier,left in product(range(2),range(2),range(3)):
        if 1+left!=z+earlier:continue
        if earlier==0:
            assert z and not left
            c['continuation forced']+=1
        elif not z:c['drop lower hole']+=1
    for r,d in product(range(1,18),range(1,39)):
        if d<=r:continue
        b=2*r;e=b+d;S=e+d
        for x in {1,2,7,12,14,d-1}:
            if x>=d:continue
            u=S+x
            # Only this selection of positions for the Z-mask. The
            # additional positive U shifts are >=2u and hence invisible.
            for high,prev in product(range(2),repeat=2):
                z={0}|({2*S-b} if high else set())|({S-x} if prev else set())
                if 2*d in z:continue  # already excluded by the lambda unit
                if any(y-m in (e,d,S,u) for y in z for m in z):continue
                L=[]
                for j in range(2*S+1):
                    L.append(sum(j-i in z for i in [0,S,2*S])-(L[j-u] if j>=u else 0))
                assert L[2*S-b]==high and L[2*S]==1-prev
                if prev:
                    # The u-row is nonempty. The high slot forces W<0.
                    assert L[2*S]-L[2*S-b]==-high
                    c['endpoint W negative' if high else 'drop high slot']+=1
    assert len(c)==6
    print('second head and controls',dict(c))

if __name__=='__main__':
    modtests();indices();cubic();second_head()
