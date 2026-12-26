"""Independent, exact replay of the supplied 3 score matrices. Standard library only.
Orders are (1,C,Chat,A,P,y,w,eta,omega). For continuous faces we use
Bernstein coefficients. A single scalar penalty works for both sets of rows."""
from pathlib import Path
from itertools import product
from functools import reduce
from math import gcd
from collections import Counter
from hashlib import sha256
import json

if not __debug__: raise RuntimeError('Assertions must stay on')
root=Path(__file__).resolve().parent
N=(0,0,0); I=(1,0,0); a=(0,1,0); b=(1,0,1)
def add(*v):return tuple(map(sum,zip(*v))) if v else N
def sc(x,n):return tuple(k*n for k in x)
def sub(x,y):return (x[0]-y[0],x[1]-y[1],x[2]-y[2])
def mul(x,y):
    # Raw convolution, reduce degree 4 then 3 via a^3=1-a.
    i,j,k=x;u,v,w=y;f=j*w+k*v;h=k*w
    return (i*u+f,i*v+j*u-f+h,i*w+j*v+k*u-h)
def sq(x):return mul(x,x)
assert mul(a,b)==I and add(mul(a,sq(a)),a)==I

# Refine a strict rational isolating interval whenever the comparison calls for it.
def sign(x):
    if x==N:return 0
    i,j,k=x
    for n in (20,40,80,160,320,640,1280,2560):
        den,L=powers[n]
        lo=i*den*den+j*den*(L+(j<0))+k*(L+(k<0))**2
        if lo>0:return 1
        hi=i*den*den+j*den*(L+(j>0))+k*(L+(k>0))**2
        if hi<0:return -1
    raise ArithmeticError(x)
powers={};L=0
for j in range(1,2561):
    k=2*L+1;D=1<<j
    L=2*L+int(k**3+k*D**2<D**3)
    if j in (20,40,80,160,320,640,1280,2560):
        assert L**3+L*D**2<D**3<(L+1)**3+(L+1)*D**2
        powers[j]=(D,L)
def dot(x,y):return add(*(mul(i,j) for i,j in zip(x,y,strict=True)))
def congruence(S,rows):
    # rows maps new variables to old variables.
    cols=list(zip(*rows,strict=True))
    sqcols=[tuple(dot(r,x) for r in S) for x in cols]
    return [[dot(r,c) for c in sqcols] for r in cols]
def eye(n):return [[I if i==j else N for i in range(n)] for j in range(n)]
def form(H,x):return dot(x,[dot(s,x) for s in H])
def integral(H,x):
    assert len(H)==len(x)
    y=N
    for i,u in enumerate(x):
        if not u:continue
        y=add(y,sc(H[i][i],u*u),*(sc(c,2*v*u) for c,v in zip(H[i][:i],x) if v))
    return y
