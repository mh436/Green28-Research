"""Exact parameter elimination for 1 + t*x^r + x^m, with 0 < t < 1."""

import argparse
from functools import reduce
from pathlib import Path
import json

import sympy as sp


T = sp.Symbol("t")
ZERO = sp.Poly(0, T, domain=sp.QQ)
ONE = ZERO + 1
PARAMETER = sp.Poly(T, T, domain=sp.QQ)
RESULTS = Path(__file__).resolve().parents[1] / "results"


def cofactor_equations(mask, r, m):
    n = mask.bit_length() - 1
    quotient, tails = [], []
    for j in range(n + 1):
        value = ONE if (mask >> j) & 1 else ZERO
        if 0 <= j - r < len(quotient):
            value -= PARAMETER * quotient[j - r]
        if 0 <= j - m < len(quotient):
            value -= quotient[j - m]
        if j <= n - m:
            quotient.append(value)
        else:
            tails.append(value)
    gcd = reduce(sp.Poly.gcd, tails)
    if gcd.is_zero:
        raise ArithmeticError("all parameters survived the terminal equations")
    return quotient, gcd


def horner_bounds(poly, lo, hi):
    lower = upper = sp.S.Zero
    for c in poly.all_coeffs():
        products = (lower * lo, lower * hi, upper * lo, upper * hi)
        lower, upper = min(products) + c, max(products) + c
    return lower, upper


def negative_witness(quotient, h, lo, hi):
    residues = [q.rem(h) for q in quotient]
    for _ in range(100):
        ranges = [horner_bounds(rem, lo, hi) for rem in residues]
        for j, (_, upper) in enumerate(ranges):
            if upper < 0:
                return {"isolating_interval": [str(lo), str(hi)], "index": j,
                        "coefficient_mod_minpoly": str(residues[j].as_expr()),
                        "upper_bound": str(upper)}
        if all(lower >= 0 for lower, _ in ranges):
            raise ArithmeticError(f"nonnegative exact candidate: {h}, {lo}, {hi}")
        if lo == hi:
            break
        lo, hi = h.refine_root(lo, hi, steps=2)
    raise ArithmeticError(f"unresolved signs at {h}, {lo}, {hi}")


def run(r, m, limit):
    exclusions = []
    tested = 0
    for mask in range((1 << m) + 1, 1 << (limit + 1), 2):
        tested += 1
        quotient, gcd = cofactor_equations(mask, r, m)
        for h, _ in gcd.factor_list()[1]:
            if h.eval(0) == 0 or h.eval(1) == 0:
                continue  # h is irreducible, so these are endpoint linear factors
            for (lo, hi), _ in h.intervals(inf=0, sup=1, eps=sp.Rational(1, 16)):
                certificate = negative_witness(quotient, h, lo, hi)
                exclusions.append({"product_mask": mask, "minpoly": str(h.monic().as_expr()),
                                   **certificate})
    return {"middle_exponent": r, "degree": m, "products": tested,
            "interior_divisor_roots": len(exclusions), "negative_cofactors": exclusions}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=RESULTS)
    output = parser.parse_args().out
    output.mkdir(parents=True, exist_ok=True)
    limit = 10
    result = {"sympy": sp.__version__, "max_product_degree": limit,
              "families": [run(1, 2, limit), run(2, 5, limit)]}
    (output / "algebraic-trinomials.json").write_text(
        json.dumps(result, indent=2) + "\n", encoding="utf8", newline="\n")
    for family in result["families"]:
        print({k: v for k, v in family.items() if k != "negative_cofactors"})
