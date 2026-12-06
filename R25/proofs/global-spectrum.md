# Three columns in an actual real factorization

Let \(A,B\in\mathbb R[X]\) be monic and coefficientwise nonnegative, with \(F=AB\) binary. Suppose that exactly one coefficient of \(A\), denoted by \(u\), is strictly between zero and one. Put \(n=\deg\min_{\mathbb Q}(u)\). The set of distinct strictly fractional values attained by \(B\) has size
\[
q\ \ge\ \max\{9,3n-5\}.
\]
The same statement holds after exchanging the factors. R24 supplies the constant nine. The growth bound from R25 applies without assumptions on the distance to a unit position, the degree of \(F\), or its support. The original Lean interfaces are in [OriginalSpectrum25.lean](../lean/OriginalSpectrum25.lean).

## Coordinates and distinct values

Pairing with the leading coefficient of the other factor bounds every coefficient by one. Strip the least powers of \(X\) from both factors. Their constant coefficients multiply to one, so both are one. The values in question survive these shifts. In the normalized orientation write \(A=P+uX^r\), where \(P\) is its integer unit mask, and \(d=\deg A\). Both endpoints of \(P\) are occupied. Denote the least positive unit position by \(a\). In the reversed orientation the fractional position is \(s=d-r\) and the least positive unit is recomputed, say \(c\). Reversal preserves \(u,n\) and the set of fractional values of \(B\).

The historical integral-factor and spectrum lemmas give algebraic integrality of \(u\), \(n\ge4\), and columns \(b_{kr}, b_{kr+a}\) with integer-polynomial representatives of degree \(k\) and leading coefficients \((-1)^k, -k(-1)^k\), respectively. Write \(b_i=[X^i]B\), with a negative subscript read as zero. More generally, at \(i\) the signed-normalized coordinate of degree \(\ell\) in the representative is
\[
 (-1)^{-\ell}[Y^\ell][X^i]\frac{F}{P+YX^r}=[X^{i-\ell r}]\frac F{P^{\ell+1}} .
\]
All divisions here use finite prefixes with constant term one. Substituting \(Y=u\) recovers the actual \(b_i\).

Representatives of degree less than \(n\) that agree at \(u\) agree coefficient by coefficient. A positive-degree representative with nonzero leading coefficient therefore gives a value distinct from zero and one. Each degree \(1,\ldots,n-1\) contributes two base values. A third value of the same degree can be added by finding a third leading coefficient, or by showing that a lower coordinate differs from that of the base value with the same leading coefficient. Different degrees cannot collide. This counting argument uses the actual set of distinct values, including coefficients read from the other end. [LayerCount25.lean](../lean/LayerCount25.lean)

## An interior unit before the fractional position

For \(2a<r\) use R24's third-column result. Suppose \(a<r<2a\). Put \(Z=P-1,\ i=2a-r,\ e=b_i,\ z=[X^{2a}]ZB\), and write \(f_i=[X^i]F\). Positions below \(r\) of \(B\) are binary. Every nonzero term of \(ZB\) at \(2a\) uses an early coefficient paired with a unit. Hence \(e,z\in\{0,1\}\). The actual row \(f_{2a}=b_{2a}+z+u e\) gives \(f_{2a}=1,z=0\) when \(e=1\). At \(2a\) the sole two-positive-unit pairing is \(a+a\). Since \(2a-r<a\), we get \([X^{2a}]Z^2F=1\) and \([X^{2a}]ZF=1+z\).

At \(kr+2a\) the top two normalized coordinates, at degrees \(k+1,k\), are therefore
\[
 e,\qquad f_{2a}-(k+1)z+\binom{k+1}{2}.
\]
If \(e=0\), the second number exceeds one for every \(k\ge3\). Indeed \(f_{2a}\ge z\) and \(\binom{k+1}{2}-k\ge3\). For \(z=0\) it exceeds one already at \(k=2\). If \(e=1\), compare the value with \(b_{(k+1)r}\). Their top coordinates are one. The latter has next coordinate one, as \(r<2a\) and \([X^r]ZF=0\). The difference \(\binom{k+1}{2}\) is positive for \(k\ge1\). The first case yields \(n-3\) extras, the second \(n-2\). [DoubleRead25.lean](../lean/DoubleRead25.lean) · [Overlap25.lean](../lean/Overlap25.lean)

At **exact contact** \(r=2a\), \(kr+2a\) and \((k+1)r\) are the very same position. Read the other end. For \(s<2c\) its first base value at layer \(k+1\) has normalized next coordinate one, including when \(c\ge s\). At the original end this coordinate is \(1+\binom{k+1}{2}\) since \(2a-r=0\) and \(b_0=1\). Thus every layer \(2,\ldots,n-1\) contributes an extra without changing the value set. For \(s>2c\), use R24 at the other end.

