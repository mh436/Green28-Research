# A quadratic trace test for a finite coefficient sequence

Let \(u\) be real irrational with \(u^2=Tu-N\), \(T,N\in\mathbb Z\), and let the quadratic discriminant \(\Delta=T^2-4N\) exceed one. Let \(g_i\) range over any finite collection in \(\mathbb Z+\mathbb Z u\). If \(\sum_i g_i(g_i-1)=0\), each \(g_i\) is 0 or 1. No sign assumption on the \(g_i\) is needed.

For \(g=a+bu\), the defect \(g(g-1)=p+du\) has coordinates
\[
 p=a(a-1)-Nb^2,\qquad d=(2a-1)b+Tb^2.
\]
Its field trace is the integer \(\tau=2p+Td\). Direct expansion gives
\[
  2\tau=(2a+Tb-1)^2+b^2\Delta-1.
\]
If \(b\ne0\), then \(b^2\ge1,\ \Delta\ge2\) and \(\tau>0\). If \(b=0\), then \(\tau=2a(a-1)\ge0\), with equality precisely for \(a=0,1\). Independence of \(1,u\) gives \(\sum_i p_i=\sum_i d_i=0\). Thus the sum of the nonnegative traces is zero. Each trace vanishes individually, giving the conclusion. This derivation in integer coordinates is the one used by TraceRigidity20.lean.

In the polynomial application, the finite sequence is furnished by the coefficients of the product obtained by reversing only one factor. The quadratic-input theorem also applies directly with the integral trace and norm of any irrational real quadratic integer. Indeed \(\Delta=(T-2u)^2>0\), and \(\Delta=1\) would make \(u\) rational. The explicit hypothesis \(\Delta>1\) in quadratic_trace_rigid makes this last check transparent.

The reviewing model's alternative inequality replaces the completed square by the norm of \(2g-1\). For a totally real number field and integral \(g\), the positive squares of all its conjugates \(2\sigma(g)-1\) have product a positive integer, since \(1/2\) is not an algebraic integer. Their arithmetic mean is at least 1. Equality forces all squares equal to 1, so \(g\in\{0,1\}\). Summing over sites proves the analogous paper lemma for any totally real field. The quadratic source described above checks only its stated quadratic interface.

### Finite embedding certificate in any degree

Write \(\phi_j:K\to\mathbb R\) for an explicitly indexed nonempty finite family of field embeddings. For an element \(g\in K\), suppose its reciprocal orbit polynomial \(\prod_j(1-\phi_j(g)X)\) has integer coefficients. Each index contributes one factor, so repeated images are counted with multiplicity. Its constant is \(1\). Its value at \(2\) is thus an odd integer, which yields
\[
 1\le\left|\prod_j(1-2\phi_j(g))\right|^2
 =\prod_j(2\phi_j(g)-1)^2 .
\]
For a finite list \(g_i\), the zero defect sum over \(K\) gives zero after application of every \(\phi_j\). Summing the real inequalities from the preceding paragraph over \(i\) now forces \(g_i\in\{0,1\}\). RealNormTest20.lean uses induction for the arithmetic-mean step. If a list of positive numbers of product at least \(1\) contains \(a<1\), it also contains \(b>1\); replacing \(a,b\) by \(ab\) preserves the product and strictly decreases \(\sum(y-1)\) by \((1-a)(b-1)\). This proves the equality condition simultaneously. IntegralOrbit20.lean derives the product bound from the indicated integral polynomial.

In field-theoretic terminology, if \(K\) is a number field, every embedding is real, and \(g\) belongs to its ring of integers, the orbit polynomial is the reciprocal of the characteristic polynomial of multiplication by \(g\). Its integrality follows by choosing an integral basis and taking a determinant. This identifies the input required by the portable Lean statement. The abstract-number-field implication from membership in the ring of integers to the integral orbit polynomial is a separate textbook step.

Dropping the integral-coordinate hypothesis admits a nonnegative rational example. At \(3/5,6/5\) the defects are \(-6/25,+6/25\), with sum zero.
