"""Exhaust boundary geometries, degree orientations and finite-input inequalities using integers."""

import argparse
import json
from collections import Counter
from pathlib import Path


def require(ok, context):
    if not ok:
        raise ValueError(context)


def assumptions(v, w, shift):
    return (0 <= v < shift and w <= shift and 2*v <= shift+w
            and 3*v <= 2*shift and 2*v+w <= 2*shift)


def orientation(v, w, shift, counts):
    n = shift+w
    for b in range(n//2+1):
        m = n-b
        if v < b < shift or v < m < shift:
            continue
        counts['degree_orientations'] += 1
        if b <= v and m >= shift:
            continue
        # Equal positive degrees give distinct unit pairs on their common degree.
        require(b == m and b > 0, ('two degrees on one side', v, w, shift, b, m))
        if m <= v:
            require(b == v and 2*v == n, ('two small endpoints', v, w, shift, b))
            counts['orientation_excluded_at_low_unit_collision'] += 1
        else:
            require(b == shift and w == shift, ('two high endpoints', v, w, shift, b))
            counts['orientation_excluded_at_high_unit_collision'] += 1


def crossing_geometry(v, w, shift, counts):
    n, h, k = shift+w, shift-v, 2*v-shift
    for b in range(min(v, w)+1):
        m = n-b
        for s in range(max(0, shift-b), v+1):
            p, q = v-b, v-s
            r = p+q
            counts['crossing_degree_rows'] += 1
            require(r <= k <= h, ('budget', v, w, shift, s, b))
            if r == 0:
                require(b == s == v and b > 0, ('coincident unit and positive endpoint', v, w, shift))
                counts['degree_rows_excluded_by_r_zero'] += 1
                continue
            left = [i for i in range(m+1) if (i <= s or i >= shift) and not v < i+b < shift]
            right = [j for j in range(b+1) if not v < s+j < shift]
            if r == k:
                require([j for j in right if j >= shift-s] == [b], ('nonmonomial last band', v, w, shift, s, b))
                counts['terminal_rows_with_monomial_high_band'] += 1
            for i in left:
                for j in right:
                    e = i+j
                    if v < e < shift:
                        continue
                    counts['candidate_index_pairs'] += 1
                    target_low = i <= p and j <= q
                    target_high = i >= shift and j >= shift-s
                    require(not target_low or e <= k, ('missing bottom', v, w, shift, b, s, i, j))
                    require(not target_high or e >= shift+h, ('missing top', v, w, shift, b, s, i, j))
                    if e <= k and not target_low:
                        require(3*v == 2*shift and e == k == h, ('bottom away from equality', v, w, shift, b, s, i, j))
                        if q == 0:
                            require(i == 0 and j == h, ('bottom constant band', v, w, shift, b, s, i, j))
                            counts['extra_bottom_positions_with_constant_B0'] += 1
                        else:
                            require(p == 0 and i == h and j == 0 and b == v == w and i+b == m == shift,
                                    ('bottom unit collision', v, w, shift, b, s, i, j))
                            counts['extra_bottom_positions_killed_by_unit'] += 1
                    if e >= shift+h and not target_high:
                        require(2*v+w == 2*shift and r == k and i == m and j == q and e == shift+h,
                                ('top extra away from monomial row', v, w, shift, b, s, i, j))
                        counts['extra_top_positions_with_monomial_B1'] += 1
                    if r < k:
                        require((e >= shift+h) == (i >= shift and j >= h),
                                ('wrong shifted upper product', v, w, shift, b, s, i, j))


def check(max_degree):
    rows = []
    finite = Counter()
    for v in range(max_degree+1):
        counts = Counter()
        for w in range(max_degree+1):
            # All shifts admitting crossing occur before v+min(v,w)+1. The scan
            # also covers larger closed shifts and both endpoints of orientation.
            for shift in range(v+1, 2*max_degree+2):
                for K in range(v//2+1):
                    if v > 0 and K <= w and max(2*v, v+w) <= shift+K:
                        require(assumptions(v, w, shift), ('finite assumptions', v, w, shift, K))
                        require(2*v-shift <= K and v+w-shift <= K, ('finite widths', v, w, shift, K))
                        finite['finite_parameter_rows'] += 1
                        finite['rows_with_v_equal_2K'] += v == 2*K
                        finite['rows_with_w_equal_K'] += w == K
                        finite['rows_with_K_zero'] += K == 0
                if not assumptions(v, w, shift):
                    continue
                counts['parameter_rows'] += 1
                counts['low_geometric_equality_rows'] += 3*v == 2*shift
                counts['high_geometric_equality_rows'] += 2*v+w == 2*shift
                counts['rows_with_unequal_degrees'] += w != v
                orientation(v, w, shift, counts)
                if shift <= v+min(v, w):
                    crossing_geometry(v, w, shift, counts)
        rows.append({'v': v, **dict(sorted(counts.items()))})
    total = Counter()
    for row in rows:
        total.update({name: count for name, count in row.items() if name != 'v'})
    require(all(total[name] for name in ['orientation_excluded_at_low_unit_collision',
                                         'orientation_excluded_at_high_unit_collision',
                                         'extra_bottom_positions_with_constant_B0',
                                         'extra_bottom_positions_killed_by_unit',
                                         'extra_top_positions_with_monomial_B1']), 'boundary coverage')
    return {'maximum_block_degree': max_degree, 'last_shift_checked': 2*max_degree+1,
            'finite_input_counts': dict(sorted(finite.items())), 'geometric_totals': dict(sorted(total.items())),
            'geometric_counts_by_lower_degree': rows}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-degree', type=int, default=24)
    out = parser.add_mutually_exclusive_group()
    out.add_argument('--write', type=Path, metavar='FILE')
    out.add_argument('--check', type=Path, metavar='FILE')
    args = parser.parse_args()
    if args.max_degree < 4:
        parser.error('use maximum block degree at least 4 to exercise the boundaries')
    data = check(args.max_degree)
    if args.check:
        require(json.loads(args.check.read_text(encoding='utf-8')) == data, 'recorded evidence differs')
    elif args.write:
        args.write.write_text(json.dumps(data, indent=2)+'\n', encoding='utf-8', newline='\n')
    else:
        print(json.dumps(data, indent=2))
        return
    print(f"{data['geometric_totals']['candidate_index_pairs']:,} candidate index pairs; "
          f"{data['finite_input_counts']['finite_parameter_rows']:,} finite-input parameter rows.")


if __name__ == '__main__':
    main()
