"""Checks the recursion convention and all arithmetic signs in the stride argument."""
from itertools import product
import json
cases=0
large=0
active=[]
for r,d in product(range(1,20),repeat=2):
    b=2*r;e=b+d;S=e+d
    for q in range(1,b+1):
        if b%q or (S+e)%q or not d%q:continue
        assert (3*d)%q==0 and (S+d)%q==0 and q<S
        for x in {1,2,b-1,b,b+1,S-1,2*S+1,8*S+q}:
            g=S+x
            cases+=1
            marks=set(range(0,2*S,q))
            for j in range(2*S,g):
                if j%q:continue
                assert j-b in marks and j-S-e in marks
                assert (j-S)-(j-S-e)==e and (j-S-e)-(j-2*S)==d
                marks.add(j);large+=1
            assert all(j in marks for j in range(0,g,q))
            if not x%q:
                if x>=b: assert x-b in marks and g-b-S==x-b
                else: assert b-x in marks and g+(b-x)-b==S
            for H in [r,d,r+d]:
                if not (x+H)%q:assert x+H<g and x+H in marks
                if not (x-H)%q:
                    if x>=H:assert x-H in marks
                    else: assert H-x in marks and H-x+q<2*S
for r,d in [(3,2),(3,4)]:
    assert 2*r%6==(4*r+3*d)%6==0
    residues={0}|{s*t%6 for s,t in product((1,-1),(r,d,r+d))}
    assert len(residues)==6
    active.append([r,d,sorted(residues)])
# Projection alone does not cover all q. Example for q=12.
r,d,q=6,4,12
left=sorted(set(range(q))-({0}|{s*t%q for s,t in product((1,-1),(r,d,r+d))}))
assert 2*r%q==(4*r+3*d)%q==0 and left
print(json.dumps(dict(cases=cases,steps=large,covered=active,not_covered_by_residues=left),
    indent=2,sort_keys=True))
