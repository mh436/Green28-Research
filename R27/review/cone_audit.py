"""Independent, exact support audit for Green-28. Python 3.10+ stdlib, no Lean, SAT, or LP solver.
The output gives one integer witness for every surviving order and unit pattern.
Positive real gaps of arbitrary size are admitted throughout. See proof.md.
"""
from __future__ import annotations
import argparse, json, math, sys, time
from collections import Counter
from itertools import combinations, product
from functools import lru_cache
from pathlib import Path

if not __debug__:
    raise SystemExit("Use Python without -O")

# A ray is stored in cumulative coordinates z=(0,z1,...,zh).
# Its bitset marks which successive increments are strictly positive.
def cut(rays, f, append):
    """Intersect with f=0, or append f as a new nonnegative gap.
    Keep a generating set by pairing every positive ray with every negative ray.
    A missing positive gap across all generators means strict feasibility failed.
    """
    if append and max(f) <= 0:
        return ()
    if not append and not any(f):
        return rays
    plus, minus, keep = [], [], []
    bit = 1 << (len(rays[0][0])-1)
    for (z,bits),d in zip(rays,f):
        if d > 0:
            plus.append((z,bits,d))
            if append:
                keep.append((z+(z[-1]+d,),bits | bit))
        elif d < 0:
            minus.append((z,bits,-d))
        else:
            keep.append((z+(z[-1],) if append else z,bits))
    for u,ub,a in plus:
        for v,vb,b in minus:
            w = tuple(b*x+a*y for x,y in zip(u,v))
            fac=math.gcd(*w)
            if fac>1:
                w=tuple(x//fac for x in w)
            keep.append((w+(w[-1],) if append else w,ub|vb))
    bits=0
    for _,mask in keep:
        bits |= mask
    if bits != (2*bit if append else bit)-1:
        return ()
    # Optional removal of non-extreme rays. All constraints are homogeneous
    # equalities in nonnegative gaps. Distinct extreme rays have incomparable
    # supports, so keep one representative of each minimal support.
    if len(keep)>1 and plus and minus:
        out=[]
        for z,mask in sorted(keep,key=lambda t:t[1].bit_count()):
            if not any(prev & mask == prev for _,prev in out):
                out.append((z,mask))
        return tuple(out)
    return tuple(keep)


@lru_cache(24000)
def extend(rays, equations):
    """For a new rank impose all its known equalities z_new=z_i+z_j."""
    if not equations:
        m = len(rays[0][0]) if rays else 1
        return tuple((z+(z[-1],),bits) for z,bits in rays) + (((0,)*m+(1,),1<<(m-1)),)
    for n,(i,j) in enumerate(equations):
        if not rays: return ()
        f=[z[i]+z[j]-z[-1] for z,_ in rays]
        rays=cut(rays,f,n==0)
    return rays


def masks(n):
    for v in product((0,1),repeat=n-2):
        if 0 in v:
            yield (1,)+v+(1,)


def weight_contradiction(a,b,rows):
    # For x+y=1, a second class x*v+u*y=1 with 0<u,v<1 is impossible.
    for i,g in enumerate(rows):
        if len(g)!=2: continue
        for (x,j),(k,y) in (g,g[::-1]):
            if a[x] or not b[j] or not a[k] or b[y]: continue
            for z,d in enumerate(rows):
                if len(d)==2:
                    for (u,v),(p,q) in (d,d[::-1]):
                        if u==x and q==y and not b[v] and not a[p]:
                            return [i,z]
    return None


def scan(r,c,s):
    counts=Counter()
    flags=[]
    # Both endpoints of each normalized factor have coefficient 1.
    # Any path strictly increases in occupied output rank. Nonunit cells
    # on such a path use ranks disjoint from all unit pairs.
    for a,b in product(masks(r),masks(c)):
        singles = sum(a)*sum(b)
        if singles>=s or r*c+singles<2*s:continue
        dp=[0]*c
        for x in a:
            for j,y in enumerate(b):
                dp[j]=max(dp[j], dp[j-1] if j else 0)+(1-x*y)
        if singles+dp[-1] <= s:
            flags.append((a,b))
    counts['patterns']=len(flags)
    if not flags:
        return dict(r=r,c=c,counts=dict(counts),tables=[])
    allmask=(1<<len(flags))-1
    units=[[0]*c for _ in range(r)]
    pairs={}
    touched={}
    for id,(a,b) in enumerate(flags):
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                if x*y:units[i][j]|=1<<id
        # First and last fractional contacts consist of the two axis cells,
        # using each end as its own origin.
        for e in [0,1]:
            i,j=(a.index(0),b.index(0)) if e==0 else (r-1-a[::-1].index(0),c-1-b[::-1].index(0))
            pt=tuple(sorted(((e*(r-1),j),(i,e*(c-1)))))
            pairs[pt]=pairs.get(pt,0) | (1<<id)
            for cell in pt:
                touched[cell]=touched.get(cell,0) | (1<<id)
    end=(c,)*r
    @lru_cache(None)
    def moves(st):
        frontier=tuple((i,j) for i,j in enumerate(st) if j<c and (not i or j<st[i-1]))
        opts=[]
        for count in range(1,len(frontier)+1):
            for group in combinations(frontier,count):
                nxt=list(st)
                excluded=0
                for i,j in group:
                    nxt[i]+=1
                    excluded|=touched.get((i,j),0)
                    if count>=2:excluded|=units[i][j]
                ok=allmask if count>=2 else units[i][j]
                ok &= ~excluded | pairs.get(group,0)
                if ok:
                    opts.append((group,tuple(nxt),ok))
        return opts
    @lru_cache(None)
    def suffix(st,k):
        if k==0:return allmask if st==end else 0
        if r*c-sum(st)<k or any((r-i+c-j-1)>k for i,j in enumerate(st) if j<c):return 0
        good=0
        for group,nxt,mask in moves(st):
            good |= mask & suffix(nxt,k-1)
        return good
    out=[]
    def visit(st,h,x,y,flags_left,rays,rows):
        counts['visits']+=1
        if h==s:
            assert st==end and flags_left.bit_count()==1
            a,b=flags[flags_left.bit_length()-1]
            z=list(map(sum,zip(*(q for q,_ in rays))))
            fac=math.gcd(*z)
            z=[t//fac for t in z]
            assert len(z)==s and all(u<v for u,v in zip(z,z[1:]))
            X=[z[t] for t in x];Y=[z[t] for t in y]
            assert len(X)==r and len(Y)==c
            assert sum(map(len,rows))==r*c and len(rows)==s
            for t,gr in enumerate(rows):
                for i,j in gr:
                    assert X[i]+Y[j]==z[t] and bool(a[i]*b[j])==(len(gr)==1)
            assert sorted({u+v for u in X for v in Y})==z
            proof=weight_contradiction(a,b,rows)
            counts['geometric']+=1
            counts['two_rows' if proof else 'further']+=1
            out.append(dict(X=X,Y=Y,unitsX=a,unitsY=b,ray_count=len(rays),sums=z,obstruction=proof))
            return
        for group,nxt,ok in moves(st):
            mask=flags_left & ok
            if not mask: continue
            mask &= suffix(nxt,s-h-1)
            if not mask: continue
            x1,y1=x,y
            eqs=[]
            for i,j in group:
                if not i:
                    assert j==len(y)
                    y1=y+(h,)
                elif not j:
                    assert i==len(x)
                    x1=x+(h,)
                else:
                    eqs.append((x[i],y[j]))
            rs=extend(rays,tuple(eqs))
            if not rs:
                counts['cut']+=1
                continue
            # If some unselected minimal interior cell has already been
            # forced below or at this rank on every ray, no completion exists.
            if any(i and j and j<nxt[i-1] and j<len(y1) and i<len(x1)
                   and all(z[x1[i]]+z[y1[j]]<=z[-1] for z,_ in rs)
                   for i,j in enumerate(nxt)):
                counts['future']+=1
                continue
            visit(nxt,h+1,x1,y1,mask,rs,rows+(group,))
    start=(1,)+(0,)*(r-1)
    valid=suffix(start,s-1)
    counts['viable_masks']=valid.bit_count()
    if valid:
        visit(start,1,(0,),(0,),valid,(),(((0,0),),))
    suffix.cache_clear()
    moves.cache_clear()
    return dict(r=r,c=c,counts=dict(counts),tables=out)

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('s',type=int)
    ap.add_argument('output',type=Path)
    ap.add_argument('--pair',nargs=2,type=int)
    ap.add_argument('--no-diameter',action='store_true')
    args=ap.parse_args()
    s=args.s
    cases=[args.pair] if args.pair else [(r,c) for r in range(3,s) for c in range(r,s-1-r) if args.no_diameter or c+2*r<=s+2]
    result=[]
    start_time=time.perf_counter()
    for r,c in cases:
        current=scan(r,c,s)
        result.append(current)
        print(r,c,current['counts'],round(time.perf_counter()-start_time,2),flush=True)
    totals=sum((Counter(case["counts"]) for case in result),Counter())
    obj=dict(s=s,pairs=len(cases),one_corner=not args.no_diameter,counts=totals,coverage=result)
    args.output.write_text(json.dumps(obj,indent=2)+'\n',encoding='utf-8')
    print('Summary',len(cases),dict(totals))
