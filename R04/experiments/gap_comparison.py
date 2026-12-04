"""Exact gap comparisons across both orientations and all consecutive occupied cuts."""
import argparse
import json
from pathlib import Path


def cuts(support):
    n = max(support)
    results = []
    for name, points in (("forward", support), ("reverse", {n-i for i in support})):
        points = sorted(points)
        for u, j in zip(points, points[1:]):
            w, g = n-j, j-u
            results.append({
                "direction": name, "v": u, "L": j, "w": w,
                "Hasan_4": j >= max(2*u, w),
                "R03_unequal_closed": abs(u-w) <= g and max(u, w) <= 2*g,
                "R04_end_width_one": abs(u-w) <= g and min(u, w) <= g+1,
                "R04_end_width_two": abs(u-w) <= g and min(u, w) <= g+2,
            })
    return results


def equal_padded(n, support, layer):
    # Padded blocks of the same width D need not occupy their inner boundaries.
    for d in range((n-1)//2+1):
        j = n-d
        if 3*d <= 2*j+layer and all(i <= d or i >= j for i in support):
            return True
    return False


def check_examples():
    data = []
    for m in range(6, 27):
        for e in (1, 2):
            w, g = m, m-e
            v = w+g
            shift = v+g
            n = shift+w
            # A fair binomial is the upper block. The lower block is fully occupied.
            support = set(range(v+1)) | {shift, n}
            evidence = cuts(support)
            assert n == 2*v and v in support
            assert not any(r["Hasan_4"] or r["R03_unequal_closed"] for r in evidence)
            assert not equal_padded(n, support, 2)
            # Only the result using width two is required for the e=2 family.
            assert any(r["R04_end_width_two"] for r in evidence)
            assert any(r["R04_end_width_one"] for r in evidence) == (e == 1)
            if e == 2:
                # This sparse family has an independent older coefficient proof.
                reverse = {n-i for i in support}
                positive = reverse-{0}
                candidates = {t for t in positive if 2*t in reverse}
                u = v+m-1
                assert candidates == {m, v} and u in positive
                assert all(u-i not in positive for i in positive)
                assert all(u+t not in reverse for t in candidates)
            data.append({"m": m, "end_width": e, "v": v, "w": w, "gap": g,
                         "n": n, "oriented_cuts": len(evidence)})
    return data


def compare_transfers():
    rows = []
    for K in (10, 26, 32, 66):
        d, L = 2*K-2, 3*K-4
        gained = []
        for degree in range(1, 2*K+5):
            # L>=2d is common to all rounds. Check separated L below this threshold.
            for shift in range(degree+1, 2*degree):
                def covered(layer):
                    return any(2*t <= degree+layer and 2*degree <= shift+t
                               for t in range(K+1))
                if covered(2) and not covered(1):
                    gained.append([degree, shift])
        assert gained == [[2*t-2, 3*t-4] for t in range(3, K+1)]
        assert [point for point in gained if point[0] >= d] == [[d, L]]
        rows.append({"K": K, "new_d": d, "new_L": L, "product_degree": d+L,
                     "corners_if_both_criteria_optimize_all_t": len(gained),
                     "outside_direct_degree_K": sum(u+j > K for u, j in gained),
                     "outside_direct_degree_32": sum(u+j > 32 for u, j in gained),
                     "outside_reported_degree_66": sum(u+j > 66 for u, j in gained)})
    return rows


def main():
    p = argparse.ArgumentParser(description=__doc__)
    action = p.add_mutually_exclusive_group(required=True)
    action.add_argument("--write", type=Path)
    action.add_argument("--check", type=Path)
    args = p.parse_args()
    data = {"unequal_examples": check_examples(), "equal_optimized_delta": compare_transfers()}
    if args.write:
        args.write.write_text(json.dumps(data, indent=2)+"\n", encoding="utf8", newline="\n")
    elif data != json.loads(args.check.read_text(encoding="utf8")):
        raise ValueError("The recorded gap comparison differs")
    print(f"Checked {len(data['unequal_examples'])} unequal examples and four optimized transfers.")


if __name__ == "__main__":
    main()
