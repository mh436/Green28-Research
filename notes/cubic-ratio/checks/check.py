"""Exact local checks for the joint review. No Lean, network, dependencies or search for a full die."""
from collections import Counter
from itertools import product
from math import gcd
from random import Random
import json
if not __debug__:
    raise RuntimeError('Enable assertions to run the checks.')
R=Random(431947)
C=Counter()
def bit(z,i):
    return z[i] if 0<=i<len(z) else 0
def mask(n,*idx):
    z=[0]*(n+1)
    for j in idx:
        if 0<=j<=n:z[j]=1
    return z
def index(x):
    return [(i,a) for i,a in enumerate(x) if a]
def product_to(a,b,n):
    h=[0]*(n+1)
    for i,w in index(a):
        for j in range(min(n-i+1,len(b))):
            h[i+j]+=w*b[j]
    return h
def divide(a,b):
    assert b[0]==1
    h=a[:]
    terms=index(b)[1:]
    for i in range(len(h)):
        h[i]-=sum(w*h[i-j] for j,w in terms if i>=j)
    return h
def sqratio(p,u,z,n):
    h=product_to(p,product_to(p,z,n),n)
    return divide(divide(h,u),u)
def arbitrary(n):
    return [R.randrange(2) for _ in range(n+1)]
def ratio_check():
    for r in range(2,301):
        for d in range(1,r):
            c=gcd(r,d)
            m,n=(r-d)//c,d//c
            b=2*r
            step=b-2*d
            original=all(i%step for i in (d,r,r+d))
            assert original==(m>=3)
            reached={0}
            t=0
            while t<b+2*d:
                t+=step
                reached.add(t)
            for t in [b+d,3*r+d]:
                assert (t in reached)==(t%step==0)
            C['ratios_tested']+=1
            if original:
                assert ((b+d) in reached)==(m==3 and n%2==0)
                assert ((3*r+d) in reached)==(m==4)
                C['new_ratio_hits_unreduced']+=int(b+d in reached or 3*r+d in reached)
                if c==1:
                    C['new_primitive_first']+=int(b+d in reached)
                    C['new_primitive_second']+=int(3*r+d in reached)
    # Two independent local arguments using the six original reads vs. the transformed equations.
    for d in product((-1,0,1),repeat=10):
        if d[0]>0:continue
        C['overlap_words']+=1
        h=[d[j]+2*d[j+1]+3*d[j+2]+2*d[j+3]+d[j+4] for j in range(6)]
        assert all(h[i]-2*h[i+1]+h[i+2]==d[i]-2*d[i+3]+d[i+6] for i in range(4))
        if h[:5]==[2,0,0,0,0]:C['five_reads_possible']+=1
        assert h!=[2,0,0,0,0,0]
    assert C['five_reads_possible']>0
    # At opposite endpoint the shifted right hand side changes from 0 to -2.
    d=(-1,1,1,-1,0,0,1,-1,-1,1)
    assert [sum(a*b for a,b in zip(d[i:i+5],(1,2,3,2,1))) for i in range(6)]==[2,0,0,0,0,-2]
    C['overlap_boundary_control']=1
def formal_checks():
    for r in range(2,17):
        for d in range(1,r):
            b=2*r
            e=b+d
            n=4*b+d
            g=b+2*d
            # Include tests at the smallest permitted u and just beyond the band.
            for u in {3*b+d+1,3*b+min(b,4*d+3),4*b+1}:
                U=mask(n,0,b,u,u+1,u+b-1)
                E=U[:]
                E[0]=E[b]=0
                Z=arbitrary(n)
                Z[0]=1
                A=mask(n,0,b)
                P,Q=mask(n,0,b,e),mask(n,0,d,e)
                sp=sqratio(P,U,Z,n)
                lng=sqratio(Q,U,Z,n)
                J=divide(Z,A)
                K=divide(J,A)
                ez=product_to(E,Z,n)
                hp=sqratio(A,U,Z,n)
                pp=product_to(P,P,n)
                qq=product_to(Q,Q,n)
                W=divide(product_to([pp[i]-bit(qq,i-b) for i in range(n+1)],Z,n),U)
                for i in range(n):
                    assert sp[i]==Z[i]+2*bit(J,i-e)+bit(K,i-2*e)-2*ez[i]
                    assert lng[i]==K[i]+2*bit(J,i-d)+bit(Z,i-2*d)-2*(ez[i]+2*bit(ez,i-d)+bit(ez,i-2*d))
                    if i<u+2*b:
                        assert hp[i]==Z[i]-2*ez[i]+2*bit(ez,i-b)
                    C['two_ends_raw_index_pairs']+=1
                for t in range(b):
                    i=3*b+d+t
                    assert sp[i]==Z[i]+2*(Z[2*b+t]-Z[b+t]+Z[t])+Z[b+t-d]-2*bit(Z,t-d)-2*ez[i]
                    assert W[i-b]==Z[i-b]+Z[t+d]-bit(Z,t+d-b)-Z[b+t-d]
                    C['short_raw_slot_tests']+=1
            U=mask(n,0,b,3*b+min(b,4*d+3))
            for j in range(b+2*d):
                Z=arbitrary(n)
                Z[0]=Z[j]=1
                for i in [j-d,j-b,j-e]:
                    if i>=0:Z[i]=0
                assert sqratio(Q,U,Z,n)[j]==1+bit(Z,j-2*d)
                W=divide(product_to([pp[i]-bit(qq,i-b) for i in range(n+1)],Z,n),U)
                assert W[2*b+j]==Z[2*b+j]+1-Z[j+b-2*d]
                C['chain_slot_tests']+=1
            # Strict endpoint test for the 3b+d+t expansion, t=b.
            z=mask(n,0)
            if sqratio(P,A,z,n)[n]!=0:C['endpoint_needs_shift']+=1
    assert C['endpoint_needs_shift']>0

