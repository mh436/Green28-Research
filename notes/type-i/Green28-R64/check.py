from itertools import permutations
from collections import Counter
import json

def grids(S,x,m,j0=0,prefix=()):
    u=S+x
    def recur(z,l):
        i=len(z)
        if i==m:
            yield z,l
            return
        def v(w,j):return w[j] if 0<=j<len(w) else 0
        for c in ((prefix[i],) if i<len(prefix) else ((1,) if i==j0 else (0,1))):
            if c and any(v(z,i-d) for d in (S,u,2*u)):continue
            t=c+v(z,i-S)+v(z,i-2*S)-v(l,i-u)-v(l,i-2*u)
            if t>=0:
                yield from recur(z+(c,),l+(t,))
    return recur((),())

def block(z,j,S,u):
    return tuple(next(r for r in range(3) if j+r*u>=c*S and z[j+r*u-c*S]) for c in range(3))


def transitions():
    out={}
    for a in [(0,2,1),(2,1,0),(1,0,2)]:
        opts=[(''.join(map(str,b)),k) for b in permutations(range(3)) for k in (-1,0,1)
              if (b[0]+k,b[1]+k)==a[1:]]
        assert all(b in ('021','210','102') for b,k in opts)
        out[''.join(map(str,a))]=opts
    assert all(k<=0 or all(t<=0 for c,t in out[b]) for v in out.values() for b,k in v)
    return out

def check(S,x,z,l,ct):
    u=S+x
    m=len(z)
    def at(w,j):return w[j] if j>=0 else 0
    for j in range(m-2*u):
        if not l[j]:continue
        assert l[j]==1
        t=block(z,j,S,u)
        assert sorted(t)==[0,1,2]
        if j+2*u+x<m:
            assert t in [(0,1,2),(1,2,0),(2,0,1)]
        else:assert t not in [(1,0,2),(2,1,0)]
        ct[''.join(map(str,t))]+=1
    T=m-u-x
    A,C,F=[[l[i]*at(z,i-k*S) for i in range(T)] for k in range(3)]
    M=C[S:]
    for j in range(T):
        assert F[j]==at(C,j-S)
        assert z[j]==A[j]+at(C,j-2*u)+at(F,j-u)
    for j in range(len(M)):
        assert M[j] in (0,1) and M[j]<=z[j]
        assert M[j]==sum(z[i]-at(z,i-x) for i in range(j,-1,-3*u))
        assert A[j]-at(A,j-x)==M[j]-at(M,j-3*u+2*x)
        if at(z,j-x) and not z[j]:
            assert j>=3*u and z[j-3*u] and z[j-2*x]
            ct['fall']+=1
        if z[j] and not at(z,j-x):ct['rise']+=1

def main():
    ct=Counter()
    runs=[]
    for S,x,k in [(7,3,7),(8,3,7),(10,4,4),(6,2,4),(5,2,4)]:
        n=0
        for z,l in grids(S,x,k*(S+x)):
            check(S,x,z,l,ct);n+=1
        runs.append([S,x,k,n])
    # Deliberate cut. The last complete block is reversed. No H,Y or true product is asserted.
    support=[0,2,3,4,6,12,15]
    S,x,n=10,4,35
    p=tuple(int(i in [2*t for t in support]) for i in range(n))
    z,l=next(grids(S,x,n,prefix=p))
    check(S,x,z,l,ct)
    assert l[6]==1 and block(z,6,S,14)==(0,2,1)
    assert not list(grids(S,x,39,prefix=p))
    # A second relaxed grid refutes the stronger claim M[j] forces M[j+3u-2x]=0.
    r2=[0,6,12,18,24,30,36,42,45,48,51,54,60,66,72,78,84,90,96]
    z2,l2=next(grids(26,12,266,prefix=tuple(int(i in [2*k for k in r2]) for i in range(266))))
    check(26,12,z2,l2,Counter())
    assert z2[0] and z2[90] and l2[26] and l2[26+90]
    return dict(double_start=[0,90],transitions=transitions(),grids=runs,counts=dict(sorted(ct.items())),
                edge=dict(S=S,x=x,cut=n,Z=[i for i,b in enumerate(z) if b],
                          starts=[i for i,b in enumerate(l) if b],orientation='021',extensions_to_39=0))
if __name__=='__main__': print(json.dumps(main(),indent=1))
