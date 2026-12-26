"""Exact arithmetic over Z[a], a^3+a=1. Standalone."""
from itertools import product
Z=(0,0,0)
O=(1,0,0)
a=(0,1,0)
b=(1,0,1)
def plus(x,y):
    return x[0]+y[0],x[1]+y[1],x[2]+y[2]
def minus(x,y):
    return x[0]-y[0],x[1]-y[1],x[2]-y[2]
def scale(x,c):
    return (x[0]*c,x[1]*c,x[2]*c)
def mul(x,y):
    p,q,r=x
    i,j,k=y
    h=r*j+q*k
    v=r*k
    return (p*i+h,p*j+q*i-h+v,p*k+q*j+r*i-v)
def square(x):
    return mul(x,x)
def dots(xs,ys):
    assert len(xs)==len(ys)
    return total(mul(i,j) for i,j in zip(xs,ys))
def total(iterable):
    x=Z
    for i in iterable:x=plus(x,i)
    return x
def approx(x):
    return x[0]+.6823278038280193*x[1]+.465571231876768*x[2]
def isolate(n):
    m=10**n
    lo,hi=0,m
    while hi-lo>1:
        k=(hi+lo)//2
        if k**3+k*m*m>m**3:hi=k
        else:lo=k
    assert lo**3+lo*m*m<m**3<hi**3+hi*m*m
    return lo,m
LO,D=isolate(30)
def sign(x):
    if x==Z:return 0
    p,q,r=x
    L=p*D**2+q*(LO+(q<0))*D+r*(LO+(r<0))**2
    if L>0:return 1
    H=p*D**2+q*(LO+(q>0))*D+r*(LO+(r>0))**2
    if H<0:return -1
    raise ArithmeticError(x)
def fmax(xs):
    it=iter(xs)
    ans=next(it)
    for x in it:
        if sign(minus(x,ans))>0:ans=x
    return ans
def absolute(x):
    return x if sign(x)>=0 else scale(x,-1)
def adj(x):
    p,q,r=x
    # multiplication matrix has rows (p,r,q), (q,p-r,r-q), (r,q,p-r)
    return ((p-r)**2+q*q-q*r, r*r-p*q, q*q-p*r+r*r)
def trans(A):
    return [list(t) for t in zip(*A)]
def matmul(A,B):
    Bt=trans(B)
    return [[dots(x,y) for y in Bt] for x in A]
def matvec(A,x):
    return [dots(v,x) for v in A]
def form(A,x):
    return dots(x,matvec(A,x))
def minor(A,idx):
    return [[A[i][j] for j in idx] for i in idx]
# Ten cubic columns indexed by exponents of V and W.
M=[(0,0),(1,0),(0,1),(2,0),(1,1),(0,2),(3,0),(2,1),(1,2),(0,3)]
def projection():
    P=[[Z]*10 for _ in range(8)]
    for i,I in enumerate(((0,3,6),(0,5,9),(1,2,3,4,5),(3,4,6,7,8))):
        for j in I:P[i][j]=O
    for i,(u,s,l) in enumerate(((1,3,6),(2,4,7),(2,5,9),(1,4,8)),4):
        P[i][u]=O
        P[i][s]=scale(a,-1)
        P[i][l]=b
    return P
def gram(MM):
    # Sum of entries for each (V,W) exponent pair after reversing the second column.
    P=projection()
    T=matmul(matmul(trans(P),MM),P)
    coeff={}
    for i,(v,w) in enumerate(M):
        for j,(v1,w1) in enumerate(M):
            pos=tuple(sorted((v+w1,w+v1)))
            coeff[pos]=plus(coeff.get(pos,Z),T[i][j])
    return [coeff[k] for k in sorted(coeff)]
def target_coeffs(lin):
    term=matvec(trans(projection()),lin)
    return [scale(total(term[j] for j,t in enumerate(M) if sum(t)==k), 3**k) for k in range(4)]
