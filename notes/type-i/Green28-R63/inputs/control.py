"""Independent arithmetic controls for R60–62. Only exact integer operations.
The language in columns() is a necessary projection. It does not construct dice.
"""
from itertools import combinations, product
from collections import Counter
from pathlib import Path
import json
def columns(adj):
    # Describe masks by incidence sets. Keep all prefixes grouped by their last
    # two rows. Count with multiplicity, without shortest-path pruning.
    cells=range(8 if adj else 6)
    triples=[{0,1,2},{1,3,4},{2,4,5}]
    banned=[{1,6},{3,6},{4,7},{3,7}]
    alphabet={}
    for size in range(9):
        for indices in combinations(cells,size):
            s=frozenset(indices)
            t=tuple(len(s & q) for q in triples)
            if 2<=max(t) or any(x<=s for x in banned):continue
            alphabet[s]=t+(len(s&{0,2,5}),len(s&{6,3,7}) if adj else 0)
    # H=1 corresponds to B=h, H=-1 to B=a, 0 allows either integer.
    # When PZ=1 there is exactly one h. When PZ=0 there are either
    # no nonintegers or one h together with one a.
    allowed={}
    for t in range(2):
        for prev,old in product(range(-1,2),repeat=2):
            for cur in range(-1,2):
                w=sorted([cur,prev,old])
                if (t and w==[0,0,1]) or (not t and w in [[0,0,0],[-1,0,1]]):
                    allowed[t,prev,old]=cur
    empty=(frozenset(),0,0,0,0,0,0)
    cnt={(empty,empty):[()]}
    counts=[]
    for step in range(10):
        nxt={}
        ends=0
        for (p,q),num in cnt.items():
            taken=p[0]|q[0]
            for s,t in alphabet.items():
                if taken & s:continue
                if step==0 and 7 in s:continue
                if step==1 and p[0]=={6} and s=={3}:continue
                try:
                    h=tuple(allowed[t[i-1],p[i],q[i]] for i in (1,2,3))
                except KeyError:continue
                L=t[3]-p[4]-q[4]
                V=t[4]-p[5]-q[5]
                Y=sum(h)-p[6]-q[6]
                if adj and (V<0 or L-V not in [-1,0,1]):continue
                if L<V and (any(h) or Y or p[6] or q[6]):continue
                if L<0:
                    ends+=len(num)
                    for path in num:print(*path,sum(2**k for k in s))
                else:nxt.setdefault(((s,*h,L,V,Y),p),[]).extend(path+(sum(2**k for k in s),) for path in num)
        counts.append([step,len(nxt),sum(map(len,nxt.values())),ends])
        if ends:break
        cnt=nxt
    assert counts[-1][0]==9 and counts[-1][-1]>0
    return dict(letters=len(alphabet),first_relaxed_failure=counts[-1][0],
        indices_states_prefixes_relaxed_failures=counts)

print(columns(True))
