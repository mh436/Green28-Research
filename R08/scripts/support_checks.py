"""Exact tests of the support hypotheses, reflected covers and cutoff identities."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[1]

def conv(A, B):
    return Counter(a+b for a in A for b in B)

def cut(F, keep):
    return Counter({n: v for n, v in F.items() if keep(n)})

def reflect(A):
    return {max(A)-a for a in A}

def cover(B, g, q):
    return all(j <= q or g+q <= j for j in B)

def geom(A, B, g, p):
    d, L = 2*g+4, 3*g+4
    assert 0 in A and 0 in B and max(A) == L+p and max(B)+p == d
    F = conv(A, B)
    assert set(F.values()) == {1}
    assert all(n <= d or L <= n for n in F)
    cross = any(a <= d and L <= a+max(B) for a in A)
    q = d-max(a for a in A if a <= d)
    if cross:
        assert p+q <= g+4 and cover(B, g, q)
    return F, cross, q

def check_identities(A, B, g, p, q, stats):
    b = max(B)
    assert cover(B, g, q)
    F = conv(A, B)
    P = conv({i for i in A if i <= p}, {j for j in B if j <= q})
    if p == g:
        edge = g+q
        assert P == cut(F, lambda n: n < edge if edge in B else n <= edge)
        stats["equal_prefix"] += 1
    if p == g+1:
        t = g+q
        # q=0 has no coefficient of index -1. Membership gives it weight zero.
        assert F[t] == (p-1 in A)*(q in B) + (p in A)*(q-1 in B) + (t in B)
        assert F[t+1] == (p in A)*(q in B) + (t+1 in B) + (1 in A)*(t in B)
        stats["adjacent_diagonal_pairs"] += 1
        if q == 2:
            assert P == cut(F, lambda n: n < t if t in B else n <= t)
            stats["quadratic_prefix"] += 1
        if q == 3:
            assert F[b+2] == (2 in A)
            assert P == cut(F, lambda n: n < b or (n == b+1 and 1 not in A))
            stats["cubic_mask"] += 1

def witness(A, B, g, p):
    F, cross, q = geom(A, B, g, p)
    _, rcross, qr = geom(reflect(A), reflect(B), g, p)
    assert cross == rcross
    return {"g":g, "p":p, "A":sorted(A), "B":sorted(B), "F":sorted(F),
            "actual_crossing":cross, "q_actual":q if cross else None,
            "opposite_cover":max(B)-g-q if cross else None,
            "q_actual_reverse":qr if cross else None}

def main():
    gaps = [5,6,7,8,9,12,25,64,257]
    stats = Counter()
    rows = Counter()
    for g in gaps:
        d, L = 2*g+4, 3*g+4
        for r in range(5):
            p = g+r
            b = d-p
            for q in range(5-r):
                z = b-g-q
                s, a = d-q, L+p
                A = {0,s,a}
                fixed = {0,q,g+q,b}
                ff, actual, aq = geom(A, fixed, g, p)
                assert actual and aq == q and ff[d] == ff[L] == 1
                stats["specified_endpoints"] += 1
                # All choices of intermediate B entries within this cover.
                interior = sorted((set(range(q+1)) | set(range(g+q,b+1))) - {0,b})
                for length in range(len(interior)+1):
                    for subset in combinations(interior,length):
                        B = {0,b,*subset}
                        for extras in (set(), {1}, {p}, {a-1}, {p,a-1}):
                            AA = A | extras
                            if max(conv(AA,B).values()) != 1:
                                stats["discarded_nonsimple_sums"] += 1
                                continue
                            F, cr, aq = geom(AA,B,g,p)
                            assert cr and aq == q
                            ra, rb = reflect(AA), reflect(B)
                            _, rcr, qr = geom(ra,rb,g,p)
                            assert rcr and cover(rb,g,z)
                            check_identities(AA,B,g,p,q,stats)
                            check_identities(ra,rb,g,p,z,stats)
                            rows[r] += 1
                            if F[d] == F[L] == 1:
                                stats["actual_two_blocks"] += 1
    # Multiple occupied middle A positions: reflected actual width is smaller
    # than the reflected cover. Both inner product endpoints are occupied.
    g = 5
    unequal = witness({0,2*g,2*g+4,4*g+4}, {0,g+4}, g, g)
    assert unequal["q_actual_reverse"] == 0 and unequal["opposite_cover"] == 4
    # This frame does not cross. Its cubic prefix needs an actual hole in F
    # when represented by a cut: f_b=f_(b+1)=1, P_b=0 and P_(b+1)=1.
    p,b,L = g+1,g+3,3*g+4
    A,B = {0,p,L,L+p},{0,3,b}
    punched = witness(A,B,g,p)
    P = conv({0,p}, {0,3})
    F = conv(A,B)
    assert not punched["actual_crossing"] and F[b]==F[b+1]==P[b+1]==1 and P[b]==0
    check_identities(A,B,g,p,3,stats)
    # At g=4 the first middle A row can already contribute at b+2.
    g,p,b = 4,5,7
    A,B = {0,9,21},{0,3,7}
    boundary = witness(A,B,g,p)
    assert boundary["actual_crossing"] and conv(A,B)[b+2] == 1 and 2 not in A
    # A genuine crossing outside the deficit hypothesis. All weights are one.
    remaining = witness({0,14,27}, {0,2,8,11}, 6, 5)
    assert remaining["actual_crossing"] and {16,22} <= set(remaining["F"])
    # A realizable wide end in the smaller-deficit region. At L+2 two
    # retained terms can mix with two middle-row terms.
    g,p = 5,1
    L,b = 3*g+4,2*g+3
    A,B = {0,g+4,L+1},{0,g,2*g,b}
    wide = witness(A,B,g,p)
    assert wide["actual_crossing"] and wide["q_actual"] == g
    assert conv(A,B)[L+2] == (L in A)*(2 in B)+(1 in B)+(g+3 in A)+(g+4 in A)*(2*g+2 in B)
    result = {"arithmetic":"exact integer support convolution", "sampled_g":gaps,
              "actual_crossing_examples_by_p_minus_g":dict(sorted(rows.items())),
              "actual_crossing_examples":sum(rows.values()), "checks":dict(sorted(stats.items())),
              "reflected_width_example":unequal, "noninterval_mask_example":punched,
              "g4_local_identity_counterexample":boundary, "smaller_deficit_example":remaining,
              "smaller_deficit_wide_end_example":wide}
    out = json.dumps(result,indent=2,sort_keys=True) + "\n"
    (ROOT / "logs/support-checks.json").write_bytes(out.encode())
    print(sum(rows.values()), "actual crossing examples;", stats["actual_two_blocks"], "with both inner endpoints")

if __name__ == "__main__":
    main()
