"""Small exact cross-checks for R110--112. Does not invoke Lean or search for dice."""
from pathlib import Path
from itertools import product
from collections import Counter
from hashlib import sha256
from fractions import Fraction
import json,sys
if not __debug__: raise SystemExit("assertions required")

def pair(A,B):
    return Counter(x+y for x in A for y in B)

def cube(A):
    return Counter(sum(xs) for xs in product(A,repeat=3))

def at(a,h):
    return a[h] if 0<=h<len(a) else 0

def read(C,a,n):
    return sum(w*at(a,n-k) for k,w in C.items())

def check_rows():
    # Stress (3) independently with arbitrary integer A.  Raw rows use
    # U^2(H-F) = (U(W^2-V^2)+(W^3-V^3))A, without formal division.
    samples=Counter()
    marker=sha256()
    for r,d,l in product(range(1,6),range(1,8),range(1,9)):
        i=d+2*r;j=i+l;s=j+d
        p=d+2*j+(d+r+l)%3;q=p+r
        n=2*p+i
        P=[0,i,j,s]; R=[0,d,d+l,s]
        V=[p+k for k in P];W=[q+k for k in R]
        assert W==[p+q+s-k for k in V[::-1]]
        assert i==d+2*(q-p) and n==2*q+d
        I=[d,d+2*l,d+2*j];J=[i,i+2*l,i+2*(l+d)]
        Q=Counter(I);Q.subtract(J)
        diff=pair(W,W);diff.subtract(pair(V,V))
        target=Counter([2*q]);target.subtract([2*p])
        for k,w in Q.items():target[n+k]+=w
        assert +diff==+target and -diff==-target
        samples["square"]+=1
        samples["d_eq_r"]+=int(d==r)
        samples["d_less_r_just_algebra"]+=int(d<r)
        samples["l_eq_i"]+=int(l==i)
        samples["coincident_exponents"]+=int(bool(set(I)&set(J)))
        u=[0,p+1,p+4,p+7,2*p+8]
        # No symmetry or support hypothesis on A; low entries are bits.
        A=[int((3*h+d*l+r*h*h)%11<4) if h<p else ((h*h+r*d+h*l)%7)-3
           for h in range(2*p)]
        A[0]=1
        Z=A[:p]
        L=[]
        for h,val in enumerate(A):
            L.append(val-sum(at(L,h-v) for v in u[1:]))
            assert L[h]==val-sum(at(Z,h-v) for v in u[1:])
        raw=cube(W);raw.subtract(cube(V))
        for k,w in diff.items():
            for v in u:raw[k+v]+=w
        den=pair(u,u)
        assert den.pop(0)==1
        coeff=[]
        for h in range(4*p):
            coeff.append(read(raw,A,h)-read(den,coeff,h))
        for t in sorted({0,i,j,s,p-1,2*i}):
            rr=read(cube(R),Z,t-3*r);pp=read(cube(P),Z,t)
            rhs=at(L,p+t-2*r)-at(L,p+t)+read(Q,L,p+t-i)+rr-pp
            assert rhs==coeff[3*p+t]
            samples["direct_rows"]+=1
            marker.update(f"{r},{d},{l},{t},{rhs};".encode())
        # Expand both cubic contributions without dropping any coefficient.
        z=lambda k:at(Z,k)
        mid=z(d+l-r)+3*z(l-r)+3*z(l-r-d)+z(l-r-2*d)
        end=z(l+2*d-r)+3*z(l+d-r)+3*z(l-r)+z(l-d-r)+3*z(d-r)
        assert mid==read(cube(R),Z,j-3*r)
        assert end==read(cube(R),Z,s-3*r)
        assert read(cube(P),Z,s)>=3+3*z(l-2*r)
        assert read(Q,L,p+l)==(L[p+l-d]+z(p-l-d)+z(p+l-2*j-d)
               -L[p+l-i]-z(p-l-i)-z(p-l-i-2*d))
        assert read(Q,L,p+d+l)==(L[p+l]+z(p-l)+z(p+l-2*j)
               -L[p+l-2*r]-z(p-l-2*r)-z(p-l-2*r-2*d))
        assert q+d+l+p-i-d==2*p+l-d-r and q+d+p+d+l==p+j+p+d-r<3*p
        assert p+i+l-r==q+d+l and s-2*i==l-2*r
        assert q+2*d+l-r==p+s-2*r
        samples["two_cubic_expansions"]+=1
    assert samples['direct_rows']==1640
    return dict(counts=dict(samples),digest=marker.hexdigest())

