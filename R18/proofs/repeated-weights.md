# A third-weight occurrence needs a third-weight partner

Strip the initial powers and assume the same real monic binary product as in the main theorem. Let \(A\) have one fractional term \(uX^t\) and let \(B\) have exactly three fractional values \(u,v=1-u,w\). There is no upper bound on the number \(h\) of unit rows. We prove that for every \(n\) with \(b_n=w\) there is an \(m\ne n\) with \(b_m=w\) and \(t+n-m\) a unit row of \(A\).

## Integrality from three complete rows

For \(s=u,v,w\) the complete residual equation expresses \(us\) as an integer affine combination of \(1,u,w\), with a nonpositive coefficient of \(w\). Write the \(u\)- and \(w\)-equations as
\[
 u^2=A+B u+C w,\qquad uw=D+E u+F w.
\]
The letters \(A,\ldots,F\) in these two formulas are integers. Adding the \(u\)- and \(v\)-equations gives an expression for \(u\). If the combined coefficient of \(w\) vanishes, both nonpositive coefficients vanish and the first equation is already an integral monic quadratic. Otherwise the sum gives \(w=x+y u\) with rational \(x,y\). Substitution gives \(u^2=s u-n\) with rational \(s,n\). Independently, multiplying the first equation by \(u-F\) gives the monic cubic
\[
 U^3-(B+F)U^2+(BF-A-CE)U+AF-CD
\]
at \(U=u\). Divide this integral cubic by \(U^2-sU+n\) over the rationals. Its affine remainder vanishes at irrational \(u\), so the remainder is zero. The remaining linear factor has a rational root \(r\). Writing \(r\) in lowest terms shows that its denominator divides the cube of its numerator, hence equals 1. Coefficient comparison now puts \(s,n\) in \(\mathbb Z\). Write \(u^2=T u-N\). This gives an elementary kernel proof of the quadratic-integrality consequence already present on paper in R17.

The set of real numbers \(a+c u\) with \(a,c\in\mathbb Z\) is a subring by this equation. The triangular recurrence for \(B\) therefore puts \(w=a+c u\) in it. Here \(|c|\ge2\). For \(c=0\) a strict fraction would be an integer. For \(c=1\), \(w-u\) must be zero. For \(c=-1\), \(w-(1-u)\) must be zero.

## The missing-partner contradiction

Suppose at some occurrence of \(w\) its unit-row residual uses only \(u\) and \(v\). With the actual nonnegative integer multiplicities \(i,j\) this gives
\[
                   uw+i u+jv=1.
\]
Since \(uw=-cN+(a+cT)u\), the constant coordinate says \(j-1=cN\). The norm \(N\) is nonzero, since \(N=0\) would give \(u\in\{0,T\}\). As \(|c|\ge2\) and \(j\ge0\), we obtain \(j\ge1+2|N|\ge3\). Also \(jv<1\), so \(u>1/2\).

Put \(\lambda=T-u\). Then \(u\lambda=N\), hence \(|\lambda|<2|N|\le j-1\). It follows that
\[
                  |1-T+N|=v|1-\lambda|< jv<1.
\]
The expression inside the first absolute value is an integer, so it is zero. This forces \(\lambda=1\), whence \(u=T-1\), contradicting irrationality. Every \(w\)-row consequently uses another \(w\). The partner is different because the central row \(t\) is fractional.

The integer coefficient assumption in this local argument matters. The positive irrational \(u=2-\sqrt2\) satisfies \(u^2-4u+2=0\). Take \(w=u/2\). Its three values \(u,1-u,w\) are distinct, and \(uw+2(1-u)=1\) holds exactly. Here the affine slope of \(w\) is \(1/2\). This supplies a genuine example of the relaxed scalar equation. It makes no assertion of realizability by polynomials. As a separate regression test, signed radical arithmetic checks 798 candidate third weights across 57 roots in the indicated bounded box. The proof above has no such bound.

## End bands and extremal columns

Let \(d_A,d_B\) be the degrees after normalization. Let \(a,b\) be the first positive unit positions of \(A,A^\mathrm{rev}\) respectively. The endpoint theorem puts \(a<t\) and \(b<d_A-t\). For \(0\le s<a,\ s<t\), a fractional coefficient at \(t+s\) occurs precisely when \(b_s=1\), and then \(b_{t+s}=v\). Indeed a nonzero unit row other than 0 at the coefficient \(t+s\) must have its other index below \(t\). A unit contribution there would saturate the coefficient in the presence of a fractional partner. Conversely at a unit column \(s<a\) only row 0 can supply the positive residual \(1-u\). Reversal supplies the bound at the high end. Every fractional value different from \(v\) lies in \([L,R]\), where
\[
 L=t+a,\qquad R=d_B-(d_A-t)-b .
\]
Both endpoints have value \(u\) by the two least-positive-unit contacts. Each further distinct value needs an interior site. More generally, if \(q=|T_B|\) and \(a\le t,\ b\le d_A-t\), this gives \(d_A+a+b+q\le d_B+1\). The assumptions on \(a,b\) are automatic for \(q=3\).

At the minimum third-value column \(l\) a partner must lie strictly higher, yielding \(i<t\) in the unit rows and a jump \(t-i\). At the maximum third-value column \(h'\) a partner must lie strictly lower, yielding \(j>t\) and a jump \(j-t\). Both jumps are bounded by \(h'-l\). Because \(L<l<h'<R\),
\[
 d_B\ \ge\ d_A+a+b+2+\max(t-i,j-t)\ \ge\ d_A+a+b+3 .
\]
Thus \(u\) occurs at the two endpoints, all \(w\)-sites have other partners, and \(v\) occurs at the first fractional column from either end. These two \(v\)-sites differ since \(d_B>d_A\). All three weights therefore repeat in the original factors even after arbitrary initial shifts.

If \(w\) occurs precisely at \(l<h'\), their partner rows lie exactly at \(t\pm(h'-l)\). For more sites, choosing a partner at each vertex gives a finite directed graph without loops. Following arrows eventually gives a cycle and summing its steps shows that the unit exponents along that cycle have average \(t\). This last general cycle interpretation is a paper corollary. The one-step property, both extremal steps, the two-site midpoint and the degree bound are kernel theorems.

[Integral quadratic proof](../lean/IntegralQuadratic.lean) · [Missing-partner theorem](../lean/ThirdPartner.lean) · [Extremal bounds](../lean/ExtremePartners.lean) · [Original coefficients and midpoint](../lean/Occurrences.lean)
