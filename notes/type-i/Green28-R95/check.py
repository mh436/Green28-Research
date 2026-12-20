"""Verify the finite three-column implications and exact strict endpoints."""
from itertools import permutations, product
import json

def masks():
    # Rows at j,j+g,j+v.  The common two columns translate without changing row.
    t = list(permutations(range(3)))
    out = []
    for a, b, c in product(t, repeat=3):
        if a[0]!=0:continue
        if all(i==2 or j==i+1 for u,v in [(a,b),(b,c)] for i,j in zip(u,v)):
            out.append((a,b,c))
    assert len(out)==2
    return out

def cases():
    # G_delta=Z_{g+delta-S}; twice banning marks a distance g away.
    ans=[]
    for a,b,c,m in product(range(2),repeat=4):
        if a+b+c!=m or b+m>1:continue
        if c:
            modes=[rows[0][1] for rows in masks() if rows[1][1]==0]
            assert modes==[2]
        ans.append((a,b,c,m))
    assert len(ans)==3
    return ans

N=0
for r,d in product(range(1,13),repeat=2):
    S=2*r+2*d;e=S-d;g=7*S
    for q in (2*S-1,2*S,2*S+1,2*S+e-1,2*S+e):
        i=g+q-3*S;k=g+i-S;v=2*g+q
        assert (k+v<4*g)==(i+S<g)==(q<2*S)
        assert k+v-4*g==2*(q-2*S)
        assert i-3*S+2*q-g==3*(q-2*S)
        assert (q-S-e)-(q-2*e)==-d
        assert (q-e-2*S<0)==(q<2*S+e)
        N+=1
print(json.dumps(dict(three_windows=masks(),dir1_delta=cases(),cuts=N,
                     boundary="i+S=g, k+v=4g at delta=2S"),indent=2))
