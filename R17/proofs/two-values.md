# Two distinct fractional values

Suppose \(A\) has the single fractional coefficient \(u\) and the set \(T\) of fractional values of \(B\) has exactly two elements. The locations and multiplicities of those values are unrestricted.

**Integral span.** The complete row equations in DistinctWeights give an integer matrix \(M\) with \(u x=\sum_y M_{xy}y\) for every \(x\in T\). By induction, every \(u^n x\) is an integer linear combination of \(T\). The induction uses distributivity of two finite sums. Since \(u\in T\), the positive decreasing sequence \(u^{n+1}\) belongs to that span. If every weight were an integer multiple of a common \(\delta>0\), these values divided by \(\delta\) would form a strictly decreasing sequence of positive integers. A least one leads to an immediate contradiction with its successor. This proves absence of any common step, for arbitrarily many distinct weights. In particular not all ratios between fractional values are rational: finitely many rational ratios would have a common denominator. The powers and common-step statements are checked in WeightSpan.

For two positive values \(x,y\), absence of a common step makes \(x,y\) linearly independent over the rationals. Indeed an integral relation \(i x+j y=0\) with \(j>0\) puts both in \((x/j)\mathbb Z\); a sign change deals with \(j<0\). If \(j=0\) then \(i=0\).

**The value of the coefficient.** We have \(u\in T\). If \(u=1/2\), write \(T=\{u,y\}\). An integral row for \(u^2=a u+b y\) gives \((2a-1)u+2b y=0\), contradicting rational independence. Thus \(u\ne1/2\), and the two known weights \(u,v=1-u\) exhaust \(T\).

Choose one actual column of each type. For the column of weight \(u\), let \((a,b)\) count partners of weights \((u,v)\) in its complete equation. Use \((c,d)\) for the column of weight \(v\). All four numbers are nonnegative integers and
\[
 u^2+a u+b v=1,\qquad uv+c u+d v=1.
\]
Adding and using \(u^2+uv=u\) gives \((a+c-1)u+(b+d-2)v=0\). Therefore \(a+c=1,\ b+d=2\). The residual \(1-uv\) is strictly greater than either \(u\) or \(v\) and strictly smaller than 1. Thus \(c=0,d=2\); the other row has \(a=1,b=0\). It follows that
\[
                         u^2+u=1,\qquad u=(\sqrt5-1)/2.
\]
Lean proves the quadratic equation directly from the original normalized factorization and the two-value hypothesis. The explicit positive root follows by the quadratic formula. Neither algebraic integrality from external literature nor the 17-term finite verification enters the proof.

**Geometry after this reduction.** Since the argument selected arbitrary columns, each \(u\)-column's \(t\)-row sum has exactly one other \(u\) partner. Each \(v\)-column needs exactly two other \(v\) partners. Applying this to the least and greatest fractional columns produces two unit rows below \(t\) and two above. The second part of the proof converts the golden weights to integer masks and excludes a common realization of all the rows. The ten-cycle in the first reduction tests the weaker matrix relaxation. [Complete double-contact obstruction](double-contacts.md)
