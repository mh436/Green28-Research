"""Exact multilayer support, short-band and step-compression checks."""

import argparse
import json
from collections import Counter
from pathlib import Path


def require(ok, context):
    if not ok:
        raise ValueError(context)


def interval(a, b):
    return range(a, b+1)


def bit_positions(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit


def submasks(mask):
    sub = mask
    while True:
        yield sub
        if not sub:
            break
        sub = (sub-1) & mask


def compress(g, h, p, q, qr, u, left, right):
    a_ranges = [(0, p), (p+qr, h-u), (h-u, h-q), (h, h+p)]
    b_ranges = [(0, q), (q, h-p-qr), (h-p-qr, h-p)]
    encoded_a = [(m, e) for m, (a, b) in enumerate(a_ranges) for e in interval(a, b)]
    encoded_b = [(m, e) for m, (a, b) in enumerate(b_ranges) for e in interval(a, b)]
    def flat(pool, step):
        return {m*step+u for m, u in pool}
    d, shift = 2*g+h, 3*g+h
    j = g+u
    raw_left = {i for i in left if not d < i+j < shift}
    require(raw_left == flat(encoded_a, g) and set(right) == flat(encoded_b, g),
            ('cluster cover', g, h, p, q, qr, u))
    layers = [set() for _ in range(6)]
    for m, e in encoded_a:
        for n, f in encoded_b:
            layers[m+n].add(e+f)
    require(all(max(a)-min(b) <= h for a, b in zip(layers, layers[1:])),
            ('adjacent layers', g, h, p, q, qr, u))
    exceptional = (q == 0 and p+qr == h and u == 0) or (qr == 0 and p+q == h and u == q)
    if not exceptional:
        require(all(max(a)-min(b) < h for a, b in zip(layers, layers[1:])),
                ('tight adjacent-layer margin', g, h, p, q, qr, u))
    encoded_sums = [(m, e) for m, entries in enumerate(layers) for e in entries]
    require(len(flat(encoded_sums, g)) == len(encoded_sums) == len(flat(encoded_sums, h+1)),
            ('lost / introduced equalities', g, h, p, q, qr, u))
    if not exceptional:
        require(len(flat(encoded_sums, h)) == len(encoded_sums), ('tight collision', g, h, p, q, qr))
    small_g = h+1
    for m, e in encoded_sums:
        old = m*g+e
        new = m*small_g+e
        require((d < old < shift) == (2*small_g+h < new < 3*small_g+h),
                ('gap under representative compression', g, h, m, e))
    require(max(flat(encoded_sums, h+1)) == 7*h+5, ('compressed degree', h))
    return len(encoded_a)*len(encoded_b)


def row(g, h):
    d, shift, k = 2*g+h, 3*g+h, g+h
    counts = Counter()
    for p in range(k+1):
        b, m = d-p, shift+p
        for q in range(k-p+1):
            s = d-q
            for qr in range(k-p-q+1):
                first = g+p+qr
                if p+q == 0 or p+qr == 0:
                    continue
                counts['two_ended_parameter_rows'] += 1
                left = [i for i in range(m+1) if not d < i < shift and not d < i+b < shift
                        and (i > d or (i <= s and (i+b < shift or first <= i)))]
                right = [j for j in range(b+1) if not d < s+j < shift and not d < first+j < shift]
                require(all(j <= q or b-j <= qr or g+q <= j <= g+h-p-qr for j in right),
                        ('missed middle band', g, h, p, q, qr))
                if p >= g:
                    require(len(right) <= h+2, ('B sparse', g, h, p, q, qr))
                if q >= g or qr >= g:
                    require(len(left) <= 2*h+3, ('A sparse', g, h, p, q, qr))
                if p+q+qr <= h:
                    require(len(right) <= h-p+3, ('middle sparsity', g, h, p, q, qr))
                if max(p, q, qr) < g and p+q+qr > h:
                    require(all(j <= q or b-j <= qr for j in right), ('not covered by ends', g, h, p, q, qr))
                    counts['clean_two_end_rows'] += 1
                    for reverse, width in [(False, q), (True, qr)]:
                        cutoff = k if min(p, width) > h else p+width
                        for i in left:
                            for j in right:
                                if d < i+j < shift:
                                    continue
                                ai, bj = (m-i, b-j) if reverse else (i, j)
                                counts['clean_window_pair_tests'] += 1
                                require((ai+bj <= cutoff) == (ai <= p and bj <= width),
                                        ('unclean genuine subproduct', g, h, p, q, qr, i, j, reverse))
                if g > h:
                    centers = [j for j in right if j > q and b-j > qr]
                    for j in centers:
                        counts['actual_middle_position_candidates'] += 1
                        counts['compression_pair_tests'] += compress(g, h, p, q, qr, j-g, left, right)
    return counts


def finite_supports(g, h=2):
    d, shift, k, n = 2*g+h, 3*g+h, g+h, 5*g+2*h
    low = (1 << (d+1))-1
    gap = ((1 << shift)-1) ^ low
    seam = (1 << d) | (1 << shift)
    count = Counter()
    witness = None
    for b in range(1, d+1):
        m = n-b
        fixed_b = 1 | (1 << b)
        for interior_b in submasks((1 << b)-2):
            bs = fixed_b | interior_b
            possible_a = sum(1 << i for i in range(m+1) if not ((bs << i) & gap))
            fixed_a = 1 | (1 << m)
            crossing = low & ~((1 << (shift-b))-1)
            if (possible_a & fixed_a) != fixed_a or not (crossing & possible_a):
                continue
            for interior_a in submasks(possible_a ^ fixed_a):
                a = fixed_a | interior_a
                x = a & crossing
                if not x:
                    continue
                occupied = repeated = 0
                for i in bit_positions(a):
                    new = bs << i
                    repeated |= occupied & new
                    occupied |= new
                if occupied & seam != seam:
                    continue
                count['crossing_support_pairs'] += 1
                p = d-b
                q = d-(x.bit_length()-1)
                qr = (x & -x).bit_length()-1-g-p
                mid = [j for j in bit_positions(bs) if j > q and b-j > qr]
                if mid:
                    count['middle_support_pairs_before_weight_tests'] += 1
                    require(p+q+qr <= h, ('uncovered actual middle', g, h))
                if repeated:
                    if mid:
                        unique = occupied ^ repeated
                        unit_a, unit_b = fixed_a, fixed_b
                        for i in bit_positions(a):
                            partners = bs & (unique >> i)
                            if partners:
                                unit_a |= 1 << i
                                unit_b |= partners
                        if all(not ((unit_b << i) & repeated) for i in bit_positions(unit_a)):
                            count['middle_repeated_sums_surviving_forced_units'] += 1
                    continue
                count['all_unit_binary_products'] += 1
                if mid:
                    count['genuine_middle_cases'] += 1
                    if witness is None:
                        witness = {'A': list(bit_positions(a)), 'B': list(bit_positions(bs)), 'p': p,
                                   'q': q, 'q_reverse': qr, 'middle': mid}
                count['both_B_ends_shorter_than_spacing'] += max(q, qr) < g
    wanted = ['crossing_support_pairs', 'all_unit_binary_products', 'middle_support_pairs_before_weight_tests',
              'middle_repeated_sums_surviving_forced_units', 'genuine_middle_cases', 'both_B_ends_shorter_than_spacing']
    return {'g': g, 'h': h, 'k': k, 'degree': n, **{f: count[f] for f in wanted},
            'sample_with_middle': witness}


def interior_example(g, h):
    d, shift, k = 2*g+h, 3*g+h, g+h
    n = shift+d
    left, right = [0, d, 2*d], [0, g]
    pairs = [(i, j) for i in left for j in right]
    support = sorted(i+j for i, j in pairs)
    require(support == [0, g, d, shift, 2*d, n] and len(set(support)) == 6, ('mixed example', g, h))
    extra_low = [[i, j] for i, j in pairs if i+j <= k and (i > d-g or j > 0)]
    extra_high = [[i, j] for i, j in pairs if i+j >= n-k and (i < shift or j < g)]
    require(extra_low == [[0, g]] and extra_high == [[2*d, 0]], ('unexpected contaminants', g, h))
    require(k-g == 2*d-(n-k) == h, ('depth', g, h))
    return {'g': g, 'h': h, 'A': left, 'B': right, 'F': support, 'extra_low': extra_low, 'extra_high': extra_high}

def real_middle():
    g, h = 5, 4
    d, shift, k, n = 2*g+h, 3*g+h, g+h, 5*g+2*h
    a, b = [0, 7, 14, 21], [0, 6, 12]
    sums = sorted(i+j for i in a for j in b)
    require(len(sums) == len(set(sums)) and all(e <= d or e >= shift for e in sums), 'fourth-layer example')
    require({0, d, shift, n} <= set(sums), 'missing full blocks')
    crossing = [i for i in a if i <= d and i+max(b) >= shift]
    p, q, qr = d-max(b), d-max(crossing), min(crossing)-g-(d-max(b))
    middle = [j for j in b if j > q and max(b)-j > qr]
    require((p, q, qr, middle) == (2, 0, 0, [6]), 'bad fourth-layer parameters')
    v = [i for i in sums if i <= d]
    prefix = [i for i in sums if i <= k]
    suffix = [i-(n-k) for i in sums if i >= n-k]
    def splits(support):
        low = min(support)
        normalized = sorted(i-low for i in support)
        degree = max(normalized)
        return [[i, degree-i] for i in normalized if 0 < i <= degree-i and degree-i in normalized]
    require(splits(v) == [[7, 7]] and not splits(prefix) and not splits(suffix), 'local fairness degree tests')
    return {'h': h, 'g': g, 'A': a, 'B': b, 'F': sums, 'V': v, 'P': prefix, 'Q': suffix,
            'p': p, 'q': q, 'q_reverse': qr, 'actual_middle': middle,
            'V_positive_degree_splits': splits(v)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-g', type=int, default=16)
    parser.add_argument('--max-h', type=int, default=6)
    parser.add_argument('--full-h2-through-g', type=int, default=7)
    out = parser.add_mutually_exclusive_group()
    out.add_argument('--write', type=Path)
    out.add_argument('--check', type=Path)
    args = parser.parse_args()
    if min(args.max_g, args.max_h, args.full_h2_through_g) < 1:
        parser.error('positive scan bounds required')
    rows = []
    totals = Counter()
    for h in range(args.max_h+1):
        count = Counter()
        for g in range(1, args.max_g+1):
            count.update(row(g, h))
        totals.update(count)
        rows.append({'h': h, **dict(sorted(count.items()))})
    full = [finite_supports(g) for g in range(1, args.full_h2_through_g+1)]
    h3 = [finite_supports(g, 3) for g in range(1,5)]
    h2_representatives = full[:3] if len(full) >= 3 else [finite_supports(g) for g in range(1,4)]
    for representative in h2_representatives+h3:
        require(representative['genuine_middle_cases'] == 0
                and representative['middle_repeated_sums_surviving_forced_units'] == 0,
                ('unresolved small-layer middle case', representative))
    # At h=2, p=1, q=0, qr=1, u=0 the interval boxes permit (g+2,0)
    # and (0,2g). Substitution g=2 would identify their different original sums.
    hull_example = {'h': 2, 'p': 1, 'q': 0, 'q_reverse': 1, 'middle_offset': 0,
                    'original_g': 3, 'original_sums': [3+2, 2*3], 'new_sums_at_g_2': [2+2, 2*2],
                    'scope': 'Index ranges only; this is not asserted to be a feasible binary factorization.'}
    data = {'g_range': [1, args.max_g], 'h_range': [0, args.max_h], 'totals': dict(sorted(totals.items())),
            'by_layer': rows, 'full_h2_supports': full, 'full_h3_representatives': h3,
            'smaller_spacing_hull_collision': hull_example, 'fourth_layer_real_middle': real_middle(),
            'interior_witnesses': [interior_example(5, h) for h in range(1, args.max_h+1)]}
    if args.check:
        require(json.loads(args.check.read_text(encoding='utf8')) == data, 'recorded geometry differs')
    elif args.write:
        args.write.write_text(json.dumps(data, indent=2)+'\n', encoding='utf8', newline='\n')
    else:
        print(json.dumps(data, indent=2))
        return
    print(f"{totals['two_ended_parameter_rows']:,} two-ended parameter rows, "
          f"{totals['compression_pair_tests']:,} compression pair tests, "
          f"{sum(r.get('crossing_support_pairs', 0) for r in full):,} crossing support pairs at h=2.")


if __name__ == '__main__':
    main()
