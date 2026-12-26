"""Verify affine row expansions and all range guards used in STRICT.md.

Only standard Python. No search bound on p, q, r or a support coordinate.
The sign argument, activations, and disjoint marks are proved on paper.
Each failure of a claimed linear guard is eliminated by integer Fourier-Motzkin.
"""
from collections import defaultdict
from functools import lru_cache
from math import gcd
import json

if not __debug__:
    raise RuntimeError("run with assertions enabled")

class Lin(tuple):
    def __new__(cls,v):
        if isinstance(v,int): v=(0,)*6+(v,)
        return super().__new__(cls,v)
    def __add__(u,v):return Lin(i+j for i,j in zip(u,Lin(v)))
    __radd__=__add__
    def __sub__(u,v):return Lin(i-j for i,j in zip(u,Lin(v)))
    def __rsub__(u,v):return Lin(v)-u
    def __neg__(u):return Lin(-i for i in u)
    def __mul__(u,n):
        if not isinstance(n,int):return NotImplemented
        return Lin(i*n for i in u)
    __rmul__=__mul__

zero=Lin(0)
x,y,b,k,f,t=[Lin(int(i==j) for j in range(7)) for i in range(6)]
h=x+y+b
r=h+k
d=h+f
p=d+2*r-x
q=p+r
i=p+x+y
c=p+h
ell=r+y+2*t
j=i+ell
S=j+d
e=p+x
n=3*p+x
M=p+i+t
D=2*M
g=t-b
m=M-p-q
L=D+p
N=L-2*q
ga=p+2*g-2*r
H=ga-k
R=n+q
z=k-y-b
a1=2*m-x
s=p-r-y-ell
assert D==p+q+S and n==2*q+d and R==3*q+d
assert p+2*t==p-r-y+ell and L-c-3*q==H and ga==L-2*c-2*q
U=(zero,c,M,D-c,D)
V=(p,p+i,p+j,p+S)
W=(q,q+d,q+d+ell,q+S)