The case \(s=2c,\ r=2a\) cannot occur. In the common integer norm quotient the forward and reflected binary words agree with \(P^nD\) and \((P^*)^nD\) at all positions below \(\min(r,s)\), with \(D_0=1\). At a first unequal mask position in this range their coefficient difference would be \(\pm n\), whereas two bits differ by at most one. The smaller of \(a,c\) is in this common prefix, so \(a=c\) and \(r=s\). The actual coefficient at the opposite position \(d-r\) is zero by R21, while \(A_r=u>0\). This argument uses only prefix agreement. It applies to arbitrarily many intervening units. [FirstUnits25.lean](../lean/FirstUnits25.lean) · [Directional25.lean](../lean/Directional25.lean)

If either end has a positive unit strictly before its fractional position, the result follows. Every internal unit lies before the fractional position in one of the two orientations. Hence the remaining mask is \(1+X^d\).

## Two endpoint units

Take the orientation \(r<d<2r\), which exists since \(r\ne d-r\). The equality \(2d=3r\) would put the reversed fractional position at \(d/3\), contrary to R24's actual ternary saturation lemma. Write
\[
 T_k=b_{kr},\quad W_k=b_{kr+d},\quad C_k=b_{kr+2d}.
\]
For \(n=4\) use nine, and take \(n\ge5\) below. The actual rows satisfy \(f_i=b_i+u b_{i-r}+b_{i-d}\). The endpoint row gives \(b_d=b_{d-r}=0\). R24 gives \(b_{2r-d}=b_{3r-d}=0\). In particular \(f_{d-r}=0\), and \(f_{hr-d}=0\) for \(1\le h\le3,\ hr<2d\). For the latter assertion only \(h=3\) could have a nonnegative fractional-slot index, and that slot is \(2r-d\).

For any signed \(x<3d\) the truncated inverse formula is
\[
 [X^x]\frac F{(1+X^d)^p}=f_x-p f_{x-d}+\binom{p+1}{2}f_{x-2d}.
\]
It follows either by binomial expansion or repeated multiplication by \(1+X^d\). A representative of \(C_k\) has degree at most \(k+3\). For \(h=1,2,3\) its normalized coordinate at degree \(k+h\) equals \(f_{2d-hr}\). The coordinate at degree \(k\) equals \(f_{2d}+\binom{k+1}{2}\), using \(f_0=f_d=1\). Choose the greatest \(j\in\{1,2,3\}\) with \(f_{2d-jr}=1\), or \(j=0\) if none exists. [TrinomialWords25.lean](../lean/TrinomialWords25.lean) · [TrinomialCoordinates25.lean](../lean/TrinomialCoordinates25.lean)

* For \(j=0\), layers \(k=2,\ldots,n-1\) have a third leading coordinate greater than one.
* For \(j>0\), \(jr<2d\). The top coordinate of \(C_k\) at degree \(k+j\) is one. In particular \(C_0\) is strictly fractional, so \(f_{2d}=1\). Compare \(C_k\) with \(T_{k+j}\) for \(k\ge1,\ k+j<n\). The latter has normalized coordinate one at degree \(k\), since \(f_{jr}=1,\ f_{jr-d}=0,\ jr-2d<0\). The coordinate difference is \(\binom{k+1}{2}\). It even prevents these two real values differing by any integer. The other base value at degree \(k+j\) has different leading coefficient.
* This gives \(n-j-1\) additional values. For \(j=3\) one more is needed.

For \(j=3\) put \(e=2d-3r\). Then \(0<e<r,\ f_e=b_e=1\), so the row \(d+e\) forces \(b_{d+e}=0\). If two rows have the same shifted inputs \(b_{i-r},b_{i-d}\), their leading \(b_i\)'s differ by an integer. As soon as one of these is strict and the other belongs to \([0,1]\), they coincide. Comparing rows at \(kr+e,kr\) gives equality for \(k=1,2,3\). The unit slots on the shifted side are, respectively, negative, \(d-r\) and \(d\), while their unshifted counterparts are negative, \(2r-d\) and \(3r-d\). They all read zero. Start the fractional slot at \(b_e=b_0=1\). Applying the same argument to \(V_k=b_{kr+d+e}\) gives \(V_k=W_k\) up to \(k=3\), starting at \(V_0=W_0=0\).

Subtract the actual rows for \(V_4,W_4\). Since \(4r+e=r+2d\), one has \(V_4=W_4+z-(C_1-T_4)\) with \(z\in\mathbb Z\). Both \(C_1,T_4\) have the same degree-four top coordinate. Their difference is nonintegral by the preceding degree-one comparison. Thus \(V_4\ne W_4\) and \(V_4\) has the degree-four top coordinate of \(W_4\), namely \(-4\). It differs from all third-column extras, whose normalized top coordinate is one. To count it once, erase \(V_4\) from the value set, inject the two towers and all third-column extras into the remainder, then add one. This also covers the boundary \(n=5\). [TrinomialLayers25.lean](../lean/TrinomialLayers25.lean) · [TernaryShift25.lean](../lean/TernaryShift25.lean) · [TernaryFourth25.lean](../lean/TernaryFourth25.lean)

In all cases there are at least \(2(n-1)+(n-3)=3n-5\) distinct strict values whenever this exceeds the previous nine-value bound. The proof of the trinomial branch is internal to the project.
