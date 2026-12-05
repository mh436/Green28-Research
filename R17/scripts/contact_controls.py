"""Small independent incidence checks, including a nonempty regular contact example."""
import argparse
from collections import Counter
from itertools import combinations
import json


def profile(U,S,t):
    reps=Counter(a+j for a in U for j in S)
    targets={t+s for s in S}
    doubles={n for n,count in reps.items() if count>=2}
    degrees=[sum(a+j in targets for a in U) for j in sorted(S)]
    return max(reps.values()),doubles,targets,degrees


def controls():
    sets=[(0,*c) for r in range(7) for c in combinations(range(1,7),r)]
    totals=Counter()
    missing={}
    for U in sets:
        for S in sets:
            for t in range(max(U)+1):
                top,doubles,targets,degrees=profile(U,S,t)
                totals["tested"]+=1
                if top<=2 and doubles<=targets:
                    totals["cap_and_double_lift"]+=1
                    assert max(degrees)<=2
                    if targets==doubles:
                        totals["exact"]+=1
                        assert set(degrees)=={2}
                for label,test in (
                    ("drop_double_lift",top<=2 and not doubles<=targets and max(degrees)>2),
                    ("drop_triple_cap",top>2 and all(n in targets for n in doubles) and max(degrees)>2),
                    ("drop_exact_rows",top<=2 and doubles<targets and 0 in degrees),
                ):
                    if test and label not in missing:
                        missing[label]=dict(U=U,S=S,t=t,cap=top,doubles=sorted(doubles),outdegrees=degrees)
    U=(2,7,9,14)
    S=(0,1,6,7)
    t=8
    cap,doubles,targets,degrees=profile(U,S,t)
    assert cap==2 and doubles==targets and degrees==[2]*4
    assert set(missing)=={"drop_double_lift","drop_triple_cap","drop_exact_rows"}
    return dict(interval=[0,6],sets_contain_zero=True,translation_range="0 through max U",
                totals=dict(totals),necessary_hypotheses=missing,
                regular_rectangle=dict(U=U,S=S,t=t,targets=sorted(targets),outdegrees=degrees))


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--record",action="store_true")
    args=p.parse_args()
    result=controls()
    if args.record:
        from check import ROOT,save
        save(ROOT/"logs/contact-controls.json",result)
    print(json.dumps(result,indent=2))
