"""Exhaustive ordered E graphs for golden small multiplicities, no coordinate cutoff."""
from itertools import combinations, product
from collections import Counter
from functools import lru_cache
from fractions import Fraction
import json

def basis(rows,n):
    a=[list(map(Fraction,r)) for r in rows]; rank=0; piv=[]
    for k in range(n):
        t=next((i for i in range(rank,len(a)) if a[i][k]),None)
        if t is None: continue
        a[rank],a[t]=a[t],a[rank]
        p=a[rank][k];a[rank]=[z/p for z in a[rank]]
        for i,r in enumerate(a):
            if i!=rank and r[k]:
                z=r[k];a[i]=[b-z*c for b,c in zip(r,a[rank])]
        piv.append(k);rank+=1
    return a[:rank],piv

@lru_cache(None)
def rays(eqs,n):
    A,piv=basis(eqs,n); rank=len(piv); vectors=[]
    # Every extreme nonnegative ray uses a minimally dependent set of columns.
    # Extend it with independent columns to a rank+1 tuple of rank exactly rank.
    for cols in combinations(range(n),rank+1):
        B,p=basis([[r[c] for c in cols] for r in A],len(cols))
        if len(p)!=rank:continue
        q,=(c for c in range(len(cols)) if c not in p)
        x=[0]*n;x[cols[q]]=1
        for j,k in enumerate(p):x[cols[k]]=-B[j][q]
        if min(x)>=0:vectors.append(x)
    if not vectors or any(all(x[i]==0 for x in vectors) for i in range(n)): return ()
    return tuple(tuple(sum(x[:i]) for i in range(n+1)) for x in vectors)

def diff(a,b):return tuple(x-y for x,y in zip(a,b))
def examine(W,pred,succ,stats,shapes):
    n=len(pred)
    forks=[j for j,s in enumerate(succ) if len(s)==2]
    matching=[[(j,w) for w in W if set(pred[w])==set(succ[j])] for j in forks]
    if any(not t for t in matching):return
    for assignments in product(*matching):
        if len({w for _,w in assignments})<len(W):continue
        eq=[]
        for j,w in assignments:
            s,t=succ[j]
            eq.append(tuple(int(k<j)+int(k<w)-int(k<s)-int(k<t) for k in range(n-1)))
        vs=rays(tuple(sorted(eq)),n-1)
        if not vs: continue
        pts=tuple(zip(*vs))
        ds={diff(pts[j],pts[i]) for j,s0 in enumerate(succ) for i in s0}
        if any(diff(pts[j],pts[i]) in ds for j,s0 in enumerate(succ) for i in range(n) if i not in s0):continue
        stats['admissible_graphs']+=1
        gaps=[diff(b,a) for a,b in zip(pts,pts[1:])]
        if len(set(gaps))==1:stats['AP']+=1
        g=min(W); delta=diff(pts[g],pts[0])
        if delta in ds and tuple(-v for v in delta) in ds:stats['first_W_at_reciprocal_offset']+=1
        reciprocal=any(tuple(-c for c in d) in ds for d in ds)
        if reciprocal and (pred[0][0] not in W or pred[-1][0] not in W):stats['endpoint_eliminated']+=1;continue
        # Both ends tested by the one-early-u shift lemma.
        tags=[]
        for sign in (1,-1):
            lo=0 if sign==1 else n-1; first=min(W) if sign==1 else max(W)
            if abs(first-lo)!=1: continue
            if any(set(pr)=={lo,first} for pr in pred): continue
            tags.append(sign)
        if any(tuple(-x for x in diff(pts[first],pts[lo])) in ds
               for lo,first,sgn in [(0,min(W),1),(n-1,max(W),-1)] if sgn in tags):
            stats['symmetric_step_at_endpoint']+=1;continue
        if len(shapes)<100:shapes.add((tuple(W),tuple(tuple(x) for x in pred),len(set(gaps))==1,reciprocal,len(ds),tuple(tags)))

def graphs(n,m):
    stats=Counter();shapes=set()
    for W in combinations(range(1,n-1),m):
        pred=[None]*n;succ=[[] for _ in range(n)]
        opts={i:[p for p in combinations([j for j in range(n) if j!=i],2 if i in W else 1)
                 if i not in W or any(a in W for a in p)] for i in range(n)}
        order=sorted(range(n), key=lambda i:len(opts[i]))
        def rec(t):
            if t==n:
                if all(succ):
                    examine(W,pred,succ,stats,shapes)
                return
            i=order[t]
            for p in opts[i]:
                if any(len(succ[j])>=2 for j in p):continue
                if i not in W and any(any(z not in W for z in succ[j]) for j in p):continue
                pred[i]=p
                for j in p:succ[j].append(i)
                rec(t+1)
                for j in p:succ[j].pop()
        rec(0)
    assert not shapes
    expected={(5,3):1,(6,4):2,(6,3):10}
    assert stats['admissible_graphs']==expected[n,m]
    return {'E':n,'W':m,**stats,'survivors':len(shapes)}
if __name__=='__main__':
    print(json.dumps([graphs(a,b) for a,b in ((5,3),(6,4),(6,3))], indent=2))
