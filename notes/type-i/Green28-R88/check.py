"""Independent exact replay, with raw inverse coefficients in variables x^g, x^v.
No assumption on the width of U. The late-slot reduction is proved in ladder.md.
"""
from itertools import product
from collections import Counter
from math import comb
import json

words={}
for z in product([0,1],repeat=6):
    tau=tuple(sum(z[i] for i in col) for col in ((0,1,2),(1,3,4),(2,4,5)))
    if max(tau)<=1:
        code=sum(bit<<i for i,bit in enumerate(z))
        words[code]=(tau,sum(tau),z[0]+z[2]+z[5])
def F(x):return words[x][1]
def G(x):return words[x][2]
def inverse(q,i,j):
    n=i+j
    return ((-1)**n)*comb(q+n-1,n)*comb(n,i)
# n, n-g, n-v, n-2g, n-g-v, n-3g. The remaining monomials have negative indices.
offsets=[(0,0),(1,0),(0,1),(2,0),(1,1),(3,0)]
pairs=[(i,j) for i,a in enumerate(offsets) for j,b in enumerate(offsets[:i])
        if (a[0]-b[0],a[1]-b[1]) in [(1,0),(0,1),(1,-1),(-1,1)]]
def vector(q,shift):
    return [inverse(q,k-shift[0],l-shift[1]) if k>=shift[0] and l>=shift[1] else 0 for k,l in offsets]
def dot(p,v):return sum(x*y for x,y in zip(p,v))
l=vector(1,(0,0))
la=vector(1,(1,0))
lb=vector(1,(0,1))
y,ya,yb=[vector(2,x) for x in offsets[:3]]
def check_start():
    stats=Counter()
    keep=[]
    bad=[]
    # Impose Y_(n-v)=0 before selecting the other words.
    for bj,hj in product(words,repeat=2):
        if hj&bj or G(hj)>1 or F(bj)!=2*F(hj):continue
        for a,c,w in product(words,repeat=3):
            if G(w)>1 or G(c)<G(w):continue
            if dot(ya,[0,F(a),F(bj),F(c),F(hj),F(w)]):continue
            for n in words:
                row=(n,a,bj,c,hj,w)
                if any(row[i]&row[j] for i,j in pairs):continue
                f=list(map(F,row))
                if any(dot(v,f) for v in (y,ya,yb)):continue
                g=list(map(G,row))
                if min(dot(la,g),dot(lb,g))<0 or dot(l,g)>=0:continue
                stats["without_H_or_early_W"]+=1
                good=all(dot(l,v)==0 for v in zip(*(words[x][0] for x in row)))
                if good:stats['with_H']+=1
                if any(G(x)==0 and F(x)==1 for x in [w,hj]):continue
                if not good:
                    if dot(l,g)<-1 or dot(la,g)<1 or not G(c):bad.append(row)
                    continue
                assert dot(l,g)==-1 and dot(la,g)==1 and G(c)
                keep.append(row)
    assert sorted(keep)==[(0,1,0,4,0,32),(0,32,0,4,0,1)]
    assert bad
    return dict(stats=stats,starts=sorted(keep),failure_without_H=sorted(bad))
def step():
    keep=[]
    for a,c,t in product(words,repeat=3):
        if a&c or c&t or not G(c):continue
        if F(c)!=2*F(t) or G(t)>1 or (F(t)==1 and G(t)==0):continue
        if G(t) and G(c)!=1:continue
        if any(x-y+z for x,y,z in zip(*(words[q][0] for q in (a,c,t)))):continue
        assert G(a)>0 and G(c)==G(t)
        keep.append((t,c,a))
    assert sorted(keep)==[(1,4,32),(32,4,1)]
    return sorted(keep)
def edges():
    # The G-only part of (4) when L_(g+j)=0. Mask the three slots at
    # t-S,t,t+S by five shared bits indexed -3,-2,-1,0,1 in units of S.
    counted=0
    for low,high in product(range(32),repeat=2):
        if low&high:continue
        for m in (7,14,28):
            if not low&m or not high&m:continue
            if m==14 or not low&14:
                assert high&14
                counted+=1
    return counted
out=dict(number_of_words=len(words),offsets=offsets,forbidden_pairs=pairs,
         inverse=dict(l=l,la=la,lb=lb,y=y,ya=ya,yb=yb),
         negative=check_start(),propagation=step(),local_overlap_checks=edges())
print(json.dumps(out,sort_keys=True,indent=2))
