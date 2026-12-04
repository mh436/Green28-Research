"""Verify unequal two-block windows and compare a 143-degree witness against prior cuts."""

import argparse
import json
from collections import Counter
from pathlib import Path


def require(condition, context):
    if not condition:
        raise ValueError(context)


def spectra(left, right, v, w, shift):
    n = shift+w
    sums = Counter(i+j for i in left for j in right)
    require(all(a == 1 for a in sums.values()), ('multiple positive representations', left, right))
    support = sorted(sums)
    require({0, v, shift, n} <= set(support) and max(support) == n, 'endpoints')
    require(all(e <= v or e >= shift for e in support), 'occupied gap')
    return support


def compare_cuts(support):
    n = max(support)
    rows = []
    for u, j in zip(support, support[1:]):
        upper_degree = n-j
        hasan_low = j >= max(2*u, upper_degree)
        hasan_high = n-u >= max(2*upper_degree, u)
        hasan_either = n >= u+upper_degree+max(u, upper_degree)
        c64 = u == upper_degree and u >= 2 and j >= 2*u-1
        rows.append({'last_low': u, 'first_high': j, 'high_degree': upper_degree,
                     'hasan_low_margin': j-max(2*u, upper_degree),
                     'hasan_high_margin': n-u-max(2*upper_degree, u),
                     'hasan_either_margin': n-u-upper_degree-max(u, upper_degree),
                     'c64_equal_degrees': u == upper_degree, 'c64_shift_margin': j-(2*u-1)})
        require(not any([hasan_low, hasan_high, hasan_either, c64]), ('earlier direct cut', u, j))
    equal = []
    with_support = []
    for degree in range(n+1):
        shift = n-degree
        deficit = max(0, 2*degree-shift)
        if degree < shift and 2*deficit <= degree:
            equal.append(degree)
            if all(i <= degree or i >= shift for i in support):
                with_support.append(degree)
    require(not with_support, ('embedded old equal-degree intrinsic window', with_support))
    max_width = max(equal)
    central = [e for e in support if max_width < e < n-max_width]
    require(central, 'missing central obstruction')
    return {'adjacent_cuts': rows,
            'equal_degree_geometry_max_possible_width': max_width,
            'old_equal_degree_geometries_containing_support': with_support,
            'occupied_inside_forbidden_equal_degree_gap': central,
            'positive_doublings': [[x, 2*x] for x in support if x and 2*x in support]}