def relaxation():
    # Exact upper envelopes.  Independent coefficients are allowed
    # even when the corresponding rows would coincide in a real pair.
    values=(-1,0,1);bits=(0,1)
    first=[]
    for A,B,C,x,y in product(values,values,values,bits,bits):
        if A+x>1 or B+y>1 or x:continue
        # A=L[p+d+l], B=L[p+l-d], C=L[p+l-i].
        if A-1+B-C+x+y-3>=-1:first.append([A,B,C,x,y])
    assert first and all(a==1 and c==-1 for a,b,c,x,y in first)
    def last(extra):
        return max(a-1+b+z-1+x+3-(3+3*extra)
             for a,b,z,x in product(values,values,bits,bits) if a+x<=1)
    assert last(1)==-2 and last(0)>=-1
    return dict(first_possible_at_upper_bound=first,second_upper_bound=last(1),
                omit_forced_cubic_term=last(0))

def boundary():
    # A missing quadratic correction when d=p in the second-inner case.
    p=8;d=p;q=p+2;i=p+1;j=d+2*(q-p);s=j+d
    n=2*p+j
    W=[q,q+d,q+s-i,q+s]
    error=Counter(W);error.subtract([q,q+i])
    diff=sum(x*y for h,x in error.items() for k,y in error.items() if h+k==n+p)
    assert n+p==2*(n-q) and diff==1 and d<i<j
    return dict(p=p,q=q,d=d,i=i,j=j,degree=n+p,omitted_square=diff)

def projection():
    # A truncated partner; never a solution of the real equations.
    p,r,d,l,c=306,1,12,35,325
    i=d+2*r;j=i+l;s=j+d;q=p+r;D=p+q+s
    U={0,c,D//2,D-c,D};V={p,p+i,p+j,p+s}; W={D-y for y in V}
    Z={0,2,9,11,196,224,280}
    assert D==674 and len(U|V|W)==13 and p<c<D//2 and D<=4*q+4
    assert d+2*j<=p and d>=r and 4*q<5*p and D<3*p
    assert {d-r,p-i-d,p-d-2*l,p-d-2*j}<=Z and p-d not in Z
    assert len(pair(U|V|W,Z))==13*len(Z)
    B1=Z|{332,353}
    half={x for x in pair(V,Z) if x<2*p}
    assert not half&B1
    # Each row of the actual product is given as (1,a,a^2) coordinates.
    rows=Counter()
    for values in (pair(U,B1),pair(U,half),pair(V,B1),pair(V,half)):rows.update(values)
    counts=[pair(U,B1),pair(U,half),pair(V,B1),pair(V,half)]
    def row(k):
        u,h,v,t=[s[k] for s in counts]
        return u+h,v-h+t,-t
    fail=min(k for k in rows if row(k)!=(1,0,0))
    assert fail==2*p and row(fail)==(0,1,-1)
    def L(k):
        return int(k in B1 or k in half)-sum(k-y in Z for y in U if y)
    assert L(p+l-i)==-1 and L(p+d+l)==1 and l-2*r not in Z
    # The integer option in the equality case already fails cross saturation.
    assert p+d+l in B1 and p+d-r in half
    cross=q+d+(p+d+l)
    assert cross==p+j+(p+d-r)<3*p
    return dict(p=p,q=q,i=i,j=j,d=d,c=c,D=D,units=sorted(B1),
                below_p=sorted(Z),fractional=sorted(half),
                first_bad_row=fail,first_coeff=row(fail),cross_conflict=cross)

def checks():
    # The rational interval isolates a, as X^3+X is strictly increasing.
    lo,hi=Fraction(682,1000),Fraction(683,1000)
    assert lo**3+lo<1<hi**3+hi and lo*(3-2*hi)>1
    return dict(rows=check_rows(),bounds=relaxation(),boundary=boundary(),projection=projection())

if __name__=='__main__':
    data=checks()
    out=json.dumps(data,indent=1,sort_keys=True)+'\n'
    if '--save' in sys.argv:Path(__file__).with_name('controls.json').write_bytes(out.encode())
    print(out,end='')
