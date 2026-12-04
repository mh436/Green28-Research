"""Check the one-cell theorem's cuts, corner diagonals and small support pairs exactly."""

import argparse
import json
from collections import Counter
from pathlib import Path


def require(condition, context):
    if not condition:
        raise ValueError(context)


def positions(bits):
    while bits:
        lowest = bits & -bits
        yield lowest.bit_length() - 1
        bits ^= lowest


def subsets(bits):
    sub = bits
    while True:
        yield sub
        if not sub:
            break
        sub = (sub - 1) & bits


def parts(k, p, q):
    """Masks computed by translating actual mandatory support positions across the gap."""
    d, shift = 2*k - 1, 3*k - 2
    b, s, m = d-p, d-q, shift+p

    def allowed(e):
        return e <= d or e >= shift

    left = [i for i in range(m+1) if (i <= s or i >= shift) and allowed(i+b)]
    right = [j for j in range(b+1) if allowed(s+j)]
    return left, right


def rules(k, p, q):
    r, t = p+q, k-p-q
    if q == 0:
        bottom = 'constant'
    elif min(p, q) >= 2:
        bottom = 'given_window'
    elif max(p, q) <= k-2:
        bottom = 'clean_short_factor'
    else:
        bottom = 'corner'
    if t == 0:
        top = 'monomial'
    elif min(r, t) >= 2:
        top = 'given_window'
    elif q+r >= 2 and p <= k-2:
        top = 'clean_short_factor'
    else:
        top = 'corner'
    return bottom, top


def check_corner(k, p, q, left, right):
    d, shift = 2*k-1, 3*k-2
    n, b, s, m = d+shift, d-p, d-q, shift+p

    def pairs(e):
        return {(i, e-i) for i in left if e-i in right}

    def equal(e, expected):
        require(pairs(e) == set(expected), ('wrong diagonal', k, p, q, e, pairs(e)))

    def contains(e, expected):
        require(set(expected) <= pairs(e), ('missing diagonal terms', k, p, q, e))

    if (p, q) == (0, k):
        contains(shift, [(m, 0), (s, b)])
        require(m != s, ('same pair', k, p, q))
    elif (p, q) == (0, k-1):
        contains(shift, [(m, 0), (k-1, b)])
        for e in range(k):
            require({ij for ij in pairs(e) if ij[0] != k-1} == {(0, e)},
                    ('bottom corner after saturation', k, p, q, e))
    elif (p, q) == (1, k-1):
        equal(n-1, [(shift, b)])
        equal(shift, [(shift, 0), (k, b)])
        extras = {ij for e in range(k+1) for ij in pairs(e) if ij[0] > p or ij[1] > q}
        require(extras == {(k, 0)}, ('unit subtraction', k, extras))
    elif (p, q) == (1, 0):
        equal(1, [(1, 0)])
        equal(k-1, [(0, k-1)])
        equal(d, [(d, 0), (1, b), (k, k-1)])
        contains(shift, [(shift, 0), (d, k-1), (k, b)])
        top_tip = {(i, j) for i, j in pairs(n-k) if i >= shift and j >= shift-s}
        require(top_tip == {(shift, k-1)}, ('top product at its tip', k, top_tip))
    elif (p, q) == (k-1, 0):
        require(set(right) == {0, k-1, k}, ('trinomial support', k, right))
        contains(m, [(m, 0), (shift, k-1)])
        equal(m+1, [(shift, k), (shift+1, k-1)])
        equal(shift+1, [(shift+1, 0), (d, k)])
        contains(d, [(d, 0), (k-1, k)])
        equal(k-1, [(k-1, 0), (0, k-1)])
    elif (p, q) == (k-1, 1):
        left_star, right_star = parts(k, k-1, 0)
        require({m-i for i in left} <= set(left_star) and m-s == d,
                ('reflected long factor', k, p, q))
        require({b-j for j in right} == set(right_star), ('reflected trinomial', k))
    else:
        raise ValueError(('unexpected corner', k, p, q))


