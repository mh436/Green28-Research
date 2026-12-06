"""Exact prefix controls for the R24 review handoff. Python standard library only."""
from collections import Counter
from itertools import product
from math import comb
import json

def multiply(left, right, limit):
    return [sum(left[p] * right[i-p] for p in range(i+1)) for i in range(limit+1)]

def divide(num, den):
    assert den[0] == 1
    series = []
    for i, v in enumerate(num):
        series.append(v - sum(den[p] * series[i-p] for p in range(1, i+1)))
    return series

def early_bits(mask, k):
    limit = len(mask)-1
    occupied = mask.copy()
    b = [1]+[0]*limit
    support = [j for j in range(limit+1) if mask[j]]
    def visit(i):
        if i>limit:
            yield b.copy()
            return
        yield from visit(i+1)
        reads = [i+p for p in support if i+p<=limit]
        if any(occupied[j] for j in reads):
            return
        b[i] = 1
        for j in reads:
            occupied[j] = 1
        yield from visit(i+1)
        for j in reads:
            occupied[j] = 0
        b[i] = 0
    yield from visit(k)

def three_offsets():
    hist = Counter()
    signatures = {}
    cases = 0
    for a in range(1,6):
        limit = 3*a
        for optional, endpoint in product([None,*range(2*a,3*a)], (0,1)):
            mask = [0]*(1+limit)
            mask[0] = mask[a] = 1
            if optional is not None:
                mask[optional] = 1
            mask[limit] = endpoint
            for bits in early_bits(mask,1):
                total = multiply(mask,bits,limit)
                assert max(total)==1
                z,e,x,y = mask[2*a],bits[2*a],bits[3*a],total[3*a]-bits[3*a]
                key = f'{z}{e}{x}{y}'
                exact = bits
                strict_count=0
                for k in (1,2,3):
                    exact = divide(exact,mask)
                    actual = [exact[j*a] for j in range(4)]
                    predicted = [1,-k,e-k*z+comb(k+1,2),x-k*y+2*z*comb(k+1,2)-comb(k+2,3)]
                    assert actual==predicted
                    strict_count+=len(set(actual)-{0})
                assert signatures.setdefault(key,strict_count)==strict_count
                if strict_count==8:
                    assert all(mask[j]==int(j%a==0) for j in range(limit+1))
                hist[strict_count]+=1
                cases+=1
    assert len(signatures)==7
    return dict(prefixes=cases,frequency=dict(sorted(hist.items())),classes=dict(sorted(signatures.items())))

def extend_prefix(a, limit):
    # Retain just the leading-coordinate restrictions of a putative quartic equality case.
    offsets = {i for i in range(3*a+1) if i%a==0}
    initial = [int(i in offsets) for i in range(3*a+1)]
    stats=Counter()
    def visit(mask,bits,one,two):
        i=len(mask)
        if i>limit:
            stats['surviving_prefixes']+=1
            assert all(v==int(j%a==0) for j,v in enumerate(mask))
            return
        for u,v in product((0,1),repeat=2):
            m=mask+[u]
            b=bits+[v]
            if sum(m[j]*b[i-j] for j in range(i+1))>1:
                continue
            l1=v-sum(m[j]*one[i-j] for j in range(1,i+1))
            l2=l1-sum(m[j]*two[i-j] for j in range(1,i+1))
            if u and l1!=0:
                stats['excluded_by_contact']+=1
                continue
            if l2 not in (-2,0,1):
                stats['excluded_by_second_coordinate']+=1
                continue
            visit(m,b,one+[l1],two+[l2])
    for b in early_bits(initial,1):
        one=divide(b,initial)
        two=divide(one,initial)
        if any(v not in (-2,0,1) for v in two):
            continue
        if any(initial[i] and one[i]!=0 for i in range(a+1,len(initial))):
            continue
        visit(initial,b,one,two)
    return dict(stats)

if __name__ == '__main__':
    print(json.dumps({'scope':'Binary local prefixes and exact integer coordinates, not actual polynomial factorizations.', 'four_column_check':three_offsets(),'first_departure_check':{str(a):extend_prefix(a,5*a+2) for a in (2,3,4)}},indent=2,sort_keys=True))
