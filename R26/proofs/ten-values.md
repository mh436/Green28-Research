# Ten different fractional values in the other factor

Let \(A,B\in\mathbb R[X]\) be monic and coefficientwise nonnegative, with \(AB\) binary. Suppose exactly one coefficient position of \(A\) is strictly between zero and one. Write \(u\) for that coefficient, \(n=[\mathbb Q(u):\mathbb Q]\), and \(q\) for the number of **distinct real values** strictly between zero and one among the coefficients of \(B\). Then
\[
q\ \ge\ \max\{10,\,3n-5\}.
\]
Initial powers of \(X\), gaps in the supports, and arbitrary nonnegative real coefficients are allowed. The symmetric statement interchanges the factors. [Kernel interfaces](../lean/TenSpectrum26.lean)

## Reduction to an actual quartic

Normalize by removing the lowest powers of \(X\). The normalized factors have constant coefficient and leading coefficient one. This preserves \(u\) and the opposite set of values. Project results in R21 give integrality of \(u\), \(n\ge4\), and unequal distances from the fractional position to the ends. R25 gives \(3n-5\) for every \(n\). Only \(n=4\) needs an increase. Simultaneously reversing the normalized factors preserves their real coefficient values and binary product. Orient the fractional position at \(t<s=d-t\), with \(d=\deg A\). Then \(A=P+uX^t\), where \(P\in\mathbb Z[X]\) consists of the unit coefficients of \(A\), \(P=P^*\), and \(a>0\) is the least positive such position. [R25 global input](https://github.com/mh436/Green28-Research/blob/35d7fbce23c28cb15bcd6e0222672bee26c4a5ee/R25/lean/OriginalSpectrum25.lean)

A tag \((k,c)\), with \(0<k<4\) and nonzero integer \(c\), represents an actual coefficient of \(B\) written as an integer polynomial in \(u\) of degree \(k\) and leading coefficient \(c\). Distinct tags represent distinct values by the degree of the minimal polynomial. Each is strictly fractional because \(B\) has coefficients in \([0,1]\), and equality with either endpoint would give a nonzero polynomial of smaller degree vanishing at \(u\). The R24 catalogue supplies this injection. [Catalogue and counting](https://github.com/mh436/Green28-Research/blob/35d7fbce23c28cb15bcd6e0222672bee26c4a5ee/R24/lean/ValueCatalogue24.lean)

Assume \(q\le9\). The real-factor results proved in this round give \(P_{2a}=P_{3a}=1\), \(4a<t\), and
\[
P(1-X^a)\not\equiv1\pmod {X^{t+1}}.
\]
The separate condition \(P_{t-a}=0\) is from R25. The proof of the prefix obstruction uses the two actual binary norm words with their common integer quotient. [Quartic prefix proof](prefix-obstruction.md) · [Fourth norm read](../lean/NormSpectrum26.lean)

Write \(I=1/P\) as a truncated series to any needed degree and \(G=I(AB)\). For \(j<t\), \(G_j=b_j=B_j\in\{0,1\}\); at a positive unit of the mask \(b_j=0\). At \(0,a,2a,3a\), the R24 grid now realizes exactly the following eight tags:
\[
 (1,-1),(1,1),\quad(2,1),(2,-2),\quad(3,-1),(3,1),(3,-3),(3,3).
\]
Indeed the four grid parameters \(z,e,x,y\) are \(1,0,0,1\). The unit at \(2a\) excludes other units in \([2a,3a)\) by R23; at \(3a\) the ordinary positive-unit mass is exactly one. [Grid specialization](../lean/TenSpectrum26.lean)

## First discrepancy

Set \(\Delta=1-X^a\). Since \(P_t=P_{t-a}=0\), the discrepancy of \(P\Delta\) from 1 through degree \(t\) occurs strictly before \(t\). Let \(i<t\) be the first such index. The recurrence \(P_j=P_{j-a}\) on the preceding positive indices gives \(P_j=\mathbf1_{a\mid j}\) for \(0\le j<i\).

A first *added* unit, \(P_i=1,P_{i-a}=0\), is impossible. It would have \(i>a\). The real row at \(i\), using the different units \(0,a,i\) and \(b_0=1\), gives \(b_i=b_{i-a}=0\). At that index the first-discrepancy identity
\[
 [\Delta^kG]_i-[I^kG]_i=k\bigl([P\Delta]_i-[1]_i\bigr)
\]
gives \([IG]_i=-1\). The actual coefficient \(b_{t+i}\) therefore has nonzero linear tag, while reciprocal unit contact forces it to be zero. This is the R24 first-deviation argument applied up to the chosen cut. It has no value-count assumption. [Signed discrepancy and contact](../lean/FirstDeviation26.lean)

Thus \(i\) is a missing multiple, \(P_i=0,\ P_{i-a}=1\). The four occupied multiples \(0,a,2a,3a\) put \(i\ge4a\). As \(b_{i-a}=0\), the same identity at \(k=2\) gives
\[
 c_2=[I^2G]_i=b_i+b_{i-2a}+2\ \ge2.
\]
The true coefficient \(b_{2t+i}\) realizes \((2,c_2)\). This is a ninth tag. Write \(P\Delta=1+X^iL\). Then \(L_0=-1\) and \(L_z\ge0\) for \(0<z\le a\). In fact \(L_z=P_{i+z}-P_{i+z-a}\). For \(0<z<a\) the subtracted predecessor is an off-grid position before \(i\); for \(z=a\) it is the hole \(i\). [Earliest loss and sign](../lean/FirstLoss26.lean)

## The next cubic coefficient, including contact

Let \(D\) be the integer quotient from the true quartic norm factorization in this orientation, and set \(M=P^3D\). Its coefficients agree with \(b_j\) for \(j<t\). At \(j=i+a<t+a\), the actual quartic cofactor expansion gives
\[
 b_j=M_j+(1-u)[X^t P^2D]_j.
\]
If \(j<t\) the shifted term is zero. Otherwise \(0\le j-t<a\), where \(P^2D,P^3D\) agree and have coefficient \(b_{j-t}\ge0\). Hence \(M_j\le1\), also at \(j=t\) and \(j>t\). This is the only upper bound required at the new index. [Crossing bound](../lean/MissingCube26.lean)

Since \(j=i+a<2i\), expansion of \((1+X^i L)^{-3}\) through \(j\) gives the exact identity
\[
 D_j=[\Delta^3M]_j-3[\Delta^3(LM)]_a .
\]
One can check it without series division by multiplying by \((1+X^iL)^3\); the discarded terms are divisible by \(X^{2i}\). The first term satisfies
\[
 [\Delta^3M]_j=M_j-3M_i+3M_{i-a}-M_{i-2a}\le1
\]
since \(M_{i-a}=0\), \(M_i,M_{i-2a}\ge0\). For the second term, \((LM)_0=-1\), and \((LM)_a\ge0\): its only possible negative summand is \(L_0M_a=0\), while every positive-index coefficient of \(L\) up through \(a\) is nonnegative. Therefore \([\Delta^3(LM)]_a=(LM)_a+3\ge3\), giving
\[
 D_{i+a}\le -8.
\]
The exact R22 cofactor representation gives the tag \((3,-D_{i+a})\) of the true \(b_{3t+i+a}\). Its leading coefficient is at least 8, whereas all four previous cubic leads have absolute value at most 3. The new quadratic and cubic tags together with the eight grid tags give \(q\ge10\), a contradiction. The shifted cofactor representation remains valid when its actual index crosses \(4t\). [Cubic identity and sign](../lean/MissingCube26.lean) · [Real coefficient and count](../lean/TenSpectrum26.lean)

For \(n\ge5\), \(3n-5\ge10\) already. Combining the quartic argument with R25 gives the stated maximum for all rational algebraic degrees. The proof uses no finite certificate or external trinomial theorem. The exact controls include local words realizing the bound \(-8\), and cases before, at and after the crossing. [Control data](../evidence/controls.json)