def geometry(k):
    d, h, shift = 2*k-1, k-1, 3*k-2
    n = shift+d
    count = Counter()
    corners = set()
    for p in range(k+1):
        for q in range(k-p+1):
            r, t = p+q, k-p-q
            left, right = parts(k, p, q)
            b, s, m = d-p, d-q, shift+p
            count['parameter_rows'] += 1
            if r == 0:
                require(b == s == d and d > 0, ('coincident positive endpoints', k))
                continue
            bottom, top = rules(k, p, q)
            if 'corner' in (bottom, top):
                check_corner(k, p, q, left, right)
                corners.add((p, q))
            if bottom == 'clean_short_factor':
                require(min(p, q) <= 1, ('no short factor at bottom', k, p, q))
            if top == 'clean_short_factor':
                require(min(p, t) <= 1, ('no short factor at top', k, p, q))
            for i in left:
                for j in right:
                    e = i+j
                    if d < e < shift:
                        continue
                    count['compatible_positions'] += 1
                    low_target = i <= p and j <= q
                    high_target = i >= shift and j >= shift-s
                    if low_target:
                        require(e <= r <= k, ('outside bottom window', k, p, q, i, j))
                    else:
                        require(e >= min(h+p, h+q), ('bottom bound', k, p, q, i, j))
                        if e <= k:
                            count['extra_bottom_positions'] += 1
                            require(bottom != 'given_window', ('dirty bottom', k, p, q, i, j))
                        if e <= r:
                            require(bottom != 'clean_short_factor', ('dirty bottom product', k, p, q, i, j))
                    if high_target:
                        require(n-e <= p+t <= k, ('outside top window', k, p, q, i, j))
                    else:
                        require(n-e >= min(h+r, h+t), ('top bound', k, p, q, i, j))
                        if n-e <= k:
                            count['extra_top_positions'] += 1
                            require(top != 'given_window', ('dirty top', k, p, q, i, j))
                        if n-e <= p+t:
                            require(top != 'clean_short_factor', ('dirty top product', k, p, q, i, j))
    expected = {(0, k), (0, k-1), (1, k-1), (1, 0), (k-1, 0), (k-1, 1)}
    require(corners == expected, ('exhaustion of outstanding corners', k, corners))
    return {'k': k, **count, 'checked_corner_rows': len(corners)}


def small_supports(k):
    """Enumerate genuine support pairs directly from the gap, before using the cut lemmas."""
    d, shift = 2*k-1, 3*k-2
    n = d+shift
    low_mask = (1 << (d+1))-1
    gap = ((1 << shift)-1) ^ low_mask
    seam = (1 << d) | (1 << shift)
    all_unit = collision = survivors = 0
    extra_low = extra_high = both = 0
    for b in range(1, d+1):
        m = n-b
        fixed_right = 1 | (1 << b)
        possible_right = (1 << b)-2
        for inside_right in subsets(possible_right):
            right = fixed_right | inside_right
            allowed_left = sum(1 << i for i in range(m+1) if not ((right << i) & gap))
            fixed_left = 1 | (1 << m)
            if (allowed_left & fixed_left) != fixed_left:
                continue
            crosses = low_mask & ~((1 << (shift-b))-1)
            if not (allowed_left & crosses):
                continue
            for inside_left in subsets(allowed_left ^ fixed_left):
                left = fixed_left | inside_left
                if not (left & crosses):
                    continue
                occupied = repeated = 0
                left_exponents = list(positions(left))
                for i in left_exponents:
                    row = right << i
                    repeated |= occupied & row
                    occupied |= row
                if (occupied & seam) != seam:
                    continue
                if repeated:
                    collision += 1
                    unique = occupied ^ repeated
                    # A unique strictly positive product summand must be 1. On a
                    # repeated diagonal a pair of such forced units is impossible.
                    forced_left = fixed_left
                    forced_right = fixed_right
                    for i in left_exponents:
                        partners = right & (unique >> i)
                        if partners:
                            forced_left |= 1 << i
                            forced_right |= partners
                    if not any((forced_right << i) & repeated for i in positions(forced_left)):
                        survivors += 1
                    continue
                all_unit += 1
                s, p = (left & low_mask).bit_length()-1, d-b
                q = d-s
                has_low = has_high = False
                for i in left_exponents:
                    for j in positions(right):
                        if i+j <= k and (i > p or j > q):
                            has_low = True
                        if i+j >= n-k and (i < shift or j < shift-s):
                            has_high = True
                extra_low += has_low
                extra_high += has_high
                both += has_low and has_high
    return {'k': k, 'd': d, 'L': shift, 'crossing_support_pairs': all_unit+collision,
            'binary_products_with_all_weights_one': all_unit,
            'support_pairs_with_repeated_sums': collision,
            'repeated_sum_pairs_surviving_forced_units': survivors,
            'binary_products_contaminating_old_bottom': extra_low,
            'binary_products_contaminating_old_top': extra_high,
            'binary_products_contaminating_both_old_windows': both}


def explicit(k):
    d, shift = 2*k-1, 3*k-2
    n = d+shift
    left, right = [0, d, 2*d], [0, k-1]
    sums = Counter(i+j for i in left for j in right)
    require(all(w == 1 for w in sums.values()), ('non-binary example', k))
    low = sorted(e for e in sums if e <= d)
    high = sorted(e-shift for e in sums if e >= shift)
    p_window = sorted(e for e in sums if e <= k)
    q_window = sorted(e-(n-k) for e in sums if e >= n-k)
    require(low == [0, k-1, d] and high == [0, k, d] and len(sums) == 6,
            ('different blocks', k, low, high))
    require(p_window == [0, k-1] and q_window == [1, k], ('different windows', k))
    p, q = d-max(right), d-max(i for i in left if i <= d)
    extra_low = [[i, j] for i in left for j in right if i+j <= k and (i > p or j > q)]
    extra_high = [[i, j] for i in left for j in right if i+j >= n-k and (i < shift or j < shift-d+q)]
    require(extra_low == [[0, k-1]] and extra_high == [[2*d, 0]], ('different extra pairs', k))
    return {'k': k, 'A': left, 'B': right, 'V': low, 'W': high, 'P': p_window, 'Q': q_window,
            'extra_bottom': extra_low, 'extra_top': extra_high}


