"""Verify full rank in the row hyperplane and certify rational ratio intervals."""
from pathlib import Path
from fractions import Fraction as F
from math import gcd,lcm
import sys,json
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from obstruction import verify
if not __debug__:raise ValueError
exps=[(i,d-i) for d in range(4) for i in range(d,-1,-1)]
def group(i,j):
    a,b=exps[i];u,v=exps[j]
    return tuple(sorted([a+v,b+u]))
first={}
pairs=[]
for i in range(10):
    for j in range(i,10):
        t=first.setdefault(group(i,j),(i,j))
        if (i,j)!=t:pairs.append((i,j,*t))
assert len(first)==16 and len(pairs)==39
def phi(x):
    return x+[x[i]*x[j]-x[u]*x[v] for i,j,u,v in pairs]
def hyperplane():
    # (c*c-h*h) - (c-h), c=z+s+l, h=z+r+j.
    C,H=[int(i in (0,3,6)) for i in range(10)],[int(i in (0,5,9)) for i in range(10)]
    R=[h-c for h,c in zip(H,C)]+[(1+(i!=j))*(C[i]*C[j]-H[i]*H[j]) for i,j,u,v in pairs]
    assert any(R)
    def chk(x):
        c=sum(u*v for u,v in zip(x,C));h=sum(u*v for u,v in zip(x,H))
        assert sum(u*v for u,v in zip(R,phi(x)))==c*c-h*h-c+h
    for i in range(10):
        e=[int(t==i) for t in range(10)]
        chk(e)
        for j in range(i,10):
            f=e.copy();f[j]+=1;chk(f)
    return R
def rhs(i):
    return [int(p+q==i) for p,q in exps]+[0]*39
def inverse(rows):
    basis=[phi(row[1:]) for row in rows]
    H=hyperplane()
    assert len(basis)==48
    assert all(sum(v*w for v,w in zip(x,H))==0 for x in basis+[rhs(i) for i in range(4)])
    # The independent variable is x=m/k. The right side is
    # x^3 rhs(0) + x^2 rhs(1) + x rhs(2) + rhs(3).
    A=[list(r) for r in zip(*basis,*(rhs(i) for i in range(4)))]
    d=1
    for j in range(48):
        pivot=next(i for i in range(j,49) if A[i][j])
        A[j],A[pivot]=A[pivot],A[j]
        a=A[j][j]
        for i in range(j+1,49):
            t=A[i][j]
            for k in range(j+1,52):
                q,r=divmod(a*A[i][k]-t*A[j][k],d)
                assert not r
                A[i][k]=q
        d=a
    assert all(v==0 for v in A[-1][48:])
    W=[]
    for t in range(4):
        a=[F(0)]*48
        for j in reversed(range(48)):
            a[j]=(A[j][48+t]-sum((a[i]*A[j][i] for i in range(j+1,48)),F(0)))/A[j][j]
        assert [sum(v*r for v,r in zip(a,x)) for x in zip(*basis)]==rhs(t)
        W.append(a)
    return list(zip(*W))
def poly(p,x):
    u,v,w,z=p
    return ((u*x+v)*x+w)*x+z
def prime(p,x):
    u,v,w,_=p
    return (3*u*x+2*v)*x+w
def good(W,l,r):
    assert l<r
    for p in W:
        y=poly(p,l);z=poly(p,r)
        if min(y,z,3*y+(r-l)*prime(p,l),3*z-(r-l)*prime(p,r))<=0:return False
    return True
def near(W,t):
    # Only locate certified intervals; this is not an optimality claim.
    ans=[]
    for d in [-1,1]:
        low,high=0,1000000
        while low+1<high:
            test=(low+high)//2
            u=t+d*F(test,10**7)
            if good(W,min(t,u),max(t,u)):low=test
            else:high=test
        ans.append(t+d*F(low,10**7))
    return ans
if __name__=='__main__':
    for m,k in [(5,4),(7,6),(2,12)]:
        d=json.loads((root/f'bounded{m}-{k}.json').read_bytes())
        assert verify(d)[:2]==(m,k)
        W=inverse(d['rows'])
        t=F(m,k)
        assert all(poly(p,t)*d['factor']*k**3==row[0] for p,row in zip(W,d['rows']))
        l,r=near(W,t)
        assert l<t<r and good(W,l,t) and good(W,t,r)
        print(m,k,'rank 48; certified m/k interval',l,r,'approx.',float(l),float(r))
