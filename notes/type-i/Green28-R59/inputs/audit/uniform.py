"""Finite residue and forced-mark check for the additive constant. No libraries."""
from collections import Counter
from itertools import combinations,product
import json

def conflict(marks,forbidden):
    return next(([a,b,b-a] for a,b in combinations(sorted(marks),2) if b-a in forbidden),None)

def scan(limit):
    # If p <= 4S+limit, the proof shows 0 < r,d < limit and 2*delta <= limit.
    stats=Counter()
    unresolved=[]
    witnesses=[]
    for r,d,delta in product(range(1,limit),range(1,limit),range(1,limit//2+1)):
        stats['box']+=1
        S=2*(r+d)
        x=r+d+delta
        e=2*r+d
        u=S+x
        if r==d or x<6:continue
        if x<S and 2*delta+min(d,S-x)>limit:continue
        if any(t%x==0 for t in (r,d,r+d,e,2*r,S-r)):continue
        stats['initial']+=1
        # Do not use a consequence of T=p without first guaranteeing it.
        if limit>x+2*delta+2*r:
            unresolved.append([r,d,x,'possible T<p'])
            continue
        stats['T_equals_p']+=1
        if d<=r:continue
        stats['d_gt_r']+=1
        z={0}
        for j in range(S):
            if j not in z:continue
            if j+x<S:z.add(j+x)
            if j<d:z.add(j+d-r)
        forbidden={r,d,r+d,e,S-r,S,S+r,u}
        if conflict(z,forbidden):continue
        stats['before_high']+=1
        high={2*e+j for j in z if j<2*d}
        assert max(high)<2*S
        pair=conflict(z|high,forbidden)
        if pair:
            witnesses.append(dict(params=[r,d,x],base=sorted(z),high=sorted(high),pair=pair))
        else:
            unresolved.append([r,d,x,sorted(z|high)])
    return dict(max_gap=limit,counts=stats,witnesses=witnesses,unresolved=unresolved)

if __name__=='__main__':
    main=scan(11)
    check=scan(12)
    assert not main['unresolved'] and check['unresolved']
    print(json.dumps(dict(projection=main,control_at_12=check['unresolved']),
                     sort_keys=True,indent=2))