def fair_by_degrees(support):
    """Certify each positive degree splitting contains a forced binomial factor."""
    first = min(support)
    normalized = sorted(e-first for e in support)
    degree = normalized[-1]
    splits = [[a, degree-a] for a in normalized if 0 < a <= degree-a and degree-a in normalized]
    require(all(a == normalized[1] for a, _ in splits), ('uncertified split', normalized, splits))
    return {'initial_power': first, 'positive_degree_splits': splits}


def corner_examples(k):
    h, d, shift = k-1, 2*k-1, 3*k-2
    n = d+shift
    cases = [
        ((0, h), [0, k, shift], [0, d]),
        ((1, h), [0, k, shift+1], [0, h, d-1]),
        ((1, 0), [0, d, shift+1], [0, h, d-1]),
        ((1, 0), [0, d, shift, shift+1], [0, d-1]),
        ((h, 0), [0, d, shift+h], [0, h, k]),
        ((h, 0), [0, d-1, d, shift+h], [0, k]),
        ((h, 1), [0, d-1, shift+h], [0, 1, k]),
    ]
    checked = []
    for (p, q), left, right in cases:
        sums = Counter(i+j for i in left for j in right)
        require(all(value == 1 for value in sums.values()), ('colliding example', k, left, right))
        require({0, d, shift, n} <= sums.keys() and all(e <= d or e >= shift for e in sums),
                ('not two full blocks', k, left, right))
        require((d-max(right), d-max(i for i in left if i <= d)) == (p, q),
                ('different corner', k, left, right))
        v = sorted(e for e in sums if e <= d)
        w = sorted(e-shift for e in sums if e >= shift)
        prefix = sorted(e for e in sums if e <= k)
        suffix = sorted(e-(n-k) for e in sums if e >= n-k)
        certificates = {name: fair_by_degrees(support) for name, support in [('V', v), ('P', prefix), ('Q', suffix)]}
        checked.append({'p': p, 'q': q, 'A': left, 'B': right, 'V': v, 'W': w, 'P': prefix, 'Q': suffix,
                        'a_L': int(shift in left), 'b_at_k_minus_1': int(h in right),
                        'factor_degree_certificates': certificates})
    edges = {(v['a_L'], v['b_at_k_minus_1']) for v in checked if (v['p'], v['q']) == (1, 0)}
    require(edges == {(1, 0), (0, 1)}, ('corner sharpness', k, edges))
    return checked


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--geometry-max-k', type=int, default=32)
    parser.add_argument('--support-max-k', type=int, default=9)
    output = parser.add_mutually_exclusive_group()
    output.add_argument('--write', type=Path, metavar='FILE')
    output.add_argument('--check', type=Path, metavar='FILE')
    args = parser.parse_args()
    if args.geometry_max_k < 3 or args.support_max_k < 2:
        parser.error('the geometry range begins at 3 and the full support range at 2')
    rows = [geometry(k) for k in range(3, args.geometry_max_k+1)]
    supports = [small_supports(k) for k in range(2, args.support_max_k+1)]
    examples = [explicit(k) for k in sorted({2, 3, args.geometry_max_k})]
    corners = [corner_examples(k) for k in range(3, args.geometry_max_k+1)]
    data = {'method': 'Exact integer support arithmetic; forced units are a necessary test on repeated-sum support pairs.',
            'geometric_rows': rows, 'full_support_rows': supports, 'explicit_interior_mixtures': examples,
            'realized_corner_examples': {'k_range': [3, args.geometry_max_k], 'instances': sum(map(len, corners)),
                                         'examples_at_k_3': corners[0]}}
    if args.check:
        require(json.loads(args.check.read_text(encoding='utf-8')) == data, 'recorded evidence differs')
    elif args.write:
        args.write.write_text(json.dumps(data, indent=2)+'\n', encoding='utf-8', newline='\n')
    else:
        print(json.dumps(data, indent=2))
        return
    print(f"{sum(v['compatible_positions'] for v in rows):,} candidate index pairs; "
          f"{sum(v['crossing_support_pairs'] for v in supports):,} full crossing supports; "
          f"{sum(v['checked_corner_rows'] for v in rows)} corner rows checked.")


if __name__ == '__main__':
    main()
