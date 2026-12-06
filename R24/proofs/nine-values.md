# Nine distinct fractional values

Let \(A,B\in\mathbb R[X]\) be monic and coefficientwise nonnegative. Suppose \(F=AB\) has all coefficients in \(\{0,1\}\), and exactly one coefficient of \(A\) is strictly between zero and one. Then the coefficients of \(B\) assume at least nine distinct values in \((0,1)\). The same statement holds with the factors interchanged. The stronger bound for algebraic degree \(n\) is \(q\ge \max(9,2n-1)\), where \(q\) counts distinct values.

Every coefficient of either factor is at most one, as can be seen from its pairing with the leading unit of the other factor. The lowest occupied row of the product has a single positive pairing, hence both lowest coefficients are one. Removing these two powers of \(X\) leaves the fractional values and their multiplicities unchanged. We now write \(A=P+uX^r\), where \(P\) is the unit mask, and \(b_i=[X^i]B\). Both factors have constant coefficient one. Reversing both preserves the two value sets. The previous rounds prove integrality of \(u\), algebraic degree \(n\ge4\), the trace condition \(T\in\{0,1\}\), and \(q\ge\max(8,2(n-1))\). In a fixed orientation, let \(a\) be the least positive unit index. For every \(1\le k<n\), the actual values \(b_{kr}\) and \(b_{kr+a}\) have integer-polynomial representatives in \(u\) of degree \(k\) with leading coefficients \((-1)^k\) and \(-k(-1)^k\).

A degree \(k<n\) representative with nonzero leading coefficient cannot equal 0 or 1 for \(k>0\). Any two representatives of degree less than \(n\) taking the same value at \(u\) agree as polynomials by minimality. In particular distinct pairs (degree, leading coefficient) account for distinct fractional values. When \(q\) equals the number of witnessed pairs, each pair represents one single real value throughout \(B\).

## Quartic equality

Let \(n=4\), take the short orientation \(r=t<s=d-t\). The [short-position theorem](quartic-band.md) gives \(3a\le t\). Reciprocity of \(P\) makes \(a\) the same in the long orientation. Work first with \(r=s>3a\) and its actual reversed cofactor. For \(Z=P-1\) put \(z=P_{2a}, e=b_{2a}, x=b_{3a}, y=(ZB)_{3a}\). Early binary convolution gives \(z+e\le1,\ x+y\le1,\ e\le y\), with all four entries bits. There is no unit strictly between \(a\) and \(2a\). Since \(b_a=0\), one gets \((Z^2B)_{3a}=2z,\ (Z^3B)_{3a}=1\).

Write \(I=1/P,\ G=IF\), with integer coefficients up to an arbitrarily high cut. For \(j=0,1,2,3\), the degree-\(k\) coefficient of the representative of \(b_{kr+ja}\), after multiplication by \((-1)^k\), is \([I^kG]_{ja}\). Here \(G\) agrees with \(B\) below \(r\). For \(1\le k\le3\), the four integers are
\[
 1,\quad -k,\quad e-kz+\binom{k+1}{2},\quad
 x-ky+2z\binom{k+1}{2}-\binom{k+2}{3}.
\]
Tracking \(k\) separately, taking distinct integers and discarding zeros gives the following exact counts.

| \(z,e,x,y\) | 0000 | 0001 | 0010 | 0101 | 1000 | 1001 | 1010 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Distinct pairs | 10 | 11 | 10 | 12 | 9 | 8 | 9 |

Both the equations supplying the table from actual convolutions and the finite table itself are kernel proofs. If \(q=8\), only 1001 survives. The two leading coefficients at degree two are \(1,-2\), each representing just one real value. This uniqueness also holds for the short cofactor because reversal preserves the set of values. [Grid table](../lean/GridTable24.lean)

Write \(D_0=1-X^a\). We claim \(P D_0\equiv1\bmod X^s\). Suppose the first discrepancy occurs at \(i<s\). Agreement through degree \(a\) is automatic, so \(i>a\). Put \(E_i=P_i-P_{i-a}=\pm1\). Expanding the first discrepant term of \((P D_0)^k\) gives
\[
 [D_0^kG]_i-[I^kG]_i=kE_i .
\]
If \(E_i=1\), unit \(P_i\) fills row \(i\) and \(b_i=b_{i-a}=0\). Thus \([IG]_i=-1\). The nonzero degree-one coordinate of \(b_{s+i}\) contradicts the zero at \(s+i\) imposed by reciprocal unit saturation for \(i\ne0,a\). If \(E_i=-1\), then \(P_{i-a}=1\), hence \(b_{i-a}=0\) since \(i-a>0\). This gives \([I^2G]_i=b_i-2b_{i-a}+b_{i-2a}+2\ge2\), incompatible with the degree-two catalogue. This establishes the congruence for the entire prefix.

