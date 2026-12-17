"""R47. Exact checks of truncations, row rules and local words. No global enumeration."""
import json
import random
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run without -O. Assertions are the checks.")
O=(0,0,0)
I=(1,0,0)
def add(x,y):
    return tuple(i+j for i,j in zip(x,y))
def neg(x):
    return tuple(-i for i in x)
def ax(x):
    a,b,c=x
    return (c,a-c,b)
def sgn(x):
    a,b,c=x
    # determinant for multiplication in the integral basis 1,a,a^2
    det=a*((a-c)**2+b*(b-c))-c*(b*(a-c)+c*(b-c))+b*(b*b-c*(a-c))
    return (det>0)-(det<0)
def mul(x,y):
    n=len(x)
    out=[0]*n
    for i,t in enumerate(x):
        if t:
            for j,v in enumerate(y[:n-i]):
                out[i+j]+=t*v
    return out
def total(*terms):
    return list(map(sum,zip(*terms)))
def times(b,x):return [b*i for i in x]
def div(x,y):
    assert y[0]==1
    out=[]
    for j,b in enumerate(x):
        out.append(b-sum(out[j-i]*y[i] for i in range(1,j+1)))
    return out
def pol(n,ix):return [int(i in ix) for i in range(n+1)]
def shift(x,k):return ([0]*k+x)[:len(x)]
def norm(u,v):
    return total(mul(u,mul(u,u)),mul(total(u,v),mul(v,v)))
def side(n,u,v,units):
    assert 0 in u and not set(u).intersection(v) and 0 in units
    c=[]
    b=[]
    for j in range(n+1):
        w=O
        for i in u:
            if 0<i<=j:w=add(w,b[j-i])
        for i in v:
            if i<=j:w=add(w,ax(b[j-i]))
        if j in units: assert w==O
        bit=int(j in units or w!=O)
        c.append(bit)
        b.append(add(I,neg(w)) if bit else O)
    return c,b,norm(pol(n,u),pol(n,v))
def diag(n,u,v,other):
    d={}
    for i in sorted(set(u)|set(v)):
        if i>n: continue
        for j,y in enumerate(other[:n+1]):
            d[i-j]=add(d.get(i-j,O),y if i in u else ax(y))
    return {k:v for k,v in d.items() if sgn(add(v,neg(I)))>0}

def original(c,u,v):
    # Direct triangular division by u+a*v. Inputs need not be positive.
    b=[]
    assert u[0]==1 and v[0]==0
    for i,bit in enumerate(c):
        y=(bit,0,0)
        for k in range(1,i+1):
            f=b[i-k]
            g=ax(f)
            y=tuple(z-u[k]*x-v[k]*w for z,x,w in zip(y,f,g))
        b.append(y)
    return b

def fixture(n,l,r):
    c,b,f=side(n,*l)
    d,e,g=side(n,*r)
    assert original(c,pol(n,l[0]),pol(n,l[1]))==b
    assert original(d,pol(n,r[0]),pol(n,r[1]))==e
    h=div(mul(c,g),f)
    k=div(mul(d,f),g)
    assert mul(f,h)==mul(c,g) and mul(g,k)==mul(d,f)
    def violations(w):
        return [j for j,x in enumerate(w) if sgn(x)<0 or sgn(add(x,neg(I)))>0]
    crosses=[i for i in range(n+1) if diag(i,*l[:2],e) or diag(i,*r[:2],b)]
    return dict(depth=n,left_U_V_Z=l,right_U_V_Z=r,
        B_outside_unit_interval=[violations(b),violations(e)],
        first_cross_excess=next(iter(crosses),None),
        bad_flips=[[j,h[j],k[j]] for j in range(n+1) if not(0<=h[j]<=1 and 0<=k[j]<=1)],
        last_B=[b[-1],e[-1]])


from itertools import product
from math import gcd
from collections import Counter
A=ax(I)
H=add(I,neg(A))
G=(0,0,1)
def plus(*args):
    out=O
    for arg in args:out=add(out,arg)
    return out
def sub(x,y):return add(x,neg(y))
def repeat(n,x):return tuple(n*i for i in x)
def pos(t):return sgn(t)>0

