# Counting distinct real values by their algebraic coordinates

Let \(F=AB,\ A=P+uX^\rho\) be the normalized factorization of [the nine-value theorem](nine-values.md). Write \(a\) for the first positive unit position of \(A\), \(n=[\mathbb Q(u):\mathbb Q]\), \(q=\#\{b_i:0<b_i<1\}\). Choose either orientation and its own \(a,\rho\). Two consequences from the original real factorization are
\[
 q\ge (m+1)(n-1)+6{\bf1}_{m\ge2}-\frac{m(m+1)(m+2)}3\quad(ma<\rho),
 \qquad q\ge\max(9,2n-1).
\]
For \(m=2\) the first bound is \(3n-5\). For example with \(m=3\), \(3a<\rho\) gives \(4n-18\). A negative right side can be replaced by zero. When using the statements one can take the largest applicable lower bound. The raw Lean interface returns both directions at once. [Directional theorem](../lean/OriginalColumns24.lean) · [Uniform theorem](../lean/StrongSpectrum24.lean)

## Coordinates of an actual coefficient

Since \(P_0=1\), there is an integral inverse \(I\) modulo \(X^N\) for any chosen cut \(N\). Choose \(N\) above all reads and put \(G=IF\). For \(i<\rho\) we have \(G_i=b_i\), an integer bit. With \(Y\) a separate variable, the integer polynomial
\[
 R_i(Y)=\sum_{\ell=0}^{\lfloor i/\rho\rfloor}(-1)^\ell
       [I^{\ell+1}F]_{i-\ell\rho}\,Y^\ell
\]
satisfies \(R_i(u)=b_i\) for \(0\le i<N\). To see this, start from \(B=IF-uX^\rho I B\bmod X^N\) and iterate until the remaining shifted monomial has index above \(i\). In Lean the inverse, zero extension, and each multiplication are ordinary finite polynomial operations. This identity is the bridge from integer words to actual nonnegative coefficients. [Actual reads](../lean/ActualSeries24.lean)

For \(0\le j\le m,\ 1\le k<n\) and \(ma<\rho\), the coefficient of \(Y^k\) at position \(k\rho+ja\) is \((-1)^k L_j(k)\), where
\[
 L_j(k)=[I^kG]_{ja}
       =\sum_{\ell=0}^j \binom{k}{\ell}[(I-1)^\ell G]_{ja}.
\]
Here \([G]_0=1\) and the first nonconstant term of \(I\) is \(-X^a\). Consequently the summand at \(\ell=j\) has multiplier \((-1)^j\), giving \(L_j\in\mathbb Q[k]\) of exact degree \(j\) and leading coefficient \((-1)^j/j!\). The integer values of \(L_j(k)\) come from the displayed coefficient formula. The equivalent expansion using \(Z=P-1\) has multipliers \((-1)^\ell\binom{k+\ell-1}{\ell}\) and reads \(Z^\ell B\) on these early indices.

For column \(j\), retain \(k=1,\ldots,n-1\) for which \(L_j(k)\ne0\) and \(L_j(k)\ne L_i(k)\) for every \(i<j\). Each of the \(j+1\) polynomial tests removes at most \(j\) values of \(k\) by the rational root count for a nonzero polynomial of degree \(j\). Different retained pairs produce distinct strict values by minimal-polynomial uniqueness. Thus at most \(\sum_{j=0}^m j(j+1)=m(m+1)(m+2)/3\) of the nominal \((m+1)(n-1)\) witnesses are lost.

The first two columns attain \(L_0(k)=1,\ L_1(k)=-k\). For \(2a<\rho\), expansion at \(2a\) gives
\[
 L_2(k)=G_{2a}+kH+\binom{k}{2},\qquad
 H=[(I-1)G]_{2a}=G_{2a}+1-f_{2a}\ge0.
\]
The identity for \(H\) follows by reading \(PI=1\) against \(G\), since the \(2a\) coefficient of \((P-1)(I-1)G\) is \(-1\). Also \(G_{2a}=b_{2a}\ge0\). For \(k\ge3\) this column is greater than one. At \(j=1\) we reclaim two losses, and at \(j=2\) at least four more. This proves the stated correction for \(m\ge2\). At \(ma=\rho\) the polynomial representing the last column can already have degree \(k+1\). The unrestricted-in-\(m\) assertion retains strict inequality. [Column construction](../lean/ColumnData24.lean) · [Root count](../lean/LayerCounting24.lean) · [Summation](../lean/ManyColumns24.lean)

## A top-degree witness across the boundary \(2a=\rho\)

Assume only \(a<\rho\) and put \(k=n-1\). Let \(e=G_{2a-\rho}\), with a negative subscript interpreted as zero. Since \(2a-\rho<a<\rho\), \(e=b_{2a-\rho}\) is a bit. The true factorization gives \(G_{2a}=b_{2a}+ue\). Thus \(G_{2a}\) is an integer at least \(e\). As before \(H=G_{2a}+1-f_{2a}\ge0\). Write \(M=[I^kG]_{2a}\). Then \(M=G_{2a}+kH+\binom{k}{2}\ge e+\binom{k}{2}\).

At \(i=k\rho+2a\) the actual representative has degree at most \(k+1\). Its top coefficients at \(k,k+1\) are \((-1)^k M,\ (-1)^{k+1}e\). This follows from the coefficient formula and \([I^{k+1}G]_{2a-\rho}=e\). Subtract its coefficient of degree \(k+1\) times the monic minimal polynomial of \(u\). The degree-\(k\) term now has normalized coefficient \(M-Te\), where \(T\in\{0,1\}\) is the trace. Consequently
\[
 (-1)^k[Y^k] R_i^{\rm reduced} \ \ge\ \binom{k}{2}.
\]
This bound is at least three because \(n\ge4\), and is at least six in degree five. It is proved for every actual coefficient satisfying the stated geometry. The degree-five boundary value at \(\rho=2a\) can also be read exactly on paper. Then \(e=1,\ f_{2a}=1,\ b_{2a}=1-u\), hence \(G_{2a}=1,\ H=1\), and \(k=4\) gives \(M-Te=11-T\). The exact equality is documented as a specialization of the formulas and in the independent review input. The audited universal Lean conclusion states the inequality. [Top-degree witness](../lean/TopDegree24.lean) · [Independent degree-five check](../review/r24_api_fifth_answer.txt)

At equality \(q=2(n-1)\), every degree-\(k\) normalized leading coefficient has to be \(1\) or \(-k\), by the two actual columns from R22. The witness excludes equality in any orientation with \(a<\rho\). If both orientations lack an earlier unit, an interior unit \(p\) would satisfy \(p\ge\rho\) and \(d-p\ge d-\rho\), hence \(p=\rho\). But the coefficient there is strictly fractional. Thus only the two endpoint units remain. For \(n\ge5\) the [trinomial recurrence](nine-values.md) excludes equality in this last case. Combining with the quartic parity proof yields the global bound.
