# One fractional coefficient opposite at least four distinct fractional values

Let \(A,B\) be monic real polynomials with nonnegative coefficients and \(AB\) binary. A unit position has coefficient 1. Write \(T_B\) for the set of **distinct** coefficients strictly between 0 and 1. With exactly one fractional coefficient in \(A\) and at most four units in \(A\), we prove \(|T_B|\ge4\).

## Normalization and residuals

Strip the lowest powers of \(X\) from both factors. This translates unit and fractional positions and preserves their weights. The positive constant terms of the stripped factors have product 1 and each is bounded by 1 by pairing with the leading term of the other. Thus both constants equal 1 and all coefficients lie in \([0,1]\). Write \(A=\sum_{i\in U} X^i+uX^t\) with \(0<u<1\), \(0<t<d=\deg A\). R17 gives \(|T_B|\ge3\). It identifies the first fractional column as \(t\), with value \(v=1-u\), and a column of weight \(u\). If \(a\) is the first positive unit row, \(b_{t+a}=u\).

For every fractional column \(n\), the coefficient of \(X^{t+n}\) is exactly 1. Erasing the contribution \(u b_n\) leaves the sum of fractional \(b_j\) for which \(i+j=t+n\) with \(i\in U\). Any unit/ unit pair would exceed the available mass. Each unit row contributes at most once. This gives a multiset of at most \(|U|\) actual weights. If \(u\) were rational, the triangular recurrence with \(A(0)=1\) would make all \(b_j\) rational. A common positive denominator for the finite value set would contradict R17's discrete-step obstruction. In particular \(u\ne v\).

Assume \(|T_B|=3\) and put \(H=1-uv\). If \(H\) occurs, the three weights are \(u,v,H\), since \(H-u=v^2\) and \(H-v=u^2\). The residuals at occurrences of \(u\) and \(H\) respectively are
\[
R_u=1-u^2=v(1+u),\qquad R_H=1-uH=v(1+u^2).
\]
Both are strictly between \(v\) and \(2v\), and are less than 1. A residual containing \(H\) would equal \(H\), as adding any permitted positive weight would exceed 1. But \(H-R_H=u^3>0\), and \(R_u=H\) would give \(u=v\). A residual cannot mix \(u\) and \(v\), or consist wholly of copies of \(v\). Consequently \(R_u=n u,\ R_H=m u\) for nonnegative integers \(n,m\). Subtracting gives \(n-m=v^2\in(0,1)\), a contradiction.

At exponent \(2t\) the fractional row contributes \(uv\). Only rows strictly left of \(t\) can supply positive residual weights because a unit row to its right reads a column before \(t\), whose possible positive value 1 would oversaturate the row. The residual \(H\) needs at least two distinct columns since \(H\notin T_B\). Thus \(U\) contains \(0\) and a positive \(a<t\). Reverse both factors at their own degrees and repeat. This puts two units strictly on each side of \(t\), with no bound on \(|U|\).

## Four unit rows

If \(|U|\le4\), its only possible layout is \(U=\{0,a,b,d\}\), \(0<a<t<b<d\). At \(2t\) the two possible contributing unit rows must both supply fractions. Writing \(w\) for the third value, their sum \(H\) must be \(2u,2v,2w,u+w,\) or \(v+w\). Every occupied weight \(s\in\{u,v,w\}\) gives some row
\[
 us+i u+jv+kw=1,\qquad i,j,k\ge0,\quad i+j+k\le4.
\]
The five endpoint choices and the 35 ordered triples supply 175 seeds. For \(H=2u,2v\) one obtains \(u^2-3u+1=0,\ u^2+u-1=0\), respectively, then solves the \(w\)-row. For the other three choices \(w\) is respectively \((1-u+u^2)/2,(1-u)^2,u^2\). The \(u\)-row fixes a quadratic with positive leading coefficient. The generated proofs use the actual residual at each of \(u,v,w\), irrationality, and sign restrictions. They leave the following nine triples, writing \(u^2=T u-N,\ w=x+y u\).

| \(T,N\) | \(x,y\) | Convolution equations | Lattice sites | Search nodes |
|---|---|---:|---:|---:|
| \(-3,-1\) | \(1,-3\) | 5 | 15 | 1 |
| \(-2,-1\) | \(1,-2\) | 2 | 9 | 1 |
| \(-1,-1\) | \(-3,5\) | 2 | 9 | 1 |
| \(-1,-1\) | \(-1,2\) | 13 | 33 | 5 |
| \(-1,-1\) | \(-1/5,3/5\) | 2 | 9 | 1 |
| \(-1,-1\) | \(3/11,-1/11\) | 2 | 9 | 1 |
| \(-1,-1\) | \(2/5,-1/5\) | 2 | 9 | 1 |
| \(-1,-1\) | \(3/5,-4/5\) | 2 | 9 | 1 |
| \(-1,-1\) | \(2,-3\) | 3 | 13 | 1 |

## Reading the finite certificates

Set \(\delta=(-t,a-t,b-t,d-t)\) and \(z(n)=t+n\cdot\delta\) for \(n\in\mathbb Z^4\). Extend the coefficient function of \(B\) by zero at negative integers. The product identity at the integer \(t+z(n)\) reads
\[
 u b_{z(n)}+\sum_{j=0}^3 b_{z(n-e_j)}\in\{0,1\}.
\]
It holds even when the center \(z(n)\) is negative and the product exponent is positive. Above its degree a polynomial coefficient is already zero. Different sites can refer to the same physical index. The actual coefficient function is evaluated at the signed index each time and so respects these coincidences.

Zero displacement gives \(b_t=v\). The other initial data are \(b_0=1\), \(b_a=b_b=b_d=0\) by unit saturation, and \(b_{a+t}=u\). Writing \(s=a,\ x=t-a,\ y=b-t,\ l=d-b\), the coefficient vector for \(z(n)-t\) is \((-n_0,-n_0-n_1,n_2+n_3,n_3)\). Adding \((1,1,0,0)\) gives the vector for \(z(n)\). A nonpositive vector with a negative component yields respectively a pre-\(t\) symbol in \(\{0,1\}\) or a zero symbol.

For each candidate, enumerate all \(5^5\) ordered rows over \(\{0,1,u,v,w\}\). Compute their sums in the basis \(1,u\) with cleared integer denominators. Linear independence makes comparison with 0 and 1 exact. Start every queried site with its allowed symbols. For a chosen equation discard rows incompatible with the current site sets, then intersect each site's set with its projection. An empty table gives a contradiction. When a set is split, cover it by the union of its children and reach an empty table in every child. All 33 centers, all nine exact tables and every split or projection appear in the generated Lean proofs. The nine finite contradictions use only equations supplied by the actual product. No degree, multiplicity or physical-index search cutoff enters this deduction.

Deleting each center in turn permits an assignment for the remaining local constraints. The 33 assignments are supplied with their site indices in evidence/deleted-rows.json. They certify local irredundancy of these nine relaxed systems. Realizing a complete polynomial would impose further equations.

[Actual product and index extension](../lean/ActualWord.lean) · [Local table soundness](../lean/LocalTable.lean) · [Formal theorem and swapped version](../lean/FourValues.lean)