def rows():
    early=(O,H,I)
    four=(*early,A)
    # Absorb any one older value, the bit and the light term.
    assert sgn(sub(A,repeat(2,H)))==1 and sgn(sub(A,repeat(3,H)))==-1
    rules=[]
    for old,light,unit,bit in product(four,range(2),range(2),range(2)):
        t=sub(repeat(bit,I),plus(old,repeat(light,A),repeat(unit,I)))
        if sgn(t)>=0:
            assert t in four
            if old==O:assert t in early
            rules.append([old,light,unit,bit,t])
    # q+t for the first two units. Even permitting several earlier h terms.
    pair=[]
    for c,j,n in product(four,range(2),range(4)):
        if plus(H,c,repeat(j,A),repeat(n,H))==I:
            pair.append([c,j,n])
    assert pair==[[O,1,0],[A,0,0]]
    # q+u+b-d and shifts, two h terms already present.
    assert not any(plus(cc,repeat(h+2,H),repeat(y,A))==I
                   for cc,h,y in product(four,range(4),range(2)))
    # q+t+b with t<u. Without the shifted diagonal one false residue survives.
    fail=[]
    for n in range(4):
        res=sub(A,repeat(n,H))
        if pos(res) and pos(sub(H,res)):fail.append([n,res])
    assert fail==[[2,(-2,3,0)]]
    # Two h terms can neither both be d-shifted (collision), nor include a
    # primary one (positive residue forbidden by the translated diagonal).
    allowed=[]
    for n,residue in fail:
        for sources in product(('primary','shifted'),repeat=n):
            if 'primary' in sources and pos(residue):continue
            if sources.count('shifted')>1:continue
            allowed.append(sources)
    assert not allowed
    # Full list of possible third contributors for the second band.
    ext=[]
    for a,c,n in product(four,four,range(4)):
        if plus(H,a,c,repeat(n,H))==I:ext.append([a,c,n])
    assert ext==[[O,A,0],[A,O,0]]
    assert all(plus(repeat(1+j,H),c)!=I for c in early for j in range(4))
    assert pos(sub(plus(H,G),repeat(2,H))) and pos(sub(A,H))
    return dict(pre_u_allowed=rules,first_band=pair,second_band=ext,
        false_residue_if_no_shift=fail,after_full_difference=allowed)

def identities():
    rng=random.Random(4717)
    results=Counter()
    for r in range(2,9):
        b=2*r
        for d in range(1,r):
            D=b-2*d;g=b+2*d;e=b+d
            n=4*b
            P=pol(n,[0,b,e]);Q=pol(n,[0,d,e])
            M=total(mul(P,P),times(-1,shift(mul(Q,Q),b)))
            T=pol(n,[0,b,2*b])
            assert M==total(T,times(-1,shift(T,g)))
            for w in range(1,b):
                # successor.md expansion, allowing v=u+b and extra signed data
                u=2*b+w
                for y in sorted({0,w,rng.randrange(w+1)}):
                    v=3*b+y
                    Z=[1]+[rng.randrange(-1,2) for i in range(n)]
                    X=[int(i in (u,v)) if i<=u else rng.randrange(-1,2) for i in range(n+1)]
                    X[v]=1
                    U=total(pol(n,[0,b]),X)
                    W=div(mul(M,Z),U)
                    R=mul(X,Z)
                    def read(L,j):return L[j] if j>=0 else 0
                    assert W[v]==Z[v]+Z[b+y]-Z[y]-Z[2*b-2*d+y]-read(Z,y-2*d)-R[v]+R[2*b+y]+R[2*b+y-2*d]
                    assert W[3*b+w]==Z[3*b+w]+Z[b+w]-Z[w]-Z[2*b-2*d+w]-read(Z,w-2*d)-R[3*b+w]+R[u]
                    for j in range(b):
                        assert W[2*b+j]==Z[2*b+j]+Z[j]-Z[D+j]-R[2*b+j]
                    results['successor']+=1
                    results['boundary_v_eq_u_plus_b']+=int(y==w)
                    results['chain']+=b
            # Check the boundary u=3b before imposing the unit gaps.
            Z=[1]+[rng.randrange(2) for _ in range(n)]
            W=div(mul(M,Z),pol(n,[0,b,3*b]))
            assert W[3*b]==Z[3*b]+Z[b]-2-Z[2*b-2*d]
            results['u_eq_3b']+=1
            # Extension to the right of b and the boundary where X enters.
            for i in range(b,b+d):
                Z=pol(n,[0,i])
                # At i=b keep Z[0]=1. For that signed control the unit gap fails.
                j=2*b+i
                short=Z[j]+Z[i]-Z[i-b]-Z[i+D]
                before=pol(n,[0,b,j+1])
                edge=pol(n,[0,b,j])
                assert div(mul(M,Z),before)[j]==short
                assert div(mul(M,Z),edge)[j]==short-1
                coord=div(mul(mul(Q,Q),Z),mul(before,before))
                assert coord[i]==1-2*Z[i-b]+Z[i-2*d]
                results['margin_and_first_X_correction']+=1
            # Direct binarity-free triangular division and full norm ratio.
            q=7*b+1;p=q-r;size=3*p-1
            Xs=[3*b+1,4*b+2]
            U=pol(size,[0,b,*Xs])
            for s,ls,ms,sign in [(p,[p,p+b,p+e],[q,q+d,q+e],-1),
                                (q,[q,q+d,q+e],[p,p+b,p+e],1)]:
                Z=[1]+[rng.randrange(-1,2) if i<s else 0 for i in range(1,size+1)]
                c=mul(U,Z)
                for j in range(s,size+1):c[j]=rng.randrange(2)
                L=pol(size,ls)
                B=original(c,U,L)
                F=div(mul(c,norm(U,pol(size,ms))),norm(U,L))
                W=div(mul(M+[0]*(size-n),Z),U)
                assert all(F[2*p+j]-c[2*p+j]==sign*W[j] for j in range(p))
                for j in range(b):
                    expected=Z[j]
                    if s==q:
                        if j>=d:expected+=2*Z[j-d]
                        if j>=2*d:expected+=Z[j-2*d]
                        results['wrong_long_shortcut']+=int(expected!=Z[j])
                    assert B[2*s+j][2]==expected
                results['norm_sign_endpoints']+=1
                results['norm_rows']+=p
                results['quadratic_low']+=b
    return results

