"""R112, MIDDLE.md. Symbolic support identities and one-sided integer guards.
No truncation of the number of powers of 1/U.  U^2 is cleared first.
"""
from pathlib import Path
import sys, json
sys.path.insert(0, str(Path(__file__).resolve().parent))
from check_strict import (Mask, lt, neqctx, row, counts,
                          x, y, b as k, f as d, k as r, infeas)

# j>q. Negative indices are empty.
p=d+2*r-x
q=p+r
c=d+k
e=d+2*r
l=e+2*y-r-c
j=c+l
S=j+d
D=p+q+S
# Make the midpoint an affine form: choose y via M and keep the relation c+l=e+y.
M=q+d+y
# y is now (r + y_paper)/2
y0=2*y-r
assert S==j+d
assert j==e+y0 and D==2*M
n=2*q+d
N=p+D-2*q
L=D+p
R=n+q
nu=L-4*q
sig=q+d-j
U=Mask(0,c,M,D-c,D)
V=Mask(p,p+c,p+j,p+S)
W=Mask(q,q+d,q+d+l,q+S)
E=Mask(0,c,j,S)-U
X=Mask
def compare(ctx,tag,t,A,B):
    row(ctx,tag,A.at(t),B.at(t))
def cube(ctx,tag,t,B,Wanted):
    compare(ctx,tag,t,B**2*U+B**3,Wanted*U**2)
def trig(ctx,tag,t,B,Wanted):
    compare(ctx,tag,t,B**2*U+B**3,Wanted*U)
def guards(ctx,rules):
    for lo,hi in rules:lt(ctx,lo,hi)

def benchmark():
    base=(r-1,d-1,x,d-x,k-1,l-1,y0-1,q-c-1,j-q-1,q+d-2*c,4*q+4-D)
    assert not infeas(base)
    guards(base,[(0,p),(c,M),(q+d,M),(d+l,S),(d,c),(k,l),(q-c,l),
                 (q+d,2*q),(c+d,M),(c+d,2*c),(c+d,q+c),(q+d-c,q),
                 (q+d,p+M),(d,S),(S,D),(c-2*r,d)])
    eq1=base+(4*c+y0-3*r-1,)
    guards(eq1,[(q+e-2*c,M),(q+e-2*c,2*q),(q+e-2*c,2*j),
                (q+e-2*c-j,q),(q+x-2*c,M)])
    # Triangular recurrence UY'=W^2 A'+W^3 A'/U at R and R-c.
    g=U
    root=X(2*q)+2*X(2*q+d,2*q+d+l)+X(2*q+2*d,2*q+2*d+2*l)+2*X(2*q+2*d+l)
    root3=X(3*q)+3*X(3*q+d)
    for t0 in (R,R-c):
        compare(eq1,'U slots',t0-2*q,U,X(0,c))
        trig(eq1,'real long row',t0,W,root+root3)
    # Each coefficient below R-c other than the three indicated is absent.
    trig(eq1,'long row before heavy gap',R-c,W,
         X(2*q)+2*X(2*q+d)+X(2*q+2*d))
    leading=X(2*p)*(U+2*E)+X(3*p)*(U+3*E)
    cube(eq1,'long exchanged R-2c',R-2*c,V,leading)
    # eq1 gives c+d<=q, hence x<p and c<p (c=p is not allowed).
    clip=eq1+(q-c-d,)
    guards(clip,[(2*x,3*r),(x,p),(d,p),(c,p+1)])
    clip=clip+(p-c-1,)
    guards(clip,[(c+x,j),(c+x,M),(e+c,2*j),(e+c,2*M),
                 (c-y0,p),(k-y0,p),(e+c,2*p+x+1),
                 (d+c,2*p),(d+c,M),(k,p),(d+c-q,p)])
    # G at n+c. U*G includes G_n, not G_(n-c).
    trig(clip,'short shifted G',n+c,W,
         X(2*q)+2*X(2*q+d,2*q+d+l)+X(2*q+2*d,3*q))
    compare(clip,'active heavy slots',d+c,U,X(0,c))
    cube(clip,'short Y at n+c',n+c,V,X(2*p)*(U+2*E)+X(3*p)*U)
    row(clip,'e+c two extra positive terms',X(j,S).at(e+c),X(c-y0,k-y0))
    row(clip,'actual light part at e+c',V.at(e+c),X(c+x,x))
    # Corner S>=M: the affine inequalities alone force the excluded c=p.
    broad=base+(S-M,)
    lt(broad,3*r-y0,4*c)
    neqctx(broad,q-c-d,2*c-j,p-c-1)
    # S<M: no assumption c<p at this stage.
    slim=base+(M-S-1,)
    guards(slim,[(2*x+y0,3*r),(x,p),(d,p),(N,3*p),(S,p+q),(N-p,S),
                 (N-p,M),(N-p-j,c),(N-p-j,p),(nu,d),(nu,c),(nu,p),
                 (sig,d),(S,2*j),(S-p,j),(S,3*p),(2*r,p+1)])
    # (6) P=VA/U, Q=V^2 A/U^2.
    compare(slim,'P through N',N,V,U*X(p,p+j))
    compare(slim,'Q through N',N,V**2,U**2*X(2*p))
    for t0 in (j,S):
        cube(slim,'2p with late light',2*p+t0,V,X(2*p)*(U+2*E)+X(3*p)*U)
    cube(slim,'2p+c',2*p+c,W,X(2*q))
    cube(slim,'2p',2*p,W,Mask())
    compare(slim,'fourth order at L',L,W**4,U**2*X(4*q))
    # UY=V^2(A+P). Those containing 0 or c in the relative light pair are blocked.
    A=Mask
    row(slim,'all pairs at reflection', (V**2).at(L),
        A(q+S)+2*A(q+d+l,q+d,q)+A(q+d+l-c)+2*A(q+d-c,q-c)
        +A(sig)+2*A(q-j)+A(q-S))
    lt(slim+(nu,),3*r-y0,4*c)
    # Last linear coefficient.
    t0=p+q+d
    short=clip+(2*c-j,)
    guards(short,[(sig,p),(q+d-c,j),(q+d-c,M),(q+d,M),(2*c-j,p)])
    row(short,'VA linear row',V.at(t0),X(q+d,q+d-c,sig))
    compare(short,'UP at t0, P low p',t0-p,U,X(0,c))
    compare(short,'P before the next deviation',t0-c,V,U*X(p))
    assert c+t0==D-c+2*c-j


if __name__=='__main__':
    # relation used by replacing l, keeping y as the free midpoint coordinate.
    benchmark()
    print(json.dumps(dict(counts),sort_keys=True,indent=2))
