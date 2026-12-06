# Two inverse reads for the next quartic band

**Status.** The following calculation is a paper result with an independent exact prefix check. The kernel theorems in this round include the exclusion \(2a\le t<3a\). Excluding \(3a\le t<4a\) remains open in this candidate.

Use the short normalized actual quartic factor \(A=P+uX^t\), assume \(3a\le t<4a\), and put \(Z=P-1\). R23 gives no units in \((a,2a)\) and at most one unit \(p\) in \([2a,3a)\). If \(p\) exists then \(b_{p-2a}=1\). Write \(b_i=0\) for \(i<0\). All terms below involving \(p\) are omitted in its absence. Define integers
\[
 E=b_{t-2a}+2b_{t-a-p}-b_{t-3a},\qquad
 \delta=b_{t+a-2p}-b_{t-a-p}.
\]
The two exact reads are
\[
 [B/P]_t=1-u+E,\qquad [B/P]_{t+a}=2u-1-E+\delta .
\]

Here \(Y=Z-X^a\) starts at degree \(2a\). Before degree \(3a\) its only possible term is \(X^p\). The actual contact values and rows give \(b_t=1-u,\ b_{t+a}=u,\ (ZB)_t=0,\ b_{t-a}=0,\ (ZB)_{t+a}=1-u\). At \(t\) the square and cube reads of \(Z\) against \(B\) are \(b_{t-2a}+2b_{t-a-p}\) and \(b_{t-3a}\). Higher powers vanish. At \(t+a\), use \(Z^2=2X^a Z-X^{2a}+Y^2\). The first two terms contribute zero. In \(Y^2B\) only the pair \(p,p\) can fit, yielding \(b_{t+a-2p}\). The cube contributes \(b_{t-2a}+3b_{t-a-p}\) and the fourth power gives \(b_{t-3a}\). The inverse expansion alternates signs and gives both formulas. Units in \([3a,4a)\) can enter the single \(ZB\) term. Its complete contribution comes from the actual row, so no uniqueness assumption is needed in that interval.

The actual row \(t-a\) contains the two distinct nonnegative contributions \(b_{t-2a}\) and \(b_{t-a-p}\) when \(p\) exists. Their sum is at most one. All three inputs in \(E\) are early bits, giving \(E\in\{-1,0,1,2\}\).

## Exact limits of a local argument

The prefix check forms binary product rows through \(t+a\), storing an affine polynomial in \(u\) for each \(b_i\) by its values at 0 and 1. No quadratic dependence occurs in this cut since \(t+a<2t\). The construction requires the two actual contact values. It permits zero, one or two units in \([3a,4a)\), for \(a=2,3\), and enforces the R23 early coefficient condition whenever \(p\) is present. Direct integer division of both evaluations checks both identities.

| \(E\) | \(-1\) | 0 | 1 | 2 |
|---|---:|---:|---:|---:|
| Accepted prefixes | 106 | 217 | 170 | 6 |

For \(a=2,t=6\), the displayed unit portion \(\{0,2\}\) and early cofactor support \(\{0\}\) give \(E=-1\). At \(a=3,t=11\), the unit portion \(\{0,3,7\}\) and early cofactor support \(\{0,1\}\) give \(E=2\). The prefix with \(a=3,t=9\) and units \(\{0,3,10,11\}\) admits two units in the later interval. Each example satisfies the finite list of tested rows. Extending it to a nonnegative factorization, imposing reciprocal constraints in the missing positions, and imposing the quartic norm equations are additional requirements. No such extension was constructed. These examples identify the obstruction to reusing the preceding band's restriction on the two inverse reads. [Independent controls](../evidence/controls.json) · [Exact recurrence](../scripts/controls.py)
