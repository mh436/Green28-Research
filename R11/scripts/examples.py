"""Exact support and low-diagonal controls. These finite checks illustrate the proof."""
from collections import Counter
from fractions import Fraction
import json


def support_case(g, a, b):
    d, shift = 2 * g + 5, 3 * g + 5
    p = max(a) - shift
    assert max(b) + p == d
    sums = Counter(i + j for i in a for j in b)
    assert all(v == 1 and (n <= d or shift <= n <= d + shift) for n, v in sums.items())
    assert d in sums and shift in sums
    def direction(indices):
        s = max(i for i in indices if i <= d)
        assert s + max(b) >= shift
        return d - s
    q = direction(a)
    qr = direction({max(a) - i for i in a})
    return dict(g=g, A=sorted(a), B=sorted(b), F=sorted(sums), p=p, q=q, q_reverse=qr,
                t=g + 5 - p - q, D0=int(shift in a), G0=int(g + q in b))


def family(g):
    a, b = {0, g + 5, 3 * g + 7}, {0, g, 2 * g, 2 * g + 3}
    forward = support_case(g, a, b)
    expected = [0, g, g + 5, 2*g, 2*g + 3, 2*g + 5, 3*g + 5, 3*g + 7,
                3*g + 8, 4*g + 7, 5*g + 7, 5*g + 10]
    assert forward["F"] == expected
    assert (forward["p"], forward["q"], forward["t"], forward["q_reverse"]) == (2, g, 3, 3)
    back = support_case(g, {max(a)-i for i in a}, {max(b)-j for j in b})
    assert (back["q"], back["q_reverse"]) == (3, g)
    return forward


def main():
    indices = [6, 7, 13, 37, 1000003]
    cases = [family(g) for g in indices]
    assert cases[0]["F"] == [0, 6, 11, 12, 15, 17, 23, 25, 26, 31, 37, 40]
    zeros = support_case(6, {0, 8, 11, 25}, {0, 6, 15})
    assert (zeros["p"], zeros["q"], zeros["t"], zeros["D0"], zeros["G0"]) == (2, 6, 3, 0, 0)
    assert zeros["F"] == [0, 6, 8, 11, 14, 15, 17, 23, 25, 26, 31, 40]
    widths = [(p, r, 5-p-r) for p in range(6) for r in range(6-p)]
    assert len(widths) == 21
    assert [(p, r, t) for p, r, t in widths if t > p >= 2] == [(2, 0, 3)]
    beta = Fraction(1, 2)
    a, b = [1, 1-beta, 1-(1-beta)*beta, 0], [1, beta, 0, 0]
    def diagonal(i):
        return sum(a[j] * b[i-j] for j in range(i+1))
    assert (diagonal(1), diagonal(2), diagonal(3)) == (1, 1, Fraction(3, 8))
    b[3] = 1
    assert diagonal(3) == Fraction(11, 8)
    a[2], b[2], b[3] = Fraction(1, 2), Fraction(1, 4), Fraction(5, 8)
    assert all(diagonal(i) == 1 for i in (1, 2, 3))
    print(json.dumps(dict(integer_family_parameters=indices, orientations_per_parameter=2,
                          supplied_boundary=cases[0], simultaneous_zero_suffixes=zeros,
                          width_budget_triples=len(widths), exceptional_p_r_t=[2,0,3],
                          fractional_third_outputs=["3/8","11/8"],
                          mixed_quadratic_prefix_through_degree_three=["1","1","1"]),
                     indent=2))


if __name__ == "__main__":
    main()
