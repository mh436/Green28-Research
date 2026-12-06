"""Exact finite checks for the separate arguments in Green28-R20-golden-geometry.txt."""
from collections import Counter
from itertools import product
import json


ZERO, ONE, U, V, W = (0, 0), (1, 0), (0, 1), (1, -1), (-1, 2)


def rows():
    """Count all positive ordinary entries; u^2=1-u, at most one ordinary w."""
    result = {}
    expected = {
        "0": ["", "1", "uv", "vvw"],
        "1": ["v"],
        "u": ["u", "vw"],
        "v": ["vv"],
        "w": ["uw"],
    }
    for name, (x, y) in zip(expected, [ZERO, ONE, U, V, W]):
        patterns = []
        # Each fractional summand is at least w>1/5. Thus at most four suffice.
        for n, i, j, k in product(range(2), range(5), range(5), range(2)):
            value = (y+n+j-k, x-y+i-j+2*k)
            if value in (ZERO, ONE):
                patterns.append("1"*n+"u"*i+"v"*j+"w"*k)
        result[name] = sorted(patterns)
        assert result[name] == expected[name]
    return result


def prefixes(limit=16):
    """Enumerate all 0/1 lower unit masks through a candidate first -2."""
    candidates = 0
    witnesses = []
    stats = Counter()
    for end in range(2, limit+1):
        for mask in range(1, 1 << end):
            unit = [1]+[(mask >> (j-1)) & 1 for j in range(1, end+1)]
            alpha = unit.index(1, 1)
            if alpha == end:
                continue
            candidates += 1
            f = [1]
            for n in range(1, end+1):
                f.append(-sum(unit[i]*f[n-i] for i in range(1, n+1)))
                if n != alpha and n != end and f[-1] not in (0, 1):
                    break
            if len(f) != end+1 or f[end] != -2 or f[alpha] != -1:
                continue
            first_positive = f.index(1, 1)
            assert first_positive >= 2*alpha and first_positive % alpha == 0
            assert end == first_positive+alpha
            delta = end-alpha
            assert unit[alpha] == unit[end] == 1 and end-alpha == delta
            assert any(unit[i]*unit[i+delta] for i in range(end-delta+1))
            stats[end] += 1
            if len(witnesses) < 5:
                witnesses.append(dict(end=end, alpha=alpha,
                                      units=[i for i, value in enumerate(unit) if value], f=f))
    assert sum(stats.values()) > 0
    return dict(maximum_degree=limit, masks_checked=candidates, possible_prefixes=sum(stats.values()),
                prefixes_with_disjoint_unit_translates=0, count_by_degree=stats,
                examples_before_disjointness=witnesses)


def old_control():
    """The R19 balanced control, with the row centered at left+99 added."""
    t, left, top = 100, 200000, 500000
    units = [0, 40, 99, 101, 1000, 10000]
    isolated = [p for p in units if abs(p-t) != 1]
    b = {0: ONE, top: ONE, left: W, left+1: W}
    for p in isolated:
        for q in [q for q in isolated[:3] if q != p][:2]:
            for offset in (0, 1):
                b[left+p-q+offset] = V
    for origin, values in [(left+99, [V, U, U, V]), (left+99-1000, [V, ZERO, ZERO, V])]:
        for j, value in enumerate(values):
            b[origin+j] = value
    b.update({t: V, t+40: U, top-9900: V, top-18900: U})
    def coefficient(center):
        x, y = b.get(center, ZERO)
        a, c = y, x-y
        for p in units:
            i, j = b.get(t+center-p, ZERO)
            a += i
            c += j
        return a, c
    tested = sorted({site+offset for site in (left, left+1) for offset in [p-t for p in units]+[0]})
    assert len(tested) == 12 and all(coefficient(center) == ONE for center in tested)
    center = left+99
    assert b[center] == V and b[center+1] == U
    assert coefficient(center) not in (ZERO, ONE)
    return dict(third_rows_checked=len(tested), center=center, degree=t+center,
                coefficient_in_basis_one_u=coefficient(center), center_value="v",
                ordinary_neighbor_index=center+1, ordinary_neighbor_value="u")


if __name__ == "__main__":
    print(json.dumps(dict(complete_row_lists=rows(), prefix_control=prefixes(),
                          previous_balanced_control=old_control()), sort_keys=True, indent=2))