def size(H):return len(H)-1
def schur(H):
    p=H[-1][-1]
    assert sign(p)>0
    m=[[sub(mul(p,z),mul(r[-1],H[j][-1])) for j,z in enumerate(r[:-1])] for r in H[:-1]]
    g=reduce(gcd,(v for r in m for z in r for v in z))
    if g>1:m=[[tuple(t//g for t in z) for z in r] for r in m]
    return m
def reduce_to(H,d):
    while size(H)>d:H=schur(H)
    return H

def read(data):
    assert [len(r) for r in data]==list(range(9,0,-1))
    H=[[N]*9 for _ in range(9)]
    for i,r in enumerate(data):
        for j,elt in enumerate(r,i):
            assert len(elt)==3 and all(type(x)==int for x in elt)
            H[i][j]=H[j][i]=tuple(elt)
    assert H[0][0]==N
    return H

# Build the projection as formal polynomials in U,V,W.
def poly(i,j):return {(i,j):I}
def combine(*parts):
    out={}
    for coef,P in parts:
        for e,c in P.items():out[e]=add(out.get(e,N),mul(coef,c))
    return {e:c for e,c in out.items() if c!=N}
def prod(P,Q):
    return combine(*[(mul(c,d),poly(i+j,k+l)) for (i,k),c in P.items() for (j,l),d in Q.items()])
def plus(*parts):return combine(*[(I,P) for P in parts])
def star(P):return {(j,i):v for (i,j),v in P.items()}
def projection():
    # U=1 dehomogenizes only the polynomial masks; each output is of degree 3 before that.
    U,V,W=poly(0,0),poly(1,0),poly(0,1)
    def mask(V):return combine((I,U),(sc(a,-1),V),(b,prod(V,V)))
    F=plus(V,W,prod(V,V),prod(V,W),prod(W,W))
    C=prod(plus(U,combine((a,V))),mask(V))
    assert C=={(0,0):I,(2,0):I,(3,0):I}
    return [C,star(C),F,prod(V,F),prod(V,mask(V)),prod(W,mask(V)),prod(W,mask(W)),prod(V,mask(W))]
def gramtest(H,masks):
    # A priori only the symmetric part in V,W has zero total integral.
    pol=combine(*[(H[i][j],prod(P,star(Q))) for i,P in enumerate(masks,1) for j,Q in enumerate(masks,1)])
    assert plus(pol,star(pol))=={} and pol=={}
def target(H,masks,lo,hi):
    # Coefficients of the polynomial in M=m/k, k=number of V positions,
    # with a common factor k^3 H(1)>0 divided out. Use m/3 for the test.
    coef=[N]*4
    for u,P in zip(H[0][1:],masks,strict=True):
        for (i,j),z in P.items():
            d=i+j
            coef[3-d]=add(coef[3-d],sc(mul(u,z),2*3**d))
    def value(m): return add(*(sc(z,m**i) for i,z in enumerate(coef)))
    assert all(sign(value(j))<0 for j in range(lo,(hi or lo)+1))
    if hi==0:
        assert sign(coef[3])<=0
        assert sign(add(coef[2],sc(coef[3],3*lo)))<=0
        assert sign(add(coef[1],sc(coef[2],2*lo),sc(coef[3],3*lo**2)))<=0
    return dict(ascending=coef,at_start=value(lo),at_end=value(hi) if hi else None)

def lattice(H,stats):
    # Genuine lattice ellipsoid, no prior height. Eliminate from right to left.
    forms=[H]
    while size(forms[-1])>1: forms.append(schur(forms[-1]))
    forms.reverse()
    assert all(sign(B[-1][-1])>0 for B in forms)
    def step(l,x):
        if l==len(forms):
            yield x
            return
        M=forms[l]
        p=M[-1][-1];q=add(*(sc(c,2*u) for c,u in zip(M[-1][:-1],x)))
        r=integral([s[:-1] for s in M[:-1]],x)
        def f(k):return add(r,sc(q,k),sc(p,k*k))
        # Prove both integer rays strictly positive, not just the end samples.
        R=1
        while any(sign(f(t))<=0 or sign(sub(f(t+t//R),f(t)))<=0 for t in (-R,R)):
            R*=2
        stats['max_cut']=max(stats['max_cut'],R)
        stats['prefixes']+=1
        for j in range(1-R,R):
            if sign(f(j))<=0:yield from step(l+1,x+[j])
    yield from step(0,[1])

def penalty(H,scale=1):
    B=[row[:] for row in H]
    for i,n in ((5,2),(6,3)):
        B[i][i]=add(B[i][i],sc(I,10**6*scale))
        B[i][0]=B[0][i]=sub(B[0][i],sc(b,n*250000*scale))
    return B
def rect(H,A,P,counters):
    # Coefficients of 4*f on [0,1]^2 at y=b*s, w=3b*t/2.
    e=eye(3)
    T=congruence(H,[[sc(x,k) for x in e[0]] for k in (2,2*A,2*P)]+[
        [N,sc(b,2),N],[N,N,sc(b,3)]])
    # exact tensor Bernstein coefficients, doubled
    def val(i,j):
        return add(sc(T[0][0],2),sc(T[0][1],2*i),sc(T[0][2],2*j),
                   sc(T[1][1],2*(i==2)),sc(T[2][2],2*(j==2)),sc(T[1][2],i*j))
    Q=tuple(tuple(val(i,j) for j in range(3)) for i in range(3))
    def halve(q):
        l=[];r=[]
        for a,c,d in q:
            s=add(a,sc(c,2),d)
            l.append((sc(a,4),sc(add(a,c),2),s))
            r.append((s,sc(add(c,d),2),sc(d,4)))
        return tuple(zip(*l)),tuple(zip(*r))
    def check(q,depth):
        if all(sign(e)>=0 for row in q for e in row):
            counters['boxes']+=1
            counters['max_depth']=max(counters['max_depth'],depth)
            return
        assert depth<40,(A,P,depth)
        for part in halve(q):check(part,depth+1)
    check(Q,0)

def fixed(c,h):
    if c:
        e=eye(7)
        return [e[0],e[0],[sc(t,h) for t in e[0]],*e[1:]]
    # variables 1, A, P, v, t, k
    unit,A,P,v,t,k=eye(6)
    zero=[N]*6
    def lin(*terms):return [add(*(mul(f,g[i]) for f,g in terms)) for i in range(6)]
    r=lin((I,A),(sc(I,-1),v),(sc(I,-1),t))
    W=lin((I,v),(sc(a,-1),t),(b,k))
    E=lin((I,v),(sc(add(a,b),-1),r),(sc(b,h),unit))
    O=lin((b,P),(sc(add(a,b),-1),t),(sc(b,-1),k))
    return [unit,zero,[sc(j,h) for j in unit],A,P,zero,W,E,O]

def rowtest(H,c,h,scale=1):
    F=fixed(c,h)
    B=congruence(H,F)
    Q=congruence(penalty(H,scale),F)
    if c:
        Q=reduce_to(Q,2)
        B=reduce_to(B,4)
    stats=Counter(candidates=0,max_cut=0,prefixes=0,boxes=0,max_depth=0,allowed_holes=0,zero_holes=0)
    for x in lattice(Q,stats):
        stats['candidates']+=1
        if c:
            rect(B,x[1],x[2],stats)
        else:
            w=add(*(sc(z,l) for z,l in zip(F[6],x)))
            if sign(w)<0 or sign(sub(sc(b,3),sc(w,2)))<0:continue
            stats['allowed_holes']+=1
            sg=sign(integral(B,x))
            assert sg>=0,(h,x)
            stats['zero_holes']+=int(sg==0)
    return dict(stats)
def run():
    source=(root/'score.json').read_bytes()
    data=json.loads(source)
    assert [(it['lo'],it['hi']) for it in data]==[(4,5),(6,8),(9,0)]
    masks=projection()
    out=[]
    for it in data:
        H=read(it['score'])
        gramtest(H,masks)
        g=target(H,masks,it['lo'],it['hi'])
        cases={str(c)+str(h):rowtest(H,c,h) for c,h in product((0,1),repeat=2)}
        H[3][3]=add(H[3][3],I)
        try:gramtest(H,masks)
        except AssertionError:pass
        else:raise RuntimeError('Gram mutation undetected')
        out.append(dict(m_range=[it['lo'],it['hi']],gram='zero',linear=g,cases=cases,mutation='caught'))
    print(json.dumps(dict(sha256=sha256(source).hexdigest(),results=out),indent=2))
if __name__=='__main__':run()
