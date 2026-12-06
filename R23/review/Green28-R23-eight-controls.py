"""Exact finite-prefix controls for the R23 eight-value argument."""
from collections import Counter
from itertools import product
import json

def inverse_power(mask, limit, exponent):
    den = [1] + [0] * limit
    slots = [j for j in range(limit + 1) if mask >> j & 1]
    for _ in range(exponent):
        den = [sum(den[j-p] for p in slots if p <= j) for j in range(limit+1)]
    inv = [1]
    for j in range(1,limit+1):
        inv.append(-sum(den[i]*inv[j-i] for i in range(1,j+1)))
    return inv

def packings(shape, cap):
    full = (1 << (cap+1)) - 1
    def extend(j, taken, coeff):
        if j > cap:
            yield coeff
            return
        yield from extend(j+1,taken,coeff)
        shift = (shape << j) & full
        if not taken & shift:
            yield from extend(j+1,taken | shift, coeff | (1 << j))
    yield from extend(1,shape & full,1)

def coeff_at(inverse, support, j):
    if j < 0:
        return 0
    return sum(inverse[j-i] for i in support if i<=j)

def main():
    stats = Counter()
    stages = Counter()
    examples = {}
    by_relation = {}
    for a in range(1,5):
        cap = 3*a
        for rho in range(2*a+1,3*a+3):
            relation = "below" if cap<rho else "equal" if cap==rho else "above"
            bucket = by_relation.setdefault(relation,Counter())
            for tail in range(1 << (2*a)):
                mask = 1 | (1 << a) | (tail << (a+1))
                if mask >> rho & 1:
                    continue
                jseries = inverse_power(mask,cap,2)
                dseries = inverse_power(mask,cap,3)
                for m in packings(mask | (1 << rho),cap):
                    supp = [i for i in range(cap+1) if m>>i & 1]
                    def d(i): return coeff_at(dseries,supp,i)
                    def jcoef(i): return coeff_at(jseries,supp,i)
                    stats["prefixes"] += 1
                    bucket["prefixes"] += 1
                    if jcoef(2*a) not in (0,1,-2):
                        stages["new_at_2rho_plus_2a"] += 1
                        continue
                    assert d(2*a)==3
                    if any(d(i) not in (0,1,-3,3) for i in range(cap+1)):
                        stages["new_cubic_coordinate_through_3a"] += 1
                        continue
                    stats["one_row_from_contradiction"] += 1
                    bucket["one_row_from_contradiction"] += 1
                    assert not any(mask>>p&1 for p in range(a+1,2*a))
                    assert mask>>(2*a)&1 and d(cap)==3 and m>>cap&1
                    c3 = -d(cap-rho)
                    c2 = jcoef(cap)+d(cap-rho)
                    assert (c3,c2)==(0,3)
                    stages["new_at_2rho_plus_3a"] += 1
                    if relation not in examples:
                        examples[relation] = dict(a=a,rho=rho,mask=[i for i in range(cap+1) if mask>>i&1],M=supp,final_coordinates=[c3,c2])
    assert sum(stages.values())==stats["prefixes"]
    print(json.dumps({"scope":"Finite prefix relaxation only. M and (P+X^rho)M are binary through 3a. These data are not a real product or a Lean build.", "a_range":[1,4],"prefixes":stats["prefixes"],"stages":dict(stages),"three_a_vs_rho":by_relation,"last_row_examples":examples},indent=2))

if __name__=="__main__":
    main()