def sign_checks():
    for y,z,w,correction in product(range(2),range(2),range(2),range(4)):
        if (y+w)*z:continue
        assert -4+y+2*z+w-2*correction<=-2
        C['long_negative_words']+=1
    # Values refer to t, b+t, 2b+t, t-d, b+t-d, s, i, t+d, t+d-b, (EZ)_i.
    for a,b,c,d,e,s,i,f,h,extra in product(range(2),repeat=10):
        C['short_words']+=1
        if a*(b+d+f) or c*(i+e) or b*c:continue
        y0=i+2*(c-b+a)+e-2*d-2*extra
        y1=s+2*(b-a)+d
        if y0!=3 or y1>-2:continue
        C['before_real_row_checks']+=1
        assert a==1 and y1==-2 and s==0 and i+e==1
        assert -(s+b-a)==1
        if i: # a+a > 1 in the real product
            C['excluded_by_real_row']+=1
        else:
            assert s+f-h-e<0
            C['excluded_by_swapped_row']+=1
    assert C['excluded_by_real_row'] and C['excluded_by_swapped_row']

def normalized_mirror_controls():
    # Independent arithmetic for two normalized integer ends, including an actual nontrivial G.
    # Random signed lambda tests polynomial identities only. These inputs need not be dice.
    for trial in range(36):
        n=4+trial
        g=1+trial%4
        G=mask(2*g,0,g,2*g) if trial%2 else [1]
        X=mask(2*n,0,n,2*n)
        U=product_to(X,G,2*n+len(G)-1)
        A=mask(n,0,n)
        lam=[1]+[R.randrange(-3,4) for _ in range(3*trial+2)]+[1]
        T=product_to(product_to(X,X,4*n),lam,4*n+len(lam)-1)
        N=2*n+len(lam)-1
        H=product_to(product_to(A,A,2*n),lam,N)
        for direction in (1,-1):
            t=T[::direction]
            h=product_to(product_to(G,G,2*len(G)-2),t,len(T)+2*len(G))
            recovered=sqratio(A,U,h,len(h)-1)
            assert recovered[:N+1]==H[::direction] and not any(recovered[N+1:])
            C['two_ends_polynomial_tests']+=1
    # A reversible integer H may carry both first negative coefficients at an arbitrary separation.
    # This is just an adversarial test of (1), without imposing all original coefficient rows.
    for u in (5,12,41):
        for N in (2*u,2*u+1,4*u+3):
            z=mask(u,0,1)
            w=mask(u,0,3)
            h=[0]*(N+1)
            for i in range(u):
                h[i],h[N-i]=z[i],w[i]
            h[u]=h[N-u]=-2
            assert h[:u]==z[:u] and h[::-1][:u]==w[:u] and h[u]==h[N-u]==-2
            C['separated_prefix_controls']+=1
def join_tests():
    # Type I geometry for testing the integer factor identities only.
    p,q,D=13,14,33
    U=mask(D,0,9,24,D)
    V=mask(D,13,17,19)
    def mul(a,b):return product_to(a,b,len(a)+len(b)-2)
    def add(a,b):return [x+y for x,y in zip(a,b,strict=True)]
    vv=mul(V,V)
    k=[add(mul(U,U),vv),[-w for w in mul(U,V)],vv]
    C0=add(mul(U,k[0]),mul(V,k[2]))
    assert not any(add(mul(U,k[1]),mul(V,mul(U,U))))
    assert not any(add(mul(U,k[2]),mul(V,k[1])))
    assert C0[0]==C0[-1]==1
    left=divide(mask(p,0,9,p),C0)
    right=divide(mask(q,0,9,q),C0[::-1])
    for gap in (1,3,11,53,97):
        lam=left+[1]*gap+right[::-1]
        B=[mul(ki,lam) for ki in k]
        F=mul(C0,lam)
        assert F[:p+1]==mask(p,0,9,p)
        assert F[::-1][:q+1]==mask(q,0,9,q)
        assert max(F)>1 or min(F)<0
        for a,b in ((p,1),(q,-1)):
            assert B[0][::b][:a+1]==mask(a,0,a)
            assert B[1][::b][:a+1]==[-n for n in mask(a,a)]
            assert not any(B[2][::b][:a+1])
        assert [mul(ki,lam[::-1])[p] for ki in k]==[0,-1,0]
        C['glued_negative_controls']+=1

def unit_cases():
    # Local reads in (3) for t < ell. The three bits are Z_t, (EZ)_{u+b+t}, Z_{u+b+t}.
    for z,a,c in product(range(2),repeat=3):
        if a*c or z>a:continue
        assert c-2*a+2*z<=1
        C['long_end_next_interval']+=1
    # Independent raw U-division of both early windows, no claim of actual input feasibility.
    for r in range(2,19):
        b=2*r
        A=mask(b,0,b)
        u=4*b+1
        for ell in range(1,b):
            n=u+2*b-1
            v=u+ell
            k=b-ell
            U=mask(n,0,b,u,v,u+b+ell)
            Z=arbitrary(n)
            Z[0],Z[b],Z[k]=1,0,0
            p=sqratio(A,U,Z,n)
            assert p[u+b]==2+Z[u+b]
            Z[k]=1
            Z[u+b]=0
            m=sqratio(A,U,Z,n)
            assert m[u+b]==0
            C['gap_orientation_raw']+=1

join_tests()
unit_cases()
ratio_check()
formal_checks()
sign_checks()
normalized_mirror_controls()
print(json.dumps(dict(sorted(C.items())),ensure_ascii=False,indent=2))
