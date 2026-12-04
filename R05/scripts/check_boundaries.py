"""Independent exact checks of the second proofs of the eight open-cube leaves
and of specific third-layer interfaces. Uses no SAT solver or R02 Python modules.
"""
import argparse
import itertools
import json
from collections import Counter
from pathlib import Path
from zipfile import ZipFile


def diagonals(left, right):
    def term(letter, name):
        return None if letter == "0" else () if letter == "1" else (name,)

    rows = [[] for _ in range(len(left) + len(right) - 1)]
    for i, a in enumerate(left):
        for j, b in enumerate(right):
            x, y = term(a, f"a{i}"), term(b, f"b{j}")
            if x is not None and y is not None:
                rows[i+j].append(x+y)
    return rows


def contradiction(words):
    rows = diagonals(*words)
    pairs = []
    for i, row in enumerate(rows):
        for (a,), (d,) in itertools.permutations((term for term in row if len(term) == 1), 2):
            pairs.append((i, a, d))
    contraction = None
    for i, a, d in pairs:
        for j, row in enumerate(rows):
            if len(row) != 2 or any(len(term) != 2 for term in row):
                continue
            for first, second in itertools.permutations(row):
                if contraction is None and a in first and d in second:
                    contraction = {"lemma": "leaf_contraction", "diagonals": [i, j],
                                   "unit_weights": [a, d], "contracted_terms": [first, second]}
    if contraction is None:
        raise ValueError(f"Missing two-diagonal contraction for {words}")
    exact_pairs = [(i, a, b) for i, a, b in pairs if len(rows[i]) == 2]
    for i, a, b in exact_pairs:
        for j, aa, c in exact_pairs:
            if aa != a or c == b:
                continue
            for k, cc, f in exact_pairs:
                if cc != c:
                    continue
                for n, row in enumerate(rows):
                    if len(row) != 2:
                        continue
                    for prod, single in itertools.permutations(row):
                        if single == (f,) and len(prod) == 2 and b in prod:
                            contraction["second_proof"] = {
                                "lemma": "leaf_identification", "diagonals": [i, j, k, n],
                                "identified": [b, c], "contracted_term": prod}
                            return contraction
    return contraction


def check_leaves(path):
    checked = []
    with ZipFile(path) as z:
        for degree in range(2, 22):
            for m in range(1, degree//2+1):
                n = degree-m
                for words in json.loads(z.read(f"{m:02}-{n:02}.json")):
                    checked.append({"degrees": [m, n], "words": words, **contradiction(words)})
    if len(checked) != 8:
        raise ValueError(f"Unexpected number of certificate leaves: {len(checked)}")
    return checked


def product(A, B):
    return Counter(i+j for i in A for j in B)


def frame(A, B, g):
    F = product(A, B)
    d, L = 2*g+3, 3*g+3
    assert all(n <= d or n >= L for n in F) and max(F) == 5*g+6
    assert set(F.values()) == {1} and F[d] == F[L] == F[0] == 1
    p = d-max(B)
    s = max(i for i in A if i <= d)
    qr = d-max(max(A)-i for i in A if max(A)-i <= d)
    return p, d-s, qr, F


def interfaces(g):
    d, L = 2*g+3, 3*g+3
    M, b = 4*g+3, g+3
    cases = []
    for q in (0, 1):
        A = {0, d-q, M}
        B = {0, q, g+q, b}
        p, actual, qr, F = frame(A, B, g)
        clipped = product([i for i in A if i <= g], [j for j in B if j <= q])
        assert (p, actual) == (g, q)
        assert F[g+q] == 1 and clipped[g+q] == 0
        cases.append({"p": p, "q": q, "qr": qr, "inequality_at": g+q,
                      "full_coefficient": 1, "rectangle_coefficient": 0})

    A, B = {0, 2*g, 2*g+2, M}, {0, 1, b}
    p, q, qr, _ = frame(A, B, g)
    z = 3-q
    assert (p, q, z, qr) == (g, 1, 2, 0)
    distinct = {"A": sorted(A), "B": sorted(B), "q": q, "z": z, "qr": qr}

    A, B = {0, g+3, L, L+2}, {0, g, 2*g+1}
    p, q, _, F = frame(A, B, g)
    t = g+3-p-q
    DE = product([i-L for i in A if i >= L], [j for j in B if j <= q])
    assert (p, q, t) == (2, g, 1) and F[L+t] == 1 and DE[t] == 0
    W = {0, d}
    back = {i-g for i in W if i >= g}
    assert back == {g+3} and 0 not in back
    return {"g": g, "edge_cuts": cases, "reflected_widths": distinct,
            "wide_corner": {"m": t, "full": F[L+t], "rectangle": DE[t]},
            "binomial_high_window_support": sorted(back)}


def optimized(K):
    # Only L<2d can distinguish the tests. A new corner satisfies d≤2K-3.
    def covers(d, L, layer):
        return any(2*t <= d+layer and 2*d <= L+t for t in range(K+1))
    actual = [(d, L) for d in range(1, 2*K+2) for L in range(d+1, 2*d)
              if covers(d, L, 3) and not covers(d, L, 2)]
    expected = [(2*t-3, 3*t-6) for t in range(4, K+1)]
    assert actual == expected
    return {"K": K, "new_corners": len(actual), "last": actual[-1],
            "total_above_32": sum(d+L > 32 for d, L in actual),
            "total_above_66": sum(d+L > 66 for d, L in actual)}


def older_cuts(g):
    d, L = 2*g+3, 3*g+3
    n = L+d
    support = set(range(d+1)) | (set(range(L, n+1)) - {L+1})
    examined = 0
    for direction in (support, {n-i for i in support}):
        coords = sorted(direction)
        for v, j in zip(coords, coords[1:]):
            w, gap = n-j, j-v
            assert not (j >= max(2*v, w))
            assert not (abs(v-w) <= gap and max(v, w) <= 2*gap)
            assert not (abs(v-w) <= gap and min(v, w) <= gap+2)
            examined += 1
        for width in range((n-1)//2+1):
            j = n-width
            assert 3*width > 2*j+2 or any(width < i < j for i in direction)
    return {"g": g, "d": d, "L": L, "degree": n, "oriented_cuts": examined}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    results = {"finite_leaves": check_leaves(args.certificate),
               "interfaces": [interfaces(g) for g in (4, 5, 6, 13)],
               "optimized_transfers": [optimized(K) for K in (10, 21, 26, 32, 66)],
               "other_cuts": [older_cuts(g) for g in (13, 14, 21)]}
    args.out.write_text(json.dumps(results, indent=2)+"\n", encoding="utf8", newline="\n")
    print("8 finite profiles independently eliminated; exact interface tests at 4 gap sizes; "
          "5 optimized transfer comparisons; all cuts checked in 3 example products.")


if __name__ == "__main__":
    main()
