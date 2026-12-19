"""R54 review. Exact local models only. No third-party modules."""
from collections import Counter
from itertools import product
if not __debug__:raise RuntimeError('keep assertions enabled')

def rec(n,ones,terms):
    a=list(ones)
    for j in range(n+1):
        a[j]-=sum(a[j-t] for t in terms if t<=j)
    return a
def mul(n,z,terms):
    return [sum(z[j-t] for t in terms if t<=j) for j in range(n+1)]
def eval_slots(S,b,q,eps,x,labels):
    e=S-(S-b)//2
    P=(0,e,S);R=(0,S,2*S)
    u=(1+eps)*S+x;T=(S,u) if eps else (u,)
    z=[int(i in labels) for i in range(q+1)]
    L=rec(q,mul(q,z,R),T)
    H=rec(q,mul(q,z,P),T)
    Y=rec(q,mul(q,H,P),T)
    return L,H,Y
def paired():
    counts=Counter()
    # Arbitrary local data satisfying only the read-off requirements.
    for r,d in product(range(1,8),range(1,10)):
        b=2*r;e=b+d;S=e+d
        for k in sorted({0,d-1,d,2*d-1}):
            j=b+k
            for x in sorted({1,k+1,j,j+1,S,S+2}):
                for low,high,z2 in product(range(2),repeat=3):
                    z={k}|({j} if low else set())|({2*S+j} if high else set())|({2*S+k} if z2 else set())
                    if k-x in z or k+d in z or k+e in z:continue
                    if high and j-x in z:continue
                    L,H,Y=eval_slots(S,b,2*S+j,1,x,z)
                    assert L[2*S+k]==1+z2
                    assert Y[S+j]==1+int(S+j in z)
                    assert L[2*S+j]==high+low-int(j-x in z)
                    if L[2*S+j]>=L[2*S+k]:
                        assert high+low>=1+z2 and j-x not in z
                        counts['both' if high+low==2 else 'one']+=1
                    else:counts['negative W']+=1
    assert min(counts.values()) and len(counts)==3
    print('S-unit implication, retained and rejected (local only)',dict(counts))

def gap():
    # t<x or x<=t. A unit at 3S+t must make L nonnegative.
    masks=[]
    for zt,zSt,zprev in product(range(2),repeat=3):
        Wupper=zSt-zt-1+zprev
        if Wupper<0:continue
        masks.append((zSt+zprev<=1,zprev<=zt,zSt==0))
    assert not any(all(v) for v in masks)
    print('v<3S+b before, after, delete 1 condition',len(masks),0,
        [sum(all(v[:i]+v[i+1:]) for v in masks) for i in range(3)])
    # Exact coefficient test in basis (1,h). 0,1,h,a, no irrational products.
    four=((0,0),(1,0),(0,1),(1,-1))
    options=set()
    for target,s,integers,n_a in product((0,1),four,(0,1),range(4)):
        val=(target-integers-n_a-s[0],n_a-s[1])
        if min(1000*val[0]+e*val[1] for e in (317,318))<0:continue
        options.add(val)
    assert options==set(four)
    # Every later column either contributes an integer or h. Since 4h>1
    # only <=3 contributions of h can be used even with all other slots empty.
    remain=[]
    for p,n_a,ints,n_h in product(options,range(4),range(2),range(4)):
        if (p[0]+n_a+ints,p[1]-n_a+n_h+2)==(1,0):remain.append(p)
    assert not remain
    print('v=u+S+d four values, completions',len(options),len(remain))
    c=Counter()
    for r,d in product(range(1,21),repeat=2):
        b=2*r;S=b+2*d
        for x in {1,5,6,b,S-1,S,S+1,3*S}:
            u=2*S+x;q=2*u+b+min(d,x);v=u+S+d
            assert v+d<q and u+d-S+d<u and S+2*d<u
            assert v-u==S+d and v-S==u+d
            c['upper']+=1
            for t in range(b):
                v=3*S+t
                if v<=u:continue
                assert 2*S<v-b<3*S and v<4*S
                assert v-u==S+t-x
                N=v
                # UL=RZ at v and v-b, on two different sparse formal inputs.
                for z in ({0,x,S+t},{0,x,t,t-x}):
                    R=[int(i in z) for i in range(N+1)]
                    L=rec(N,mul(N,R,(0,S,2*S)),(S,u,v))
                    assert L[v]==int(v in z)+int(S+t in z)-int(t in z)-int(v-u in z)-1+int(t-x in z and t>=x)
                    c['lower']+=1
    print('Gap indices and literal division checks',dict(c))

def cross():
    c=Counter()
    for r,d in product(range(1,16),repeat=2):
        b=2*r;e=b+d;S=e+d
        for k in {0,1,d-1,d,2*d-1}:
            for x in {1,4,5,6,r-d,k+r-d,k+r-d+1}:
                if x<=0:continue
                for eps in range(2):
                    C=(1+eps)*S;u=C+x;t=k+r-d-x
                    assert C+b+k+r-u==e+t and k+r-d<r+d
                    if t<0:continue
                    assert t<S and e+t<2*S and t-d-x<e
                    # Inspect the exact a-coordinate from the chosen unit.
                    Z={t,0,k}
                    if any(j+v in Z for j in Z for v in (d,e,S)):continue
                    if not eps and t-d-x in Z:continue
                    _,H,_=eval_slots(S,b,e+t,eps,x,Z)
                    assert H[e+t]==1
                    c['cross high '+str(eps)]+=1
                    if e+t>=u:c['correction in range']+=1
    print('Cross-position forbidden cells',dict(c))

def wrap():
    c=Counter()
    for r,d in product(range(1,24),range(1,20)):
        b=2*r;e=b+d;S=e+d
        for x in {1,4,5,6,7,r,2*r,S-1,S+1}:
            holes={w%x for w in (d,e,r,r+d,S-r,b)}
            if 0 in holes:continue
            if x==4 or x==5:
                assert (r-d)%x==0
                if x==5:assert (S+r)%x==0
                if x==4 and d>r:assert 3*r+d<S and (3*r+d)%4==0
            for eps in (0,1):
                if eps and (2*d%x==0 or S%x==0):continue
                if not eps and r==d:continue
                if r>d and (r-d)%x==0:continue
                if not eps and d>r and x==4:continue
                if (S+r)%x==0 and (eps or d>=r):continue
                assert x>=6
                c['passes residue tests '+str(eps)]+=1
    # Negative control for recurrence: an occupied lower predecessor Z_(j-S)
    # can entirely replace Z_j when its exclusion is removed.
    for r,d in product(range(1,12),range(1,11)):
        b=2*r;e=b+d;S=e+d
        for x in {1,r,5,6,S-1,S}:
            for j in sorted({S,S+r-1,S+r}):
                t=j-x
                if t<0 or j-S==t or t==j-S-x:continue
                for eps in (0,1):
                    C=(1+eps)*S;u=C+x
                    for jbit in (0,1):
                        z={t}|({j} if jbit else set())
                        L,H,Y=eval_slots(S,b,C+j,eps,x,z)
                        if eps:
                            assert j+C<3*S+b and j+C-b<3*S
                            assert Y[t]>=1 and L[C+j]==jbit-1
                        else:
                            assert t<2*S and S+j<3*u and L[t]==1
                            assert L[C+j]==jbit-1
                        c['wrap rows '+str(eps)]+=1
                    if not eps:
                        L,H,Y=eval_slots(S,b,C+j,eps,x,{t,j-S})
                        assert L[C+j]==0
                        c['drop residue']+=1
    print('Residue and crossing-S row checks',dict(c))
paired()
gap()
cross()
wrap()
