"""Exact index checks. The loop module is run as a function, without its file writer."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import json,runpy
from hashlib import sha256

rev=Path(__file__).resolve().parent.parent/'Green28-R83'/'inputs'/'review'
def audit():
    h=sha256((rev/'loop.md').read_bytes()).hexdigest()
    assert h=='39edf0b41ea7c7a71e6236b7e5aef39aea96180c0c3c06c4a9f69528dc824e8a'
    original=runpy.run_path(str(rev/'loop-check.py'))['run']()
    assert json.loads(json.dumps(original))==json.loads((rev/'loop-check.json').read_bytes())
    return original

def run():
    n=Counter()
    for r,d in product(range(1,10),repeat=2):
        if d==r:continue
        b=2*r
        e=b+d
        S=e+d
        for x in (2*S,2*S+1,5*S+7):
            u=2*S+x
            stop=u+S
            # Independent inversion by single impulses, not a second call to the old solver.
            for j in range(1,S):
                E=[u,u+j,stop]
                for t in (stop,stop-b):
                    # For each shift, test coefficients of (1+s)L via a truncated
                    # geometric expansion. E^2 has valuation 2u>stop.
                    left=Counter({0:1,S:1,2*S:1})
                    for f in E:
                        for shift in (0,S,2*S):
                            for power in range(2):
                                i=f+shift+S*power
                                if i<=t:left[i]-=(-1)**power
                    right=Counter({0:1,S:1,2*S:1})
                    for f in E:
                        if f<=t:right[f]-=1
                    assert left==right
                    n['formal_linear_maps']+=1
                if j<=2*d:
                    i=2*d-j
                    eta=e+i
                    assert j+eta==S+d and 2*S+eta<u
                    assert u-e-e==x+2*d and u-S-e==x+d
                    assert (u-b-S)==x+2*d and i-d==d-j
                    n['alternative_indices']+=1
                for l in range(1,j+d+1):
                    assert S+l<u and S+l-j<=S+d<S+e
                    assert (S+l-e)-(S+l-j-e)==j
                    assert d+l-j<=2*d
                    n['late_intervals']+=1
                    if d+l-j<0:n['negative_mark']+=1
                    if l==j+d:n['last_slot_at_q']+=1
    # Exhaust internal graphs up to relabeling. A one-colour cover has
    # at most one incoming and one outgoing edge per vertex.
    choices=[]
    for k in (3,4):
        edges=list(combinations(range(k),2))
        for bits in product((0,1),repeat=len(edges)):
            sub=[e for e,b in zip(edges,bits) if b]
            if len({x for x,y in sub})!=len(sub) or len({y for x,y in sub})!=len(sub):continue
            if len(sub)>=3:
                choices.append(sub)
    assert choices==[[(0,1),(1,2),(2,3)]]
    # Coordinates in 1,a. Test (2) including the two positive remainders.
    four=((0,0),(1,0),(0,1),(1,-1))
    fits=[(k,i,z) for k,i,z in product(range(3),range(4),range(2))
          if (four[i][0]+k,four[i][1]-k+z)==(0,1)]
    assert fits==[(0,0,1),(0,2,0)]
    # At exact distance S+e the isolated lower row can read a from an h predecessor.
    # (p+e has a from p+e and h from 0; p+S+e has only S,0.)
    assert tuple(x+y for x,y in zip(four[2],four[3]))==(1,0)
    return dict(audit=audit(),counts=n,internal=choices,fits=fits,
                endpoint_relaxation={'Z':[0],'c_e':'h','c_S_plus_e':'a'})
if __name__=='__main__':
    if not __debug__: raise SystemExit('enable assertions')
    print(json.dumps(run(),sort_keys=True,indent=2))
