"""R112, REDUCED.md. Signed affine supports over all integral parameters.

Use the mask arithmetic of check_strict.py.  The wide branch here has only
k>y, x>0 (not k>=y+b).  Products count all ordered pairs and triples.
No numerical specialization is used in the identities or range guards.
"""
from pathlib import Path
import sys, json
from itertools import product
sys.path.insert(0, str(Path(__file__).resolve().parent))
from check_strict import (x,y,b,k,r,d,p,q,i,c,ell,j,S,n,e,t,h,ga,s,z,m,g,a1,M,D,L,N,R,
                          us,vs,ws,K,A,W,Mask,counts,lt,ge,row,gy,zeros,high_offset,
                          general,small,big,neqctx,infeas)

def guards(ctx, *pairs):
    for u, v in pairs:
        lt(ctx,u,v)

def basic():
    guards(general,(p,c),(c,q),(2*r,p),(d+y+b,p),(q+d,2*p),
           (i,c),(c,M),(d+y+b,c),(h,p),(y,d),(q-i,p),(q-j,p))
    gy(general,'2 Yi',vs,n+y,K(i)+A(x+y)+2*A(0))
    gy(general,'2 Gi',ws,n+y,A(d+y)+2*A(y,y-ell))
    gy(general,'2 Yc',vs,2*p+c,K(c)+A(h)+2*A(b,b-ell)-2*A(0))
    gy(general,'2 Gc',ws,2*p+c,A(d+y+b)+2*A(y+b,y+b-ell)+A(y+b-d))
    assert 2*p+c==n+y+b
    assert W[3]+q-j==n and W[3]+q-i==n+ell
    guards(general+(b-ell,),(d+ell,c),(d+ell,p),(d+ell,q))

def common():
    # Check the two column identities with just (4)'s size constraints.
    ctx=general+(p-1-2*t+h,2*r-1-g)
    assert not infeas(ctx)
    guards(ctx,(M-p,2*i),(M+p-c,2*q),(p+M,2*q+c),(M-p-2*r,d+ell),
           (M-p-2*r,q),(q+d-j,p),(q-S,p),(p+c,2*p+M))
    gy(ctx,'G center',ws,p+M,A(M-p-2*r)+2*A(M-p-2*r-d)+A(M-p-2*r-2*d))
    gy(ctx,'G below center',ws,p+M-c,A())
    for w in (c,M):
        row(ctx,'UY early',(vs**2).at(p+w),A(w-p)+2*A(w-p-i,w-p-j,w-p-S))
    row(ctx,'UY top',(vs**2).at(L),A(W[3])+2*A(*W[:3])+A(p+2*t,s,q-S)
        +2*A(p-r-y,q-i,q-j))
    row(ctx,'UY column',(vs**2).at(L-c),A(W[3]-c,2*t-h)+2*A(*(w-c for w in W[:3])))
    row(ctx,'U squared',(us**2).at(L),A(L,L-2*c)+2*A(L-c,L-M,L-D+c,p+M-c)
        +high_offset(ctx,2*p))
    assert L-M==p+M and L-D+c==p+c and L-c-M==p+M-c
    assert q+d-i==q+d+ell-j==p-r-y
    assert q+d+ell-i==p+2*t and q+d-j==s
    early=ctx+(-t-1,)
    guards(early,(p+2*t,p),(2*t,h))
    lt(early+(q-S,),L-2*c,2*q)
    late=ctx+(t,)
    guards(late,(b,ell),(q,j),(q+d,M),(q+d-c,p),(q,S))
    for w in W[:2]:
        row(late,'P+Q left',us.at(w),A(w,w-c))
        row(late,'P+Q right',vs.at(p+w),A(w,w-i,w-j))
    row(late,'Y readback',vs.at(L),A(D,D-i,p+q+d,p+q))
    assert D-c+b==D-i and L-2*c-2*q==ga

def small_branch():
    guards(small,(t,r),(g,k),(N,3*p),(N-q,2*p),(g,2*r),(2*t-h,p))
    a=L-3*q
    assert a-(d+ell)==d+y and a-2*d-ell==y and a-2*(d+ell)==y-ell
    rhs=(ws**3).at(L)
    for loc,mult in ((d+y,3),(y,6),(y-ell,3)):
        assert rhs[loc]==mult
        counts['ordered triple multiplicities']+=1

