"""Independent exact calculation for the binary projection lemma. Standard library."""
from itertools import product
from random import Random
def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return tuple(p)
def add(*p):
    a=[0]*max(map(len,p))
    for v in p:
        for i,x in enumerate(v):a[i]+=x
    return trim(a)
def mul(a,b):
    z=[0]*(len(a)+len(b))
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return trim(z)
def scale(c,a):return trim(c*x for x in a)
def rev(a,width):
    assert len(a)<=width
    return (0,)*(width-len(a))+tuple(reversed(a))
def norm(t,b,x,y):return x*x+t*x*y+b*y*y
def bits(a):return all(i in (0,1) for i in a)
def patch(F,G,H,T,k,m):
    D=mul(F,G);Q=mul(F,H);R=mul(T,H)
    assert Q==mul(T,G) and mul(D,R)==mul(Q,Q)
    s=k-1;b=m+1;P=add(D,scale(s,Q),scale(b,R))
    n=max(map(len,(F,G,H,T)))+2
    Y=add(mul(F,rev(H,n)),mul(T,rev(G,n)),scale(s,mul(T,rev(H,n))))
    X=add(mul(F,rev(G,n)),scale(-b,mul(T,rev(H,n))))
    w=2*n-1
    z=add(scale(2,mul(X,rev(X,w))),scale(2*b,mul(Y,rev(Y,w))),scale(s,mul(X,rev(Y,w))),scale(s,mul(Y,rev(X,w))))
    assert z==scale(2,mul(P,rev(P,w)))
    assert norm(s,b,sum(X),sum(Y))==sum(P)**2
    assert sum(norm(s,b,x,y) for x,y in zip(rev(X,w),rev(Y,w)))==sum(i*i for i in P)
    return P,Y
def masks(U,V,L,k,m):
    G=add(U,scale(-k,V)); F=mul(L,G); T=mul(L,V); H=V
    P,Y=patch(F,G,H,T,k,m)
    if 4*(m+1)>(k-1)**2 and len(V)<len(U) and 1 in V and V[0]==0:
        assert Y and not bits(P)
    return P
def test():
    rng=Random(42026)
    for _ in range(2048):
        pol=lambda:trim(rng.randint(-2,2) for j in range(rng.randint(1,7)))
        a,b,c,d=pol(),pol(),pol(),pol()
        patch(mul(a,c),mul(b,c),mul(b,d),mul(a,d),rng.randint(-6,6),rng.randint(-5,8))
    count=0
    for n in range(2,6):
        for letters in product(range(3),repeat=n-1):
            if 2 not in letters:continue
            U=(1,)+tuple(int(x==1) for x in letters)+(1,)
            V=trim([0]+[int(x==2) for x in letters])
            for k in range(-3,4):
                for m in range(-1,4):
                    if 4*(m+1)<=(k-1)**2:continue
                    for L in [(1,),(1,-1,1),(1,0,-1,1)]:
                        masks(U,V,L,k,m);count+=1
    assert masks((1,0,1),(0,1),(1,0,-1,0,1),-1,0)==(1,0,1,0,0,0,1,0,1)
    assert masks((1,),(0,1),(1,),-1,1)==(1,0,1)
    return 2048,count
if __name__=='__main__':print(test())
