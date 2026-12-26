"""Verify the discrete mirror comparison independently, on small supports only."""
from itertools import combinations
from pathlib import Path
from collections import Counter
import json
if not __debug__: raise RuntimeError('assertions required')
stats=Counter()
def reflect(a):return tuple(a[-1]-x for x in reversed(a))
def signature(a):return tuple(sorted(y-x for x,y in combinations(a,2)))
def first(a,b):return min(set(a)^set(b))
example=None
for s in range(1,15):
    groups={}
    for m in range(s):
        for seq in combinations(range(1,s),m):
            a=(0,)+seq+(s,)
            groups.setdefault(signature(a),[]).append(a)
            stats['sets']+=1
    for group in groups.values():
        for a,b in combinations(group,2):
            k=first(a,b)
            assert 0<k and 2*k<s
            assert (k in a)==(s-k in b)
            assert (k in b)==(s-k in a)
            assert k==first(reflect(a),reflect(b))
            stats['different_pairs']+=1
            stats['mask_size_'+str(len(a))]+=1
            if b!=reflect(a):
                stats['not_reflections']+=1
                if example is None or (len(a),s,a)<(len(example[0]),example[0][-1],example[0]):
                    example=(a,b)
            if len(a)==3:assert b==reflect(a)
assert example is not None
cases=[]
for H,L in [({-25,-23,-21,-1,21,23,25},{-16,-14,15}),({-10,-9,9},{-4,-1,2,5})]:
    assert H.isdisjoint(L) and min(H)<min(L)<=max(L)<max(H)
    U={i-min(H) for i in H}
    V={i-min(H) for i in L}
    D=max(U)
    R={D-i for i in U}
    W={D-i for i in V}
    s=min(V)
    t=min(W)
    rec=dict(heavy=sorted(H),light=sorted(L),width=D,left_gap=s,right_gap=t,
             heavy_symmetric=(U==R),light_symmetric=({v-s for v in V}=={w-t for w in W}))
    if len(L)==3:
        e1=min({i+s for i in U} ^ V)
        e2=min({i+t for i in R} ^ W)
        J=min(e1+s,e2+t)
        assert e1+s==e2+t==22 and D>2*J
        assert e1 not in V and e2 not in W
        assert min(U^R)>J and U!=R
        assert s==9 and t==10 and J-2*t==2*(t-s)==2
        rec.update(cut=J,first_heavy_difference=min(U^R),negative_case='b=d')
    else:
        assert rec['light_symmetric'] and not rec['heavy_symmetric'] and 3*len(U)<4*len(V)
        assert 2*max(s,t)==3*min(s,t)
    cases.append(rec)
data=dict(kind='integer support checks only, no candidate factorization or Lean run',span_limit=14,
    values=dict(stats),first_nonreflecting_pair=example,boundaries=cases)
print(json.dumps(data,separators=(',',':')))
assert json.loads(Path(__file__).with_name('markers.json').read_bytes())==json.loads(json.dumps(data))