def v_branch():
    # VStart, VCoupon, VTally.
    guards(big,(r,ell),(q,j),(q+d,S),(q+d,2*c),(d+y,q),(y,ell),
           (p,i),(q,p+i),(p-r,c),(r-x,ell),(q-i,ell),(k,ell),
           (k+d,c),(q+d-i,c),(R-2*c,2*q),(R-M,2*q))
    gy(big,'Y prime n+y',ws,n+y,A(d+y)+2*A(y))
    gy(big,'G prime n+y',vs,n+y,K(i)+A(x+y)+2*A(0))
    gy(big,'Y prime R-c',ws,R-c,A(k+d,k-d)+2*A(k))
    row(big,'long cube',(ws**3).at(R),A(d)+3*A(0))
    row(big,'long square',(ws**2*us).at(R),K(q+d)+2*K(q)+K(q-d)
        +2*K(q-ell)+2*K(q-d-ell)+K(q-d-2*ell))
    # VSquare: exactly retain the signs +1,-2,+1.
    E=vs-A(p)*us
    row(big,'signed square',(E**2).at(R),A(z+2*b,z)-2*A(z+b))
    guards(big,(R,p+q+p+i),(R,p+i+p+i+p),(z+2*b,q))
    assert z==q+p+x-2*c and z+b==q-y-c and z+2*b==q-y-i
    bad=big+(y-k,x-1)
    assert not infeas(bad)
    guards(bad,(k,d),(z,0),(q-i,d),(p-1,q-y),(q-y,p+i),(d+q-i,q))
    row(bad,'square bad',(E**2).at(R),A(z+2*b)-2*A(z+b))
    # VUpper, VHole and VEnd.
    short=A(0,i,j,S)-us
    gy(big,'G prime R',vs,R,K(q+e)+K(q+x)+2*short.at(q+e)+
       3*short.at(q+x)+A(z+2*b,z)-2*A(z+b))
    gy(big,'Y prime 2p+q',ws,2*p+q,A(p-r,r-x-d)+2*A(r-x))
    gy(big,'G prime 2p+q',vs,2*p+q,K(q)+A(r)+2*A(q-i)-2*A(k))
    gy(bad,'Y prime R-i',ws,R-i,A(q+d-i)+2*A(q-i))
    gy(bad,'G prime R-i',vs,R-i,K(q-y)+A(r-y)+2*A(z+2*b)-2*A(z+b))
    assert n+r-x==2*p+q and R-i==2*p+q-y and d+r-x==p-r
    for mid,left,right in product(range(2),repeat=3):
        if mid*left or mid*right:continue
        assert left+2*mid+right<=2
        counts['admissible bit triples']+=1
    for r1,r2 in product(range(2),repeat=2):
        if 5<=4+r1-2*r2:
            assert (r1,r2)==(1,0)
            counts['forced bit pairs']+=1

def endgame():
    # Only the two strict conclusions of v_long enter here.
    ctx=big+(k-y-1,x-1)
    assert not infeas(ctx)
    guards(ctx,(h+x,p),(x+b,p),(x+c,2*p),(e+c-(D-c),p),(p+x+b,c),(e+c-M,p),
           (p+x+b-ell,2*p),(d+c,2*p),(2*p+x,M),(g,2*r))
    gy(ctx,'Y at e+c',vs,e+c,A(x+h))
    gy(ctx,'Y at n+c',vs,n+c,K(c+e)+K(c+x)+2*A(p+x+b,p+x+b-ell,p+x+b-ell-d)
       -2*A(e,e+c-M)+3*A(x+b)-3*A(x)+A(b-y))
    gy(ctx+(ell-c-1,),'G at n+c',ws,n+c,K(d+c)+2*A(c)-2*A(d)+A(c-d)-2*A(0)+A(d-k))
    zeros(ctx,'V at e+c',e+c,vs,[c+x,x+b])
    zeros(ctx,'V at 2p+x',2*p+x,vs,[e])
    assert q+d-k==d+c
    ok=ctx+(c-ell,)
    assert not infeas(ok)
    ge(ok,d-k+y,a1)
    guards(ok,(a1,d),(2*m,p),(2*m,d+x),(2*t,p),(2*t-h,p),
           (N-q,3*p),(N-q,p+M),(2*m,2*d),(2*m,d+ell),(N-c,3*p),
           (p+2*m,3*p),(2*m-h,p),(a1-y,p),(2*m-3*r,p),(d+a1,2*p))
    assert N==3*p+2*m and N-d==W[2]+y and N==W[2]+d+y
    for lo,co in ((d+y,3),(y,6)):
        assert (ws**3).at(L)[lo]==co
        counts['ordered triple multiplicities']+=1
    gy(ok,'Y N',vs,N,K(p+2*m)+A(2*m)+2*A(a1-y)-2*A(2*m-h))
    gy(ok,'G N-d',ws,N-d,A(a1))
    gy(ok,'G N',ws,N,K(d+a1)+2*A(a1)-2*A(d+a1-c)+A(2*m-3*r))
    for s1,s2,s3 in product(((1,-1),(-1,1)),repeat=3):
        ctx1=ok+(s1[0]*y+s1[1]*x-1,s2[0]*y+s2[1]*b-1,s3[0]*y+s3[1]*(x+b)-1)
        ge(ctx1,h,5)
        lt(ctx1,d+a1,c)

def controls():
    # Signed indices, on affine inputs only. They do not claim the existence
    # of a factorization or satisfy all mark/separation conditions.
    def at(a, values):
        assert len(a)==len(values)+1
        return sum(c0*v0 for c0,v0 in zip(a,values+(1,)))
    def check(ctx,values):
        assert all(at(row0,values)>=0 for row0 in ctx)
    for xx in (1,2,4):
        pt=(xx,1,1,2,0,3)
        check(big+(k-y-1,x-1),pt)
        assert at(e+c-M,pt)==xx-2
        counts['signed boundary controls']+=1
    pt=(0,1,1,1,0,2)
    check(big+(y-k,),pt)
    assert at(q-i-d,pt)==0
    counts['signed boundary controls']+=1
    # Mixed term at R: if k=y then (i+c) reads A_0, not zero.
    pt=(1,1,1,1,0,2)
    check(big+(y-k,x-1),pt)
    assert at(q+p+x-i-c,pt)==0 and at(q+p+x-c-c,pt)==-1
    counts['signed boundary controls']+=1

if __name__=='__main__':
    basic()
    common()
    small_branch()
    v_branch()
    endgame()
    controls()
    print(json.dumps(dict(counts),sort_keys=True,indent=2))
