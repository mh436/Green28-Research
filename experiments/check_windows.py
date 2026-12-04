"""Exhaustive small-support checks of the two fringe identities and their boundary."""

import argparse
from collections import Counter
from itertools import combinations, product
import json
from pathlib import Path


RESULTS = Path(__file__).resolve().parents[1] / "results"


def subsets(items):
    for count in range(len(items) + 1):
        yield from combinations(items, count)


def inspect(left, right, d, shift):
    n, k = shift + d, 2 * d - shift
    b = max(right)
    s = max(i for i in left if i <= d)
    p, q = d - b, d - s
    pairs = set(product(left, right))
    bottom = {pair for pair in pairs if sum(pair) <= k}
    top = {pair for pair in pairs if sum(pair) >= n - k}
    selected_bottom = {(i, j) for i, j in pairs if i <= p and j <= q}
    selected_top = {(i, j) for i, j in pairs if i >= shift and j + s >= shift}
    return sorted(bottom ^ selected_bottom), sorted(top ^ selected_top)


def exhaust(d, k):
    shift = 2 * d - k
    allowed = set(range(d + 1)) | set(range(shift, shift + d + 1))
    checked = binary = 0
    for b in range(1, d + 1):
        m = shift + d - b
        for interior in subsets(range(1, b)):
            right = (0, *interior, b)
            # Direct test of each translate, without using the proved cuts.
            possible = [i for i in range(m + 1) if all(i + j in allowed for j in right)]
            if m not in possible or not any(i <= d and i + b >= shift for i in possible):
                continue
            for subset in subsets([i for i in possible if i not in (0, m)]):
                left = (0, *subset, m)
                if max(i for i in left if i <= d) + b < shift:
                    continue
                sums = Counter(i + j for i in left for j in right)
                if d not in sums or shift not in sums:
                    continue
                low_err, high_err = inspect(left, right, d, shift)
                if low_err or high_err:
                    raise AssertionError((d, shift, left, right, low_err, high_err))
                checked += 1
                binary += max(sums.values()) == 1
    return {"d": d, "k": k, "support_pairs": checked, "all_unit_binary_pairs": binary}


def example(left, right, d, shift):
    sums = Counter(i + j for i in left for j in right)
    if max(sums.values()) != 1 or max(sums) != d + shift:
        raise AssertionError("example must be a monic binary product of the asserted degree")
    if d not in sums or shift not in sums or any(d < t < shift for t in sums):
        raise AssertionError("missing block or occupied gap")
    low_err, high_err = inspect(left, right, d, shift)
    return {"d": d, "L": shift, "A": left, "B": right,
            "V": sorted(t for t in sums if t <= d), "W": sorted(t - shift for t in sums if t >= shift),
            "bottom_mismatches": low_err, "top_mismatches": high_err}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=RESULTS)
    output = parser.parse_args().out
    output.mkdir(parents=True, exist_ok=True)
    checks = [exhaust(d, k) for d in range(3, 9) for k in range(1, (d - 1) // 2 + 1)]
    positive = example((0, 28, 29, 30, 50, 51, 52, 53), (0, 27), 30, 50)
    boundary = example((0, 4, 8), (0, 2), 4, 6)
    if positive["bottom_mismatches"] or positive["top_mismatches"]:
        raise AssertionError(positive)
    if not boundary["bottom_mismatches"] or not boundary["top_mismatches"]:
        raise AssertionError(boundary)
    data = {"crossing_support_tests": checks, "total": sum(r["support_pairs"] for r in checks),
            "degree_80_example": positive, "threshold_equality_failure": boundary}
    (output / "windows.json").write_text(json.dumps(data, indent=2) + "\n",
                                         encoding="utf8", newline="\n")
    print("Crossing supports checked:", data["total"])
    print("At 2k=d the unmatched bottom and top pairs are",
          boundary["bottom_mismatches"], boundary["top_mismatches"])
