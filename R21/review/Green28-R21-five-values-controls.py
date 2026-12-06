"""Exact low-coefficient controls for the cubic reciprocal obstruction.
The targets are freely chosen binary prefixes obeying the two saturated rows.
The computed quotients are formal series prefixes, not claims of factorizations.
"""
from collections import Counter
from itertools import combinations
import json
from pathlib import Path

def norm_prefix(support, t, end):
    h = [0] * (end+1)
    for a in support:
        for b in support:
            for c in support:
                if a+b+c <= end:
                    h[a+b+c] += 1
        if a+2*t <= end:
            h[a+2*t] += 1
    if 3*t <= end:
        h[3*t] += 1
    return h

def quotient(target, h):
    q = []
    for n, value in enumerate(target):
        q.append(value - sum(h[i]*q[n-i] for i in range(1,n+1)))
    return q

counts = Counter()
samples = {}
for d in range(5,18):
    for t in range(2,(d+1)//2):
        s = d-t
        assert t<s
        possible = [j for j in range(1,d) if j != t]
        for size in (1,2,3):
            for inner in combinations(possible,size):
                alpha = min(inner)
                if alpha>=t:
                    continue
                x = 2*t+alpha
                support = {0,d,*inner}
                if x in support:
                    continue
                reverse = {d-j for j in support}
                h = norm_prefix(support,t,x)
                k = norm_prefix(reverse,s,x)
                first = next((j for j in range(x) if (j in support)!=(j in reverse)),None)
                for seed in range(3):
                    if seed == 0:
                        target = [0]*(x+1)
                    elif seed == 1:
                        target = [1]*(x+1)
                    else:
                        target = [int((j*j+3*j+5)%7 in (0,3,5)) for j in range(x+1)]
                    target[0] = target[alpha] = target[x] = 1
                    q = quotient(target,h)
                    assert q[alpha]==-2 and all(q[j]==target[j] for j in range(alpha))
                    assert sum(q[alpha-a] for a in support if a<=alpha)==-1
                    j = x if first is None else first
                    gj = sum(k[i]*q[j-i] for i in range(j+1))
                    assert gj not in (0,1)
                    kind="end" if first is None else "earlier_mask_difference"
                    if first is None:
                        assert gj>=2
                        idx=x-2*s
                        rd = 0 if idx<0 else target[idx]
                        assert gj==2+3*int(x in reverse)+rd
                    counts[kind]+=1
                    samples.setdefault(kind,{"d":d,"t":t,"P":sorted(support),"x":x,"first_tested_row":j,
                                             "F_j":target[j],"G_j":gj,"F_prefix":target,"D_prefix":q})
assert all(counts[k] for k in ("end","earlier_mask_difference"))
out = {"scope":"Finite arithmetic controls of the local prefix obstruction, without imposing actual polynomial factorization or boundedness on hypothetical factors.",
       "source_range":"5 <= d <= 17, t < d-t, inner masks of sizes 1, 2, 3; three freely chosen binary prefixes per eligible mask",
       "cases":sum(counts.values()),"outcomes":dict(counts),"examples":samples}
path=Path(__file__).with_name("Green28-R21-five-values-controls.json")
path.write_text(json.dumps(out,indent=2)+"\n",encoding="utf-8")
print(json.dumps(out["outcomes"]),out["cases"])