def compact(rows):
    out={}
    for row in rows:
        den=gcd(*row[:-1])
        if not den:
            if row[-1]<0:return None
            continue
        key=tuple(i//den for i in row[:-1])
        val=row[-1]//den
        out[key]=min(out.get(key,val),val)
    return [key+(v,) for key,v in out.items()]

@lru_cache(None)
def infeas(rows):
    """Each coefficient tuple represents a nonnegative integer affine form."""
    rows=compact(rows)
    if rows is None:return True
    while rows:
        k0=min(range(len(rows[0])-1),key=lambda k:sum(u[k]>0 for u in rows)*sum(u[k]<0 for u in rows))
        def rem(u):return u[:k0]+u[k0+1:]
        up=[u for u in rows if u[k0]>0]
        lo=[u for u in rows if u[k0]<0]
        same=[rem(u) for u in rows if u[k0]==0]
        for a in up:
            for v in lo:
                same.append(tuple(a[k0]*j-v[k0]*i for i,j in zip(rem(a),rem(v))))
        rows=compact(same)
        if rows is None:return True
    return False

general=(x,y-1,b-1,k-1,f,ell-1,4*q+4-D)
small=general+(-m-1,)
big=general+(m,)
late=big+(k-y-b,c-ell)
equal=late+(s,)
counts=defaultdict(int)
def lt(ctx,left,right):
    counts['strict guard calls']+=1
    assert infeas(ctx+(Lin(left)-right,)),('not proved',ctx[len(general):],left,right,Lin(left)-right)
def ge(ctx,left,right):lt(ctx,right-1,left)
def neqctx(ctx,*new):
    counts['impossible systems']+=1
    assert infeas(ctx+new),ctx+new

class Mask(dict):
    def __init__(self,*ops):
        super().__init__()
        for v in ops:
            if isinstance(v,Mask):v=v.items()
            else:v=[(Lin(v),1)]
            for k0,n0 in v:
                self[k0]=self.get(k0,0)+n0
                if self[k0]==0:del self[k0]
    def __add__(a,b):return Mask(a,b)
    def __neg__(a):
        b=Mask()
        for x0,n0 in a.items():b[x0]=-n0
        return b
    def __sub__(a,b):return Mask(a,-b)
    def __mul__(a,b):
        if isinstance(b,int):
            if not b:return Mask()
            c0=Mask()
            for t0,n0 in a.items():c0[t0]=n0*b
            return c0
        c0=Mask()
        for t0,n0 in a.items():
            for v0,k0 in b.items():
                s0=t0+v0
                c0[s0]=c0.get(s0,0)+n0*k0
                if c0[s0]==0:del c0[s0]
        return c0
    __rmul__=__mul__
    def __pow__(a,n):return Mask(0) if n==0 else a*(a**(n-1))
    def at(a,t0):
        b=Mask()
        for u0,n0 in a.items():b[t0-u0]=n0
        return b

A=Mask
us,vs,ws=Mask(*U),Mask(*V),Mask(*W)
tail=Mask(*U[1:])
def K(t0):return us.at(t0)
def low(ctx,m0):
    b0=Mask()
    for i0,n0 in m0.items():
        if not infeas(ctx+(i0,)):b0[i0]=n0
    return b0
def row(ctx,tag,raw,want):
    rest=low(ctx,raw-want)
    assert not rest,(tag,rest)
    counts['formal identities']+=1
def gain(ctx,P,t0):
    # coeff of A in X^2/U + X^3/U^2, with X the selected light mask
    l0=p if P is vs else q
    lt(ctx,t0,2*l0+3*c)
    return ((P**2)*(Mask(0)-tail+tail**2)+(P**3)*(Mask(0)-2*tail+3*tail**2)).at(t0)
def gy(ctx,tag,P,t0,want):
    row(ctx,tag,gain(ctx,P,t0),want)
def zeros(ctx,tag,at,lights,remain):
    row(ctx,tag,lights.at(at),A(*remain))

def common():
    for l0,r0 in [(2*r,p),(c,q),(d+y,p),(d+y+b,p),(y,d),(p,c),(i,c),(c,M),(p+i,p+j),(M,D-c)]:
        lt(general,l0,r0)
    gy(general,'Y i',vs,n+y,K(i)+A(x+y)+2*A(0))
    gy(general,'G i',ws,n+y,A(d+y)+2*A(y,y-ell))
    gy(general,'Y c',vs,n+y+b,K(c)+A(h)+2*A(b,b-ell)-2*A(0))
    gy(general,'G c',ws,n+y+b,A(d+y+b)+2*A(y+b,y+b-ell)+A(y+b-d))
    for ctx in (small,late):
        lt(ctx,2*t,p)
        row(ctx,'VVK', (vs**2*us).at(L),
            K(W[3])+2*K(W[2])+2*K(W[1])+2*K(W[0])+K(p+2*t)
            +2*A(p-r-y,q-i,q-j)+A(s,q-S))
        row(ctx,'VVVA',(vs**3).at(L), A(S+r)+3*A(d+r+ell,d+r,r,2*t))
        for w0,rr in zip(W,[(r,),(d+r,),(d+r+ell,2*t),(S+r,d+r+ell,d+r,r)]):
            zeros(ctx,'VA at W',w0,vs,rr)
        rem=A(W[3]-c)+2*A(W[2]-c,W[1]-c,W[0]-c)+A(2*t-h)
        row(ctx,'VV L-c',(vs**2).at(L-c),rem)
        row(ctx,'U^2 delta',(us**2).at(L)-A(L,L-2*c)-2*A(L-c,L-M,L-D+c,2*p+g),
            high_offset(ctx,2*p))
        for u0 in (L-2*c,L-c,L):
            lt(ctx,u0-c-M,2*p+g+1)
        lt(ctx,p+2*t,M)
        lt(ctx,2*p+g,3*p)
        lt(ctx,q-i,p)
        lt(ctx,s,p)
        lt(ctx,q-S,p)
        assert W[2]-i==p+2*t and W[1]-j==s
        assert W[2]-j==W[1]-i==p-r-y
        assert s-(q-j)==d and p+2*t-(q-i)==d+ell
    lt(small,g,k)
    lt(small,N,3*p)
    lt(small,N-q,2*p)
    lt(small+(-t-1,),ga,d)
    for u0 in (2*d,d+ell,p):
        lt(small+(t-1,s),H,u0)
    for ctx in (small+(-t-1,),small+(t-1,s),equal):
        lt(ctx,H,2*c)
        row(ctx,'W^3 A/U',(ws**3*(Mask(0)-tail)).at(L-c),A(H)-A(H-c)+3*A(H-d))
        lt(ctx,H-d,c)

def high_offset(ctx,lowbound):
    # Check that all additional pairs are strictly before lowbound
    for u0,v0 in ((c,D-c),(c,D),(M,M),(M,D-c),(M,D),(D-c,D-c),(D-c,D),(D,D)):
        lt(ctx,L-u0-v0,lowbound)
    return 5*A(p)+2*A(p-c,-g,p-M,L-2*D+c)+A(L-2*(D-c),L-2*D)

def wide():
    for l0,r0 in [(q,j),(q+d,2*p),(q+d,2*c),(r,ell),(q+d,S),(k+d,q),(k+d,c),
                  (d+q-i,c),(d+q-i,q),(k,ell),(q-i,ell),(d+y,q),(p-r,c)]:
        lt(big,l0,r0)
    row(big,'U^2 Y prime at R',(ws**2*us+ws**3).at(R),
        K(q+d)+2*K(q)+K(q-d)+2*K(q-ell)+2*K(q-d-ell)+K(q-d-2*ell)+A(d)+3*A(0))
    gy(big,'Y prime at R-c',ws,R-c,A(k+d,k-d)+2*A(k))
    lt(big,R-2*c,2*q)
    lt(big,R-M,2*q)
    E=A(0,i,j,S)-us
    gy(big,'G prime at R',vs,R,K(q+e)+K(q+x)+2*E.at(q+e)+3*E.at(q+x)+A(z+2*b,z)-2*A(z+b))
    gy(big,'Y prime p+p+q',ws,2*p+q,A(p-r,r-x-d)+2*A(r-x))
    gy(big,'G prime p+p+q',vs,2*p+q,K(q)+A(r)+2*A(q-i)-2*A(k))
    gy(big,'Y prime R-i',ws,R-i,A(q+d-i,q-i-d)+2*A(q-i))
    gy(big,'G prime R-i',vs,R-i,K(q-y)+A(r-y)+2*A(z+2*b)-2*A(z+b))
    strong=big+(q-i-d,)
    gy(strong,'Y prime p+p+q+d',ws,2*p+q+d,A(p-r+d,p-r-d)+2*A(p-r))
    gy(strong,'G prime p+p+q+d',vs,2*p+q+d,K(q+d)+A(r+d)+2*A(q+d-i)-2*A(k+d))
    lt(strong,p-r+d,c)
    lt(strong,p-r,ell)
    ctx=big+(k-y-b,)
    for lo,hi in [(x+h,p),(x+b,p),(c+e-M,p),(p+x+b,c),(d+c,2*p),(2*p+x,M),(p,c),
                  (x+c,2*p),(p+x+b-ell,2*p),(x,k+x),(q+e-i-j,0)]:
        lt(ctx,lo,hi)
    gy(ctx,'Y c+e',vs,c+e,A(x+h))
    gy(ctx,'Y n+c',vs,n+c,K(c+e)+K(c+x)+2*A(p+x+b,p+x+b-ell,p+x+b-ell-d)
       -2*A(e,e+c-M)+3*A(x+b)-3*A(x)+A(b-y))
    gy(ctx+(ell-c-1,),'G n+c if c<ell',ws,n+c,K(d+c)+2*A(c)-2*A(d)+A(c-d)-2*A(0)+A(d-k))
    zeros(ctx,'B c+e',c+e,vs,[c+x,x+b])
    for lo,hi in [(a1,d),(2*m,p),(2*t,p),(M-p,2*p),(r+m,p),(g,2*r+1),(N-2*d,3*p),
                  (N-d-ell,3*p),(N-q,3*p),(p-r+m,c+1),(g,p),(d+a1,2*p),
                  (t,p),(r+m,i),(2*m-x-y-ell,0),(N-c,3*p),(H,2*p),(H,d+ell),
                  (H-d,p),(p+q+d-c,2*p),(p+q+d-M,p),(N-c-M,p),(N-2*c,2*p)]:
        lt(late,lo,hi)
    lt(late+(2*r-g-1,),p-r+m,c)
    lt(late+(g-2*r,),c,2*d)
    assert H-d==k+a1 and p+W[2]-(D-c)==b and N-d==W[2]+y and N==W[2]+d+y
    gy(late,'G N',ws,N,K(d+a1)+2*A(a1)-2*A(d+a1-c)+A(2*m-3*r))
    gy(late,'G N-d',ws,N-d,A(a1))
    gy(late,'Y N',vs,N,K(p+2*m)+A(2*m)+2*A(a1-y)-2*A(2*m-h))
    gy(late,'Y at p+M',vs,p+M,K(M-p)+K(r+m)+2*A(t)-2*A(g))
    gy(late,'G at p+M',ws,p+M,K(p-r+m)+2*A(p-r+m-d)+A(p-r+m-2*d)-2*A(p-r+m-c))
    gy(late,'Y at 2p+g',vs,2*p+g,A(g))
    gy(late,'G at 2p+g',ws,2*p+g,A(g-2*r))
    gy(late,'Y at p+c',vs,p+c,A(h))
    zeros(late,'V at N-c',N-c,vs,[p+2*m-h,a1-y-h])
    zeros(late,'V at p+q',p+q,vs,[q,q-i])
    zeros(late,'V at p+q+d',p+q+d,vs,[q+d,p-r-y,s])
    exc=late+(2*m-d,2*m-2*r-h)
    for u0 in (b-y-1,y-b-1):
        for w0 in (x+b-y-1,y-x-b-1):neqctx(exc,u0,w0)
    ge(late,r,4)
    lt(late,2*m-3*r,1)
    lt(equal,ga,2*d)
    lt(equal,ga,d+ell)
    lt(equal,ga,2*p)
    gy(equal,'G at L-2c',ws,L-2*c,K(ga)+2*A(ga-d)-2*A(ga-c)+A(ga-q))

if __name__=='__main__':
    common()
    wide()
    print(json.dumps(dict(counts),sort_keys=True,indent=2))
