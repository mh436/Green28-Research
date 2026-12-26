"""Second implementation. Base 64 encodes autocorrelation, no carries for D<=48.
Generate heavy masks independently, test all terms in the indicated prefix without
the early-row or unit-hop pruning of four.py. Direct convolution plus a power-series
quotient is used, with a different sign test in the cubic field.
"""
import json,sys,hashlib
from collections import defaultdict, Counter
from itertools import combinations
from functools import lru_cache
if not __debug__:raise RuntimeError
def positions(x):
    while x:
        t=x&-x
        yield t.bit_length()-1
        x-=t
def encode(X):return sum(64**i for i in positions(X))
def reflect(x,h):return int(format(x,'0%db'%(h+1))[::-1],2)
def of(S):return sum(1<<i for i in S)
@lru_cache(maxsize=2)
def classes(w,k):
    assert w<63
    groups=defaultdict(list)
    for v in combinations(range(1,w),k-2):
        a=1+(1<<w)+of(v)
        b=reflect(a,w)
        if a>b:continue
        slot=groups[encode(a)*encode(b)]
        slot.append(a)
        if a!=b:slot.append(b)
    return [g for g in groups.values() if len(g)>1]
def gen(D,k,m):
    # Select q first and then vary actual first-gap positions.
    high=1<<D
    for q in range(1,D+1):
        if 4*q+5<=D:continue
        for p in range(1,q):
            w=D-p-q
            if q*2>3*p or w+1<k or D+1<2*(k+p):continue
            for group in classes(w,k):
                for x in group:
                    V=x<<p
                    for y in group:
                        W=y<<q
                        if V&W or x==y:continue
                        d=((x^y)&-(x^y)).bit_length()-1
                        j=d+2*q
                        if j>p*5:continue
                        if V<<p&W:
                            if any(i<3*p or D-i<2*p for i in positions(V<<p&W)):continue
                        if W<<q&V:
                            if any(i<3*q or D-i<2*q for i in positions(W<<q&V)):continue
                        ban=V|W|(1<<j)|(V<<p)|(W<<q)|(W>>p)|(V>>q)
                        if ban&(1|high):continue
                        pool=range(1,D)
                        if x==reflect(y,w):
                            if D%2 and m%2:continue
                            off=high+1+((1<<(D//2)) if m%2 else 0)
                            if off&ban:continue
                            pool=[u for u in range(1,(D+1)//2) if not ((1<<u)|(1<<(D-u)))&ban]
                            options=(off+of(A)+of(D-t for t in A) for A in combinations(pool,(m-2)//2))
                        else:
                            pool=[u for u in pool if not (1<<u)&ban]
                            options=(high+1+of(A) for A in combinations(pool,m-2))
                        for U in options:
                            if (U<<p|U<<q)&U:continue
                            if (U^x)&((1<<(j-2*p))-1):continue
                            if (U^y)&((1<<(j-2*q))-1):continue
                            A=list(positions(U))
                            if (2*k*sum(A))%m:continue
                            if encode(U)*encode(reflect(W,D))!=encode(V)*encode(reflect(U,D)):continue
                            assert len(A)==m and A[-1]==D and A[0]==0
                            yield A,list(positions(V)),list(positions(W))
@lru_cache(maxsize=20000)
def sgn(x):
    if not any(x):return 0
    u,v,w=x
    # Isolate the positive cubic root by bisection with a dyadic enclosure.
    l=0
    for r in range(1,255):
        h=1<<r
        l=2*l
        if (l+1)**3+(l+1)*h*h<h**3:l+=1
        a=(u*h+v*l)*h+w*l*l
        e=abs(v)*h+abs(w)*(2*l+1)
        if abs(a)>e:return 1 if a>0 else -1
    raise AssertionError('inconclusive sign')
one=1,0,0
zero=0,0,0
def factor(U,V,W):
    def prod(A,B):
        return {t:sum(A[x]*B[t-x] for x in A if t-x in B) for t in {i+j for i in A for j in B}}
    def N(T):
        a=Counter(U); b=Counter(T)
        ans=Counter(prod(prod(a,a),a))
        ans.update(prod(prod(b,b),a))
        ans.update(prod(prod(b,b),b))
        return ans
    n=N(V);t=N(W)
    ans=[1]
    for i in range(1,2*U[-1]+1):
        ans.append(t[i]-sum(n[j]*ans[i-j] for j in n if 0<j<=i))
    return [(i,s) for i,s in enumerate(ans) if i and s]
def prefix(U,V,W,only_F=False,budget=100000):
    D=U[-1]
    r=[] if only_F else factor(U,V,W)
    seen=0
    # future payments, and future bits of H minus F
    def branch(j,paid,out):
        nonlocal seen
        seen+=1
        if seen>budget or j>2*D:return True
        cost=paid[j]
        for bit in ((1,) if j==0 else (0,1)):
            if bit+out[j] not in (0,1):continue
            b=bit-cost[0],-cost[1],-cost[2]
            if sgn(b)<0:continue
            z=paid.copy() if any(b) else paid
            if any(b):
                a=(b[2],b[0]-b[2],b[1])
                valid=True
                for c,X in ((b,U),(a,V)):
                    for i in X:
                        h=j+i
                        u=z[h]
                        v=u[0]+c[0],u[1]+c[1],u[2]+c[2]
                        if sgn((1-v[0],-v[1],-v[2]))<0:
                            valid=False
                            break
                        z[h]=v
                    if not valid:break
                if not valid:continue
            o=out.copy() if bit else out
            if bit:
                for i,val in r:
                    if j+i<=2*D:o[j+i]+=val
            if branch(j+1,z,o):return True
        return False
    return branch(0,[zero]*(3*D+1),[0]*(2*D+1)),seen
def replay(top=36,k4=False,*,quick=False):
    assert top<=48
    nodes=0;worst=0;rows=[]
    for D in range(1,top+1):
        for k in range(4,(D-1)//2+1):
            if k4 and k!=4:continue
            for m in range(2,D+2-2*k):
                if (m*30>=7*k and m*10<=11*k) or 27*m>=35*k:continue
                for U,V,W in gen(D,k,m):
                    rows.append([U,V,W])
                    if quick:continue
                    valid,n=prefix(U,V,W)
                    worst=max(worst,n);nodes+=n
                    if valid:
                        valid,n=prefix(U,W,V)
                        worst=max(worst,n);nodes+=n
                    assert not valid,(D,U,V,W)
        if D%5==0:print('span',D,len(rows),'masks',nodes,'prefixes',flush=True)
    code=hashlib.sha256(json.dumps(sorted(rows),separators=(',',':')).encode('ascii')).hexdigest()
    print('D <=',top,'k=4 only',k4,'size',len(rows),'hash',code,'nodes',nodes,'maximum',worst,flush=True)
    return (len(rows),code,nodes,worst)
if __name__=='__main__':
    top=int(sys.argv[1]) if len(sys.argv)>1 else 36
    result=replay(top,'--four' in sys.argv,quick='--masks-only' in sys.argv)
    if top==36 and '--four' not in sys.argv:
        assert result[:2]==(27386,'ec44a00af5abf8cf2da4f157ec919eece31332f1a7d4681dc2945c0515c9c14f')
