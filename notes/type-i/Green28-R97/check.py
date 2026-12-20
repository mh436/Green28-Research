"""R97: compare late capacity with the forced two units of mass."""
from itertools import product
import json
attempts=0;accepted=[]
for outside,own,extra,late_near,late_far,loss in product(range(2),range(3),range(4),range(4),range(4),range(3)):
    # outside=L_{A-g}; own=L_A; extra=G_{n-b}; loss=-L_{v+z}.
    if own+outside!=2:continue
    L=-own-1-late_near
    prev=extra+loss-late_far
    attempts+=1
    if L>=prev:accepted.append(late_far)
assert attempts and min(accepted)==2
n=0
for r,d in product(range(1,12),repeat=2):
    S=2*r+2*d;e=S-d;b=2*r
    for q in (3*S+2*e,7*S,20*S):
        for g in (q+1,2*q-S-2*e,2*q-S-2*e+1,2*q-S):
            v=2*g+q;z=q-2*e;i=g+v+q-S;A=i-g;B=i-v
            assert A-g==g+2*q-S and A-g!=B and A-v==q-S
            assert A-b==v+z and B-b==g+z
            assert i-b-S==v+(g+z-S)
            assert i-b-2*S==g+(v+z-2*S)
            if 2*q<g+S+2*e:assert i<4*g+2*e<5*g-S-e
            n+=1
print(json.dumps(dict(late_required=min(accepted),late_slots=1,
    without_uniqueness_model="L_n=L_(n-b)=-2 with two repeated late hits",
    index_tests=n,box_size=attempts),indent=2))
