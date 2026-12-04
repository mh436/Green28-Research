"""Audit every R01 support and algebraic witness from their definitions."""
import argparse
from collections import Counter
from itertools import product
import json
from pathlib import Path

import sympy as sp


def members(mask):
    return [i for i in range(mask.bit_length()) if mask & (1 << i)]


def verify_supports(folder):
    seen, counts = set(), Counter()
    for line in (folder/"support-certificates.jsonl").read_text().splitlines():
        row = json.loads(line)
        a, b = row["a"], row["b"]
        assert min(a, b) >= 3 and a % 2 and b % 2 and (a,b) not in seen
        assert a.bit_length()+b.bit_length()-2 <= 10
        seen.add((a,b))
        edges = set(product(members(a), members(b)))
        sizes = Counter(i+j for i,j in edges)
        if row["kind"] == "direct":
            assert max(sizes.values()) == 1
        else:
            assert row["kind"] == "clash"
            i,j = row["pair"]
            u,v = row["other"]
            y,x = row["anchors"]
            assert {(i,j),(u,v),(i,y),(x,j)} <= edges
            assert i != u and i+j == u+v and sizes[i+y] == sizes[x+j] == 1
        counts[row["kind"]] += 1
    expected = sum((n-1)*(1 << (n-2)) for n in range(2,11))
    assert len(seen) == expected
    return dict(sorted(counts.items()))


def verify_algebraic(folder):
    x,t = sp.symbols("x t")
    data = json.loads((folder/"algebraic-trinomials.json").read_text())
    verified = 0
    for family in data["families"]:
        m,r = family["degree"],family["middle_exponent"]
        divisor = sp.Poly(x**m+t*x**r+1,x,domain=sp.QQ[t])
        for row in family["negative_cofactors"]:
            F = sp.Poly(sum(x**i for i in members(row["product_mask"])), x, domain=sp.QQ[t])
            Q,R = F.div(divisor)
            h = sp.Poly(row["minpoly"],t,domain=sp.QQ)
            assert h.is_irreducible and all(sp.Poly(c,t,domain=sp.QQ).rem(h).is_zero for c in R.all_coeffs())
            c = sp.Poly(Q.nth(row["index"]),t,domain=sp.QQ).rem(h)
            assert c == sp.Poly(row["coefficient_mod_minpoly"],t,domain=sp.QQ)
            l,u = map(sp.Rational,row["isolating_interval"])
            assert 0 <= l < u <= 1 and h.count_roots(l,u)==1 and h.eval(l)*h.eval(u)<0
            bound = sp.Rational(row["upper_bound"])
            assert bound < 0
            # Sturm root counts and a rational midpoint check the sign independently of interval Horner.
            assert not c.is_zero
            while c.count_roots(l,u):
                l,u = h.refine_root(l,u,steps=2)
            assert c.eval((l+u)/2)<0
            diff = c - bound
            if not diff.is_zero:
                if diff.rem(h).is_zero:
                    pass
                else:
                    while diff.count_roots(l,u):
                        l,u = h.refine_root(l,u,steps=2)
                    assert diff.eval((l+u)/2)<0
            verified += 1
    return verified


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("baseline_results",type=Path)
    p.add_argument("output",type=Path)
    args = p.parse_args()
    result = {"support_rows":verify_supports(args.baseline_results),
              "negative_algebraic_witnesses":verify_algebraic(args.baseline_results)}
    args.output.write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf8",newline="\n")
    print(result)
