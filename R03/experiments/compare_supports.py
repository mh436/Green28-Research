"""Check the support arguments comparing the published gap and double-pair tests."""
import argparse
import json
from pathlib import Path


def insist(condition, reason):
    if not condition:
        raise ValueError(reason)


def data_in_one_orientation(support):
    points = sorted(support)
    n = points[-1]
    positive = points[1:]
    bits = sum(1 << i for i in positive)
    sums = 0
    for i in positive:
        sums |= bits << i
    indivisible = [i for i in positive if not (sums >> i) & 1]
    doubles = [t for t in positive if 2*t in support]
    surviving = [t for t in doubles if all(e+t in support for e in indivisible)]
    cuts = list(zip(points, points[1:]))
    return {"degree": n, "adjacent_cuts": len(cuts), "unsplit": indivisible, "doubles": doubles,
            "surviving": surviving,
            "hasan_gap_hits": [[u,j] for u,j in cuts if j >= max(2*u, n-j)],
            "c64_hits": [[u,j] for u,j in cuts if u == n-j and u >= 2 and j >= 2*u-1],
            "midpoint_cuts": [[u,j] for u,j in cuts if 2*u < n < 2*j]}


def checked_densities(v, w, start, weak_only):
    n = start+w
    support = set(range(v+1)) | (set(range(start,n+1)) - {start+1})
    orientations = [(v,w,start,support), (w,v,n-v,{n-i for i in support})]
    digest = []
    for low, high, shift, points in orientations:
        result = data_in_one_orientation(points)
        insist(result["unsplit"] == [1] and 1 in result["surviving"], "Unexpected double-pair obstruction")
        insist(not result["hasan_gap_hits"] and not result["c64_hits"], "Earlier gap bound applies")
        insist(result["midpoint_cuts"] == [[low,shift]], "Unexpected midpoint cut")
        if weak_only:
            insist(3*low == 2*shift or 2*low+high == 2*shift, "No boundary equality")
        digest.append({"adjacent_cuts": result["adjacent_cuts"], "unsplit": result["unsplit"],
                       "midpoint_cut": result["midpoint_cuts"][0],
                       "double_pair_candidate_one_survives": True})
    k = max(0, 2*v-start)
    top = 2*start-v
    insist(support.intersection(range(k+1)) == set(range(k+1)), "Low window has gaps")
    insist({i-top for i in support if i >= top} == set(range(n-top+1)), "High window has gaps")
    return {"parameters": [v,w,start], "window_degrees": [k,n-top], "orientations": digest}


def generate():
    left = [0,1,2,45,67,68,69,70,71,72]
    right = [0,28,34,40]
    support = {i+j for i in left for j in right}
    insist(len(support) == len(left)*len(right), "Repeated sparse sum")
    sparse = data_in_one_orientation(support)
    insist(sparse["doubles"] == [1,34,35,36] and not sparse["surviving"], "Sparse comparison failed")
    blockers = list(zip(sparse["doubles"], [45,28,28,1]))
    insist(all(e in sparse["unsplit"] and e+t not in support for t,e in blockers), "Missing obstruction")
    for points in (support, {112-i for i in support}):
        check = data_in_one_orientation(points)
        insist(not check["hasan_gap_hits"] and not check["c64_hits"], "Unexpected sparse admissible cut")
    weak = [checked_densities(64*r,45*r,96*r,True) for r in range(1,17)]
    return {"sparse112": sparse, "obstructing_pairs_t_e": blockers,
            "dense112": checked_densities(45,45,67,False),
            "dense143": checked_densities(65,45,98,False), "dense_weak_boundary_r1_through_16": weak}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--write", type=Path)
    group.add_argument("--check", type=Path)
    args = parser.parse_args()
    record = json.loads(json.dumps(generate()))
    if args.check:
        insist(record == json.loads(args.check.read_text(encoding="utf8")), "Recorded output differs")
    else:
        args.write.write_text(json.dumps(record, indent=2) + "\n", encoding="utf8", newline="\n")
    print("The sparse 112 example and 18 dense supports passed in both orientations.")
