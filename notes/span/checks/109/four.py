"""Finite checks of short span at four light and five heavy labels."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import sys,math,json,time
if not __debug__:raise RuntimeError
root=Path(__file__).resolve().parent
L=682327803828019327369483739711
R=L+1
M=10**30
assert L**3+L*M*M<M**3<R**3+R*M*M
def sign(x):
    if x==(0,0,0):return 0
    u,v,w=x
    t=u*M*M+v*(L if v>0 else R)*M+w*(L if w>0 else R)**2
    if t>0:return 1
    t=u*M*M+v*(L if v<0 else R)*M+w*(L if w<0 else R)**2
    if t<0:return -1
    raise ArithmeticError
def masks(D):
    # U contains 0,D and a centre. V has p,q as its two end gaps.
    assert D%2==0
    h=D//2
    for p in range(2,(D-2)//2+1):
        for q in range(max(p+1,(D-1)//4),min(3*p//2,D-p-3)+1):
            if D>=4*q+5:continue
            S=D-p-q
            for i,j in combinations(range(1,S),2):
                if i+j==S:continue
                left={0,i,j,S}
                right={0,S-j,S-i,S}
                d=min(left^right)
                e=d+2*(q-p)
                if 2*q+d>5*p:continue
                V={p,p+i,p+j,D-q}
                W={q,D-p-j,D-p-i,D-p}
                if V&W or h in V:continue
                for c in range(1,h):
                    if c in V or c in W:continue
                    U={0,c,h,D-c,D}
                    if min(U^left)<e or min(U^right)!=d:continue
                    yield tuple(sorted(U)),tuple(sorted(V))
def mask_norm(A,C):
    return Counter(x+y+z for x,y,z in [*product(A,A,A),*product(A,C,C),*product(C,C,C)])
def scan(U,V,upto,limit,W=None):
    D=U[-1]
    N=mask_norm(U,V)
    W=tuple(D-v for v in reversed(V)) if W is None else W
    K=mask_norm(U,W)
    terms=[(j,N[j],K[j]) for j in sorted(N.keys()|K.keys()) if 0<j<=upto]
    hi=U[1:]
    block={u-v for u in U for v in U+V if u>v}
    # On the actual product, an occupied row below 3*p has a heavy
    # contribution.  At a point of W no heavy contribution is possible.
    p=V[0]
    for w in W:
        if w<3*p:block.update(w-i for i in U+V if i<w)
    # If a b_j is positive, all rows j+u, u in U, are occupied.
    # A previous positive b_l excludes a new unit b_j when a saturated
    # sum would be counted again; for two units test all overlaps.
    unit_hops={v-u for v in U+V for u in U if v>u}
    sat_hops={v-u for v in U for u in U+V if v>u}
    light_hops={v-u for v in V for u in V if v>u}
    one=(1,0,0)
    zero=(0,0,0)
    B=[one];F=[1];H=[1]
    calls=0;depth=0
    def walk(j):
        nonlocal calls,depth
        calls+=1
        if j>upto or calls>limit:return True
        depth=max(depth,j)
        a=b=c=0
        for t in hi:
            if t>j:break
            x,y,z=B[j-t]
            a+=x;b+=y;c+=z
        for t in V:
            if t>j:break
            x,y,z=B[j-t]
            a+=z;b+=x-z;c+=y
        if a or b or c:
            target=(1-a,-b,-c)
            if j in block and target!=zero:return False
            if sign(target)<0:return False
            choices=((1,target),)
        else:choices=((0,zero),) if j in block else ((0,zero),(1,one))
        if any(j>=d and B[j-d]==one for d in sat_hops):
            if a or b or c:
                if target!=zero:return False
            else:choices=((0,zero),)
        if len(choices)>1 and (any(j>=d and B[j-d]!=zero for d in unit_hops) or
           any(j>=d and B[j-d]==one for d in light_hops)):choices=((0,zero),)
        h=0
        for i,x,y in terms:
            if i>j:break
            h+=y*F[j-i]-x*H[j-i]
        for v,z in choices:
            if not 0<=v+h<=1:continue
            B.append(z);F.append(v);H.append(v+h)
            if walk(j+1):return True
            B.pop();F.pop();H.pop()
        return False
    return walk(1),calls,depth
def check(top=48,limit=100000):
    count=[0]*5
    near=None;hard=0
    for D in range(2,top+1,2):
        for U,V in masks(D):
            count[0]+=1
            if near is None:near=[U,V]
            ans=[]
            for i,C in enumerate([V,tuple(sorted(D-v for v in V))]):
                ok,n,dep=scan(U,C,2*D,limit)
                count[-1]+=n;hard=max(hard,n)
                ans.append([n,dep])
                if not ok:count[i+1]+=1;break
            else:
                if count[3]<3:print('remains',D,U,V,ans,flush=True)
                count[3]+=1
    assert count[3]==0, count
    print('tested, forward, reverse, remaining, calls',count,'most',hard,'first',near,flush=True)
    return dict(max_D=top,counts=count,largest=hard)
if __name__=='__main__':check(*map(int,sys.argv[1:]))
