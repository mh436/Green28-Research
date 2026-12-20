"""Enumerate simple directed cycles of the two-step graph without a predetermined order."""
from collections import Counter
from itertools import combinations,product
from math import gcd
from pathlib import Path
import json

def loops(e,z,y):
    # First vertex is minimum. Only enumerate translates with minimum zero.
    def dfs(path):
        for nxt in (path[-1]+z,path[-1]-y):
            if not nxt:
                yield path
            elif 0<nxt<e and nxt not in path:
                yield from dfs(path+(nxt,))
    yield from dfs((0,))

def check():
    count=Counter()
    examples={}
    for z,y in product(range(1,15),repeat=2):
        m=y+z
        g=gcd(y,z)
        L=m//g
        for loop in loops(15,z,y):
            count['cycles_at_min_zero']+=1
            count['all_translates']+=15-max(loop)
            n=len(loop)
            assert L==n
            assert sum(v+z==w for v,w in zip(loop,loop[1:]+(0,)))==y//g
            diffs={abs(i-j) for i,j in combinations(loop,2)}
            assert set(range(g,m,g))<=diffs and m not in diffs
            if max(loop)>m-g:
                examples.setdefault('not_progression',dict(z=z,y=y,path=loop))
                count['nonuniform_cycles']+=1
            for t in range(1,n):
                R=t*z%m
                D=[loop[(i+t)%n]-loop[i] for i in range(n)]
                assert R in D and R-m in D and sum(D)==0
                assert all((D[i]-D[i-1]) in (0,m,-m) for i in range(n))
                count['signed_slices']+=1
    assert examples
    return dict(counts=count,examples=examples)

def window():
    out=Counter()
    for d,r in product(range(1,10),repeat=2):
        b=2*r
        e=b+d
        S=e+d
        for c in (S,S+e-1):
            for three in combinations(range(1,c+1),3):
                vertices=(0,)+three
                if any(vertices[i+1]-vertices[i]<e for i in range(3)):
                    pass
                else:raise AssertionError
                out['four_sets']+=1
        for j in range(1,S):
            for l in range(1,j+d+1):
                assert l-j<=d<e and S+l<4*S
                assert l+d-(l-j+d)==j
                if l==j+d:out['last_position']+=1
                if l-j+d<0:out['negative']+=1
                out['placements']+=1
    for flags in product((0,1),repeat=6):
        active=[edge for edge,bit in zip(combinations(range(4),2),flags) if bit]
        if len({p for p,q in active})!=len(active) or len({q for p,q in active})!=len(active):continue
        if len(active)<3:continue
        assert active==[(0,1),(1,2),(2,3)]
        out['only_chain']+=1
    return out

if __name__=='__main__':
    if not __debug__:raise SystemExit('assertions disabled')
    result=json.dumps(dict(rotation=check(),window=window()),indent=2,sort_keys=True)
    print(result)
    Path(__file__).with_suffix('.json').write_bytes((result+'\n').encode())