def ratios():
    log=Counter()
    for r in range(2,301):
        b=2*r
        for d in range(1,r):
            D=b-2*d
            bad={i for i in (d,r,r+d) if i%D==0}
            assert bool(bad)==((r-d)//gcd(r,d)<=2)
            log['ratios']+=1
            log['blocked']+=bool(bad)
            if bad:assert max(bad)<b
    return log

def words():
    U=[0,12,37,49]
    l=[U,[78,90,91],[0]]
    r=[U,[84,85,97],[0,10,20]]
    ok=fixture(120,l,r);bad=fixture(121,l,r)
    assert ok['first_cross_excess'] is None and bad['first_cross_excess']==121
    for w in (ok,bad):
        assert not w['bad_flips'] and w['B_outside_unit_interval']==[[],[]]
    B=side(121,*r)[1]
    assert (B[84],B[96],B[121])==(H,A,A)
    assert diag(121,*l[:2],B)[-84]==plus(I,A)
    # Actual long rows through q+u+b with both completions. The other
    # direction fails, so a consistent one-ended prefix does not suffice.
    q=160;u=56;v=68;b=16
    U=[0,b,u,v]
    vminus=[q,q+1,q+17];zminus=[0,4,14,18,24,28,39]
    n=q+u+b
    c,B,_=side(n,U,vminus,zminus)
    assert B==original(c,pol(n,U),pol(n,vminus))
    assert all(0<=sgn(x) and 0<=sgn(sub(I,x)) for x in B)
    ix=[0,b,2*b,u-2*b,v-2*b,u-b,v-b,u,v,u+b]
    chosen=[B[q+i] for i in ix]
    assert chosen==[H,A,H,H,H,O,A,O,O,O]
    excess=diag(n,U,[q-8,q+8,q+9],B)
    assert excess[-8]==plus(I,A)
    return dict(truncated=ok,next_coefficient=bad,one_end_only=dict(q=q,U=U,V=vminus,Z=zminus,
        depth=n,read_offsets=ix,values=chosen,opposite_V=[q-8,q+8,q+9],excess=excess))

if __name__=='__main__':
    record=dict(row_tests=rows(),identities=identities(),ratios=ratios(),local=words())
    binary=(json.dumps(record,sort_keys=True,indent=2)+'\n').encode()
    dest=Path(__file__).resolve().parent/'rows.json'
    if dest.exists():
        assert dest.read_bytes()==binary
        print('OK: exact match to rows.json')
    else:
        print(binary.decode(),end='')
