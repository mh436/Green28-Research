# Adversarial controls and remaining questions

## Exact controls

The independent integer implementation forms the quartic norm directly from its elementary coefficients and divides the binary prefix by this unit-constant denominator. For the trace-zero, \(Q=1,C=1\) model use \(t=4\), \(P=1+X^{t+s}\), elementary coefficients \((1,0,1,1,1)\) in ascending shift order, and forward positions \(\{0,2,4,8,t+s,12\}\) truncated at 12.

| \(s\) | \(3t-2s\) | Reverse slot | \(F_{12}\) | \(G_{12}\) |
|---:|---:|---:|---:|---:|
| 5 | 2 | 1 | 1 | 0 |
| 6 | 0 | 1 | 1 | 0 |
| 7 | −2 | 0 | 1 | −1 |

The first two rows give binary prefixes on both sides and falsify an endpoint identity that drops the reflected second shift. The last row exposes a violation of the reflected binary constraint in the relaxation. None of the three rows provides a nonnegative real factorization. [Code](../scripts/controls.py) · [Output](../evidence/controls.json)

The supplied exact tower control replayed 4,992 pairs, including 3,648 with \(a\ge t\). In 2,520 pairs the raw formal value at \(a\) was a nonzero polynomial. These controls demonstrate why the actual saturation \(b_a(u)=0\) must be used in the second sequence. The supplied mask-prefix controls covered 1,024 cases with \(2a<t\), 218 with equality, and 432 with \(t<2a\). The doubled-index inverse coefficient took the values 3, 6 and 7 in the finite data. [Review input](../review/Green28-R22-spectrum-controls.json)

The separate trace-one checker processed 1,884 parameter configurations, including both choices of \(Q\), rational probes \(3/8,5/8\), and finite forward and reverse conditions. It retained six endpoint completions in each deep-\(a\) branch and 64 and 54 completions in the other two branches for \(Q=0,1\) respectively. Multiplicities come from the checker's prefixes and endpoint choices. The local \(Q=1,2a\le t\) relaxation admits \(C=3\). It supplies a control against bounding \(C\) by two from those truncated assumptions alone. [Review input](../review/Green28-R22-third-prefix-controls.json)

## Failed inferences

1. Replacing \(b_a\) by the zero polynomial in a formal parameter can corrupt the second sequence when \(a\ge t\). The proof constructs evaluational representatives and starts with the actual zero.
2. The reverse coefficient at \(3t-2s\) can be nonzero even at the exact boundary \(3t=2s\). Signed indices must be zero-padded before taking natural-number differences.
3. The long-side integer cofactor \(L\) in the \(Q=0\) comparison has only the upper bound \(L_i\le1\) in the indicated range. The proof tests whether a nonzero integer entry forces the actual real entry to be positive before applying saturation.
4. For \(Q=1\) and \(t<2a\), the early second cofactor can have value \(-1\). The forward sum of the first and second shifts is a bit. Bounding every summand by a nonnegative bit would remove a genuine signed case.
5. The reciprocal mask conclusion fixes the coefficient-one positions. The unique fractional position \(t\) has no partner at \(s=d-t\), by the R21 endpoint saturation. A support-symmetry theorem for an entire factor therefore needs an additional argument here.

## Open case and research boundary

A short-oriented quartic must have \(T=Q=1,\ 2a\le t<s<2t+a\) and reciprocal unit mask. When \(s\) enters this interval the comparison at \(3t+a\) can read \(b_{3t+a-s}\) beyond the initial binary range. Also \(2s\) can lie at or below the comparison endpoint. The proof that the shifted term is an early bit and the omission of the second reflected shift both need replacement. A next step is to analyze the forward and backward *complete* rows in this interval for a reciprocal unit mask, keeping these two signed terms. The example in the shape proof satisfies the arithmetic and mask conditions. Existence of any actual quartic remains open.

The separate review-side argument using relative norms through a totally real subfield is retained as a paper lead with its provenance. This candidate includes no Lean theorem about primitive quartic fields. No result here covers arbitrary products with 18 nonzero coefficients. [Subfield lead](../review/Green28-R22-subfields.txt)
