"""Disjoint columns, local signs and the two first excluded ranges."""
from itertools import product, permutations
import json
P=list(permutations(range(3)))
assert not [a for a in P if a[0]==1 and 0 not in a[1:]]
# C0-e has a mark at its first position. G(v-e) can only use its last.
assert not [a for a in P if a[0]==0 and a[1]==2 and a[2]!=1]
assert not [a for a in P if a[0]!=0 and a[1]!=0 and a[2]!=0]
samples=0
for r,d in product(range(1,9),repeat=2):
    b=2*r;e=b+d;S=e+d
    for q in (2*e,2*S,3*S+2*e,8*S):
        for g in range(max(q+1,2*S),2*q+S):
            C=g+q;v=g+C;V=v+q;z=q-2*e
            J=g+z-S;I=C-S
            assert J+g==v-2*e-S
            assert (J+v<4*g)==(2*q<g+S+2*e)
            assert (I+v<4*g)==(2*q<g+S)
            assert (v-e-2*S)-(v-2*e-S)==-d
            assert J+v-S-(v+z-2*S)==g
            assert I+v-S-(C-2*S)==v and I+v-2*S-(V-3*S)==g
            assert q-e-2*S+S+v==V-S-e
            assert (q-3*S)-b-S==z-3*S and (q-3*S)-b-2*S!=z-3*S
            assert q-e-S-z==-d
            assert v-2*e==v-b-S
            samples+=1
print(json.dumps(dict(index_tests=samples,permutation_count=len(P),
    cuts=["2delta=g+S", "2delta=g+S+2e"]), indent=2))