A paper corollary describes the complete mask under the same hypothetical equality. Its support below \(s\) is the set of multiples of \(a\), and above \(t\) it consists of the indices congruent to \(d\bmod a\), by reflection. If \(a\mid d\) this gives the entire progression from 0 to \(d\). Otherwise write \(t=ma+e\), with \(0<e<a\) because \(P_t=0\). No multiple of \(a\) can lie in the open overlap \((t,s)\), whence \(s\le(m+1)a\). The mask is then \((1+X^{s+e})(1+X^a+\cdots+X^{ma})\). This includes equality at \(s=(m+1)a\). The kernel proof of nine uses the prefix directly. [Conditional shape derivation](../review/Green28-R24-quartic-mask-shapes.txt)

Return to \(r=t\), using its own \(B,F,G\) and the same \(P\). The congruence gives \(I=D_0+X^s H\), hence
\[
 [I^2 F]_i\equiv f_i+f_{i-2a}\pmod2\qquad (i<2s).
\]
Here \(f_i=[F]_i\). The prefix gives \(P_{2a}=1,\ b_a=b_{2a}=0\). The contact values are \(b_t=1-u,\ b_{t+a}=u\). In particular \(f_t=f_{t+2a}=1\), and row \(t\) gives \(b_{t-a}=0\). Now \(G_t=1,\ G_{t-a}=0\). Reading \((1-X^{2a})F\equiv(1+X^a)G\bmod X^s\) at \(t\) proves \(f_{t-2a}=0\).

For \(j=0,2a\) the actual coefficient \(b_{2t+j}\) has degree at most two in \(u\) because \(j<t\). Its quadratic coefficient is \([I^2G]_j=[D_0^2G]_j=1\) in both cases. Its linear coefficient \(-[I^2F]_{t+j}\) is odd for \(j=0\) and even for \(j=2a\). Both parity reads satisfy \(t+j<2t<2s\). Thus the two monic quadratic representatives differ. Their real values would have to agree by the eight-value catalogue. This contradiction proves the quartic result. The prefix proof also explains the suggested conditional mask classification. The final contradiction uses only the prefix congruence. [First discrepancy](../lean/EqualityPrefix24.lean) · [Parity and original cofactor](../lean/QuarticParity24.lean)

## Higher degrees

For \(n\ge5\), assume there are exactly \(2(n-1)\) values. Every strict value must be one of the two witnessed values for its degree, with normalized leading coefficient either \(1\) or \(-k\). If \(P\) has an interior unit, orient the product so that \(a<r\). The [top-degree calculation](columns-and-degree.md) gives a coefficient at \((n-1)r+2a\) with normalized leading coefficient at least \(\binom{n-1}{2}>1\). This contradicts equality. In particular the calculation works throughout \(a<r\le2a\).

Otherwise \(A=1+uX^r+X^d\). Use the long orientation. The case \(d=2r\) is excluded by row \(d\), where \(1+ub_r>1\). Hence \(r<d<2r\). With negative indices zero the actual recurrence is
\[
 b_i=f_i-u b_{i-r}-b_{i-d}.
\]
It gives \(b_r=1-u,\ b_d=0,\ b_{r+d}=u\). In row \(2r\), \(ub_r>0\) excludes the early unit at \(2r-d\). Thus \(b_{2r-d}=0,\ b_{2r}=1-u+u^2>0\). Row \(3r-d\) first makes \(b_{3r-d}\) a bit and row \(3r\) then forces it to vanish. The next forced reads are \(b_{2r+d}=u-2u^2\) and \(b_{r+2d}=1-u-u b_{2d}\).

Set \(c=b_{2d}\). If \(c=1\), the value at \(r+2d\) has linear coefficient \(-2\), which is absent in degree one. If \(c=0\), row \(2r+2d\) gives \(1-2u+3u^2\), with an absent quadratic coefficient. Otherwise choose the degree \(j\) and the value representing \(c\) in the two-column catalogue. The recurrence bounds the polynomial degree at \(2d\) by \(\lfloor2d/r\rfloor\le3\), hence \(1\le j\le3,\ jr\le2d\). Degrees \(j,j+1<n\) at \(2d,r+2d\) respectively have the same normalized leading coefficient. The intersection of \(\{1,-j\}\) with \(\{1,-j-1\}\) is \(\{1\}\). Uniqueness therefore identifies the two values with \(b_{jr},b_{(j+1)r}\). Row \((j+1)r\) is occupied and forces \(b_{(j+1)r-d}=u\). For \(j=1,2\) this is one of the two known zeros. For \(j=3\) one has \(3r\le2d\). Under strict inequality \(4r-2d<r\), so row \(4r-d\), using \(b_{3r-d}=0\), gives a bit. For equality write \(r=2v,\ d=3v\). In the reversed orientation the first two reads yield \(b_v=1-u,\ b_{2v}=1-u+u^2>0\), and row \(3v\) has mass at least \(1+ub_{2v}>1\). This exhausts the endpoint-only case. [Trinomial equality proof](../lean/FifthTrinomial24.lean)

Consequently \(q\ge2n-1\) for \(n\ge5\), including nine when \(n=5\). In degree four the preceding argument gives nine. These cases exhaust the possible \(n\). The final two interfaces include arbitrary lowest occupied coefficients and no auxiliary counting or arithmetic assumptions. [Nine-value theorem](../lean/NineResults24.lean) · [Degree-sensitive theorem](../lean/StrongSpectrum24.lean)
