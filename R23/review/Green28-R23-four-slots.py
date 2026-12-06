from pathlib import Path
import json
from collections import Counter
import runpy
lib=runpy.run_path(str(Path(__file__).with_name("Green28-R23-eight-controls.py")))
inverse_power=lib["inverse_power"]
packings=lib["packings"]
coeff_at=lib["coeff_at"]
counts=Counter()
for a in range(1,5):
    cutoff=3*a
    for rho in range(2*a+1,3*a+3):
        for tail in range(1<<(2*a)):
            mask=1|(1<<a)|(tail<<(a+1))
            if mask>>rho&1:
                continue
            q=inverse_power(mask,cutoff,2)
            d=inverse_power(mask,cutoff,3)
            for word in packings(mask|(1<<rho),cutoff):
                occupied=[j for j in range(cutoff+1) if word>>j&1]
                get=lambda v,j: coeff_at(v,occupied,j)
                # For a fixed prefix the cubic tests only use equality to its two observed D values.
                possible={3,6,7,max(3,get(d,2*a)),max(3,get(d,3*a))}
                possible.add(max(possible)+1)
                for K in sorted(possible):
                    if any(get(d,j) not in (0,1,-3,K) for j in (2*a,3*a)):
                        counts["third_coordinate"]+=1
                        continue
                    tests=[(-get(d,k-rho),get(q,k)+get(d,k-rho)) for k in (2*a,3*a)]
                    assert any(c3==0 and c2 in (3,4) for c3,c2 in tests)
                    counts["second_coordinate"]+=1
print(json.dumps({"scope":"Exact finite formal prefixes, with representatives for every possible equality test against K>=3.","control_counts":counts},indent=2))
