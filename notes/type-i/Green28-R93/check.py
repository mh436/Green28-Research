"""Exact controls for the coincident row, not a search for dice."""
from itertools import product
import json
# An ordered pair is constant term and coefficient of a.
h=(1,-1)
a=(0,1)
nil=(0,0)
one=(1,0)
def row(forced):
    # Since the row already contains a noninteger, it must total one.
    return (1-sum(v[0] for v in forced),-sum(v[1] for v in forced))
cg=row([a,h])
cgq=row([h,a])
assert cg==cgq==nil
assert row([h,cgq])==a
c2g=row([a,h])
assert c2g==nil and cg==nil
assert row([a,h])==nil and row([a,cg])==h
# Omitting the change of c_(S+delta) at equality assigns a instead of 0.
assert row([h,nil])==a
def eligible(r,d):
    S=2*(r+d)
    return all(n%6 for n in (r,d,r+d,S-d,S-r,S,S+r,2*d))
classes={}
for r,d in product(range(6),repeat=2):
    if not eligible(r,d):continue
    S=2*(r+d)
    eps=next(s for s in [0,1,-1] if (S+d+s*r)%6==0)
    classes[str((r,d))]=eps
assert len(classes)==6
cases=0
for r,d in product(range(1,12),repeat=2):
    S=2*(r+d)
    for q in range(1,S):
        g=S+q;v=2*g+q;e=S-d
        starts=range(0,2*S-q,q)
        marks={t+y for t in starts for y in (0,q,3*q,4*q)}
        assert marks==set(range(0,2*S+3*q,q))
        assert g+S+q==2*g and v+S-g==2*g
        assert v-e==S+d+3*q and 2*g-e==S+d+2*q
        assert v+S<4*g and (2*S+3*q)+S+r<4*g
        if q==6 and eligible(r,d):
            eps=classes[str((r%6,d%6))]
            assert (v-e+eps*r if eps else 2*g-e) in marks
        cases+=1
print(json.dumps(dict(coincident=cg,read_v=row([h,cgq]),wrong_at_2g=row([h,nil]),
    cases=cases,classes=classes),indent=2,sort_keys=True))