def geometry(max_degree):
    """Enumerate admissible positions from mandatory translates before selecting target pairs."""
    rows = []
    for K in range(1+max_degree//2):
        counts = Counter()
        for v in range(2*K+1, max_degree+1):
            for w in range(K+1, max_degree+1):
                if v == w:
                    continue
                lower = max(2*v, v+w)-K
                # Larger shifts always give s+b<L because b<=min(v,w).
                for shift in range(lower, v+min(v, w)+1):
                    n = shift+w
                    require(v < shift and 2*v < n < 2*shift, ('orientation', K, v, w, shift))
                    low_end = 2*v-shift
                    high_begin = 2*shift-v
                    require(0 <= low_end <= K and 0 <= n-high_begin <= K,
                            ('window widths', K, v, w, shift, low_end, n-high_begin))
                    counts['crossing_possible_parameter_rows'] += 1
                    for b in range(min(v, w)+1):
                        m = n-b
                        for s in range(max(0, shift-b), v+1):
                            p, q = v-b, v-s
                            counts['degree_rows'] += 1
                            left = [i for i in range(m+1) if (i <= s or i >= shift)
                                    and not v < i+b < shift]
                            right = [j for j in range(b+1) if not v < s+j < shift]
                            for i in left:
                                for j in right:
                                    e = i+j
                                    if v < e < shift:
                                        continue
                                    counts['candidate_index_pairs'] += 1
                                    if ((e <= low_end) != (i <= p and j <= q)
                                            or (e >= high_begin) != (i >= shift and j >= shift-s)
                                            or (e >= high_begin) != (i >= shift and j >= shift-v)):
                                        raise ValueError(('incorrect window', K, v, w, shift, s, b, i, j))
        rows.append({'K': K, **{key: counts[key] for key in ['crossing_possible_parameter_rows',
                                                            'degree_rows', 'candidate_index_pairs']}})
    return rows


def check_witness(scale):
    v, w, shift, K = 65*scale, 45*scale, 98*scale, 32*scale
    n = shift+w
    left, right = [0, 1, 2, v, shift, shift+1, shift+2], [0, 36*scale, 39*scale, w-2]
    support = spectra(left, right, v, w, shift)
    reverse = sorted(n-i for i in support)
    require(K < w and 2*K < v and max(2*v, v+w) <= shift+K, 'transfer hypotheses')
    require(not any(S == sorted(max(S)-i for i in S) for S in [left, right, support]), 'palindrome')
    require(min(len(left), len(right)) > 3, 'too few factor terms')
    V = [i for i in support if i <= v]
    W = [i-shift for i in support if i >= shift]
    degree_splits = [[i, v-i] for i in V if 0 < i <= v-i and v-i in V]
    require(not degree_splits, ('low block has possible nontrivial degree splits', degree_splits))
    b, s = max(right), max(i for i in left if i <= v)
    require(s+b > shift, 'fails strict crossing')
    p, q = v-b, v-s
    low_end, high_begin = 2*v-shift, 2*shift-v
    product_pairs = [(i, j) for i in left for j in right]
    low_pairs = [(i, j) for i, j in product_pairs if i+j <= low_end]
    high_pairs = [(i, j) for i, j in product_pairs if i+j >= high_begin]
    require(low_pairs == [(i, j) for i, j in product_pairs if i <= p and j <= q], 'low rectangle')
    require(high_pairs == [(i, j) for i, j in product_pairs if i >= shift and j >= shift-s], 'high rectangle')
    forward_cuts, backward_cuts = compare_cuts(support), compare_cuts(reverse)
    for c in [forward_cuts, backward_cuts]:
        require([1, 2] in c['positive_doublings'], 'no doubling witness at 1')
    require(forward_cuts['positive_doublings'] == [[1, 2]] and v+1 not in support and not degree_splits,
            ('older double-pair argument no longer applies', scale))
    prefix = [i for i in support if i <= low_end]
    suffix = [i-high_begin for i in support if i >= high_begin]
    reduced = sorted(i-3*scale for i in suffix)
    require(prefix == [0, 1, 2] and reduced == sorted(j+a for j in [0, 3*scale, 9*scale-2] for a in prefix),
            ('family window formula', scale))
    if scale == 1:
        require(max(reduced) == 9, 'initial finite case')
    else:
        require(3*scale >= 4 and 9*scale-2 >= 2*(3*scale+2), ('two separated inner sums', scale))
    for S, cut in [(support, (v, shift)), (reverse, (w, n-v))]:
        half = [(u, j) for u, j in zip(S, S[1:]) if 2*u < n < 2*j]
        require(half == [cut], ('different midpoint straddle', scale, half))
    return {'family_parameter': scale, 'v': v, 'w': w, 'L': shift, 'K': K, 'product_degree': n, 'A': left, 'B': right,
            'product_support': support, 'reversed_product_support': reverse, 'V': V, 'W': W,
            'V_positive_degree_splits': degree_splits, 's': s, 'b': b, 's_plus_b': s+b, 'p': p, 'q': q,
            'bottom_last_index': low_end, 'top_first_index': high_begin,
            'P': prefix, 'Q': suffix, 'Q_after_stripping_x_power': reduced,
            'earlier_double_pair_certificate': {'only_possible_first_fractional_index': 1,
                                                'occupied_without_positive_split': v,
                                                'missing_neighbor': v+1},
            'bottom_ordered_pairs': [list(pair) for pair in low_pairs],
            'top_ordered_pairs': [list(pair) for pair in high_pairs],
            'forward_cut_tests': forward_cuts, 'reverse_cut_tests': backward_cuts}


def weak_bound_failure():
    # Replacing 2K<v by 2K<=v in the unmodified extraction can create an extra pair.
    v, w, shift, K = 4, 3, 6, 2
    left, right = [0, 4, 7], [0, 2]
    support = spectra(left, right, v, w, shift)
    b, s = max(right), max(i for i in left if i <= v)
    p, q = v-b, v-s
    extra_low = [[i, j] for i in left for j in right if i+j <= 2*v-shift and (i > p or j > q)]
    require(2*K == v and K < w and max(2*v, v+w) <= shift+K and extra_low == [[0, 2]],
            ('weak-bound example', extra_low))
    return {'v': v, 'w': w, 'L': shift, 'K': K, 'A': left, 'B': right, 'F': support,
            'extra_bottom_pairs': extra_low}


def weak_top_failure():
    v, w, shift = 3, 4, 5
    left, right = [0, 3, 7], [0, 2]
    support = spectra(left, right, v, w, shift)
    s = max(i for i in left if i <= v)
    extra_top = [[i, j] for i in left for j in right
                 if i+j >= 2*shift-v and (i < shift or j < shift-s)]
    require(3*v < 2*shift == 2*v+w and extra_top == [[7, 0]], ('weak upper bound', extra_top))
    return {'v': v, 'w': w, 'L': shift, 'A': left, 'B': right, 'F': support,
            'high_threshold': 2*shift-v, 'extra_top_pairs': extra_top}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-degree', type=int, default=22)
    out = parser.add_mutually_exclusive_group()
    out.add_argument('--write', type=Path, metavar='FILE')
    out.add_argument('--check', type=Path, metavar='FILE')
    args = parser.parse_args()
    if args.max_degree < 3:
        parser.error('use maximum degree at least 3')
    rows = geometry(args.max_degree)
    family = [check_witness(r) for r in range(1, 33)]
    data = {'strict_geometry_up_to_block_degree': args.max_degree, 'geometric_rows': rows,
            'degree_143_example': family[0], 'failure_of_weak_raw_window': weak_bound_failure(),
            'failure_of_weak_raw_top_window': weak_top_failure(),
            'infinite_family_sample': {'parameters_checked': [1, 32], 'largest_degree_checked': family[-1]['product_degree'],
                                       'distinct_pair_sums_checked': sum(len(m['product_support']) for m in family),
                                       'adjacent_cuts_checked': sum(2*(len(m['product_support'])-1) for m in family)}}
    if args.check:
        require(json.loads(args.check.read_text(encoding='utf-8')) == data, 'recorded evidence differs')
    elif args.write:
        args.write.write_text(json.dumps(data, indent=2)+'\n', encoding='utf-8', newline='\n')
    else:
        print(json.dumps(data, indent=2))
        return
    print(f"{sum(v['candidate_index_pairs'] for v in rows):,} index pairs checked; "
          "all 54 adjacent cuts of the degree 143 witness and 32 family instances checked.")


if __name__ == '__main__':
    main()
