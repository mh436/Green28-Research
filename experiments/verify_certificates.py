"""Independent verifier: bit sets for collisions, integer division for all products."""

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path


RESULTS = Path(__file__).resolve().parents[1] / "results"


def require(test, message):
    if not test:
        raise ValueError(message)


def indices(mask):
    return {i for i in range(mask.bit_length()) if (mask >> i) & 1}


def divides_binary(dividend, divisor):
    """Quotient mask or None, using monic long division in Z[x], never mod 2."""
    coeff = [(dividend >> i) & 1 for i in range(dividend.bit_length())]
    terms = indices(divisor)
    degree = max(terms)
    quotient = 0
    for top in range(len(coeff) - 1, degree - 1, -1):
        q = coeff[top]
        if q not in (0, 1):
            return None
        if q:
            shift = top - degree
            quotient |= 1 << shift
            for j in terms:
                coeff[shift + j] -= 1
    return None if any(coeff) else quotient


def verify(limit, directory):
    # Odd masks have valuation zero. 1 represents a constant factor.
    masks = range(3, 1 << (limit + 1), 2)
    expected = {(a, b) for a in masks
                for b in range(3, 1 << (limit + 2 - a.bit_length()), 2)}
    seen, direct = set(), set()
    counts = Counter()
    per_degree = Counter()
    path = directory / "support-certificates.jsonl"
    for number, line in enumerate(path.read_text(encoding="utf8").splitlines(), 1):
        row = json.loads(line)
        a, b = row["a"], row["b"]
        key = (a, b)
        require(key in expected and key not in seen, f"extra/duplicate row {number}")
        seen.add(key)
        left, right = indices(a), indices(b)
        kind = row["kind"]
        counts[kind] += 1
        per_degree[(a.bit_length() + b.bit_length() - 2, kind)] += 1
        if kind == "direct":
            # A collision exists iff the sets of positive differences intersect.
            dl = {s - t for s in left for t in left if s > t}
            dr = {s - t for s in right for t in right if s > t}
            require(dl.isdisjoint(dr), f"non-direct sum at row {number}")
            direct.add(key)
        elif kind == "clash":
            i, j = row["pair"]
            u, v = row["other"]
            y, x = row["anchors"]
            require({i, u, x} <= left and {j, v, y} <= right, f"unoccupied term at row {number}")
            require(i + j == u + v and i != u, f"no collision at row {number}")
            for singleton in (i + y, x + j):
                size = sum(singleton - z in right for z in left)
                require(size == 1, f"false singleton at row {number}")
        else:
            raise ValueError(f"row {number} has no proof: {kind}")
    require(seen == expected, "missing ordered factor supports")
    summary = json.loads((directory / "support-summary.json").read_text(encoding="utf8"))
    require(summary["max_product_degree"] == limit, "wrong summary degree")
    degree_rows = []
    for n in range(limit + 1):
        good, bad = per_degree[n, "direct"], per_degree[n, "clash"]
        degree_rows.append({"degree": n, "normalized_products": 1 if n == 0 else 2 ** (n - 1),
                            "ordered_pairs": good + bad, "direct": good, "clash": bad, "unresolved": 0})
    require(summary["by_degree"] == degree_rows, "per-degree counts disagree")
    totals = {"normalized_products": 2 ** limit, "ordered_pairs": len(expected),
              "direct": len(direct), "clash": counts["clash"], "unresolved": 0}
    require(totals == summary["totals"], "summary totals disagree")

    from_division, decomposable = set(), set()
    products = list(range(1, 1 << (limit + 1), 2))
    for c in products:
        for a in range(3, 1 << (c.bit_length() - 1), 2):
            b = divides_binary(c, a)
            if b is not None:
                from_division.add((a, b))
                decomposable.add(c)
    require(from_division == direct, "exact Z[x] division disagrees with certificate list")
    return {"max_product_degree": limit, "normalized_products_scanned": len(products),
            "including_monomial_shifts": (1 << (limit + 1)) - 1,
            "with_positive_degree_binary_split": len(decomposable),
            "ordered_pairs_verified": len(seen), "direct": len(direct), "clash": counts["clash"],
            "certificate_sha256": hashlib.sha256(path.read_bytes()).hexdigest()}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-degree", type=int, default=10)
    parser.add_argument("--out", type=Path, default=RESULTS)
    args = parser.parse_args()
    if args.max_degree < 0:
        parser.error("degree must be nonnegative")
    result = json.dumps(verify(args.max_degree, args.out), indent=2) + "\n"
    (args.out / "support-audit.json").write_text(result, encoding="utf8", newline="\n")
    print(result, end="")
