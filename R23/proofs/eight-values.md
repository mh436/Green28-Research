# Eight distinct fractional cofactor values

**Theorem.** Let \(A,B\in\mathbb R[X]\) be monic with nonnegative coefficients and \(F=AB\) binary. If exactly one coefficient of \(A\) lies strictly between zero and one, the coefficients of \(B\) take at least eight distinct values strictly between zero and one. Write \(u\) for the distinguished coefficient and \(n=[\mathbb Q(u):\mathbb Q]\). The combined lower bound is \(\max\{8,2(n-1)\}\).

A leading unit of the other factor bounds each coefficient by one. Removing the initial powers of \(X\) from the factors preserves all nonzero values and leaves constant terms one. Indeed the product of the remaining constant terms is the first positive coefficient of \(F\), hence is one. Simultaneous polynomial reversal preserves \(u\) and the set of values of the cofactor. The R21 integrality and degree theorem gives \(n\ge4\). R22 supplies \(q\ge2(n-1)\), where \(q\) counts distinct strictly fractional values. It suffices to rule out \(q=7,n=4\).

## Put all seven candidate values in one orientation

R22 gives a short-oriented fractional index \(t\), its reflection \(s=d-t>t\), a reciprocal unit mask \(P\), and its least positive unit index \(a\) with \(2a\le t\). Reverse to put the fractional term at \(r=s>2a\). The unit positions and their least positive member are unchanged. In this proof \(B\) denotes the corresponding reversed cofactor and \(b_j=[X^j]B\). Indices below zero read zero. All value comparisons will be made in this one direction, in the same basis \(1,u,u^2,u^3\).

Let \(m(Y)=Y^4-Y^3+Y^2-CY+N\) be the minimal polynomial. R22 gives an integral polynomial \(D\), with \(D_0=1\), for which
\[
 F=(P^4+X^rP^3+X^{2r}P^2+CX^{3r}P+NX^{4r})D.
\]
Set \(M=P^3D,\ E=P^2D,\ J=PD,\ Z=P-1\). Multiplying by \(A=P+uX^r\) and cancelling gives the actual cofactor
\[
 B=M+(1-u)X^r E+(1-u+u^2)X^{2r}J+
       (C-u+u^2-u^3)X^{3r}D .
\]
The cubic coordinate of \(b_i\) is \(-D_{i-3r}\). When this slot is zero, the quadratic coordinate is \(J_{i-2r}\). In general the quadratic coordinate also includes \(D_{i-3r}\).

In each degree \(k=1,2,3\), R22 supplies actual values at \(kr\) and \(kr+a\) with leading coordinates \((-1)^k\) and \(-k(-1)^k\), respectively. The minimal polynomial has degree four, so each real value has unique coordinates in this basis. A nonzero leading coordinate of positive degree excludes the bits zero and one.

## Local bounds through \(3a\)

Write \(z_j=[X^j]ZM\). For \(j<r\), \(M_j=b_j\) is a bit. For \(r\le j\le3a\), the index \(k=j-r<a\). The powers of \(P\) agree with one up to \(k\), giving \(E_k=M_k=D_k=b_k\). Since \(b_j=M_j+(1-u)b_k\) belongs to \([0,1]\), integrality again forces \(M_j\) to be a bit. Throughout \(j\le3a<2r\) the actual product reads
\[
 F_j=M_j+z_j+M_{j-r}.
\]
All three summands are nonnegative integers and their sum is at most one. Also \(M_0=1\) and \(M_a=b_a=0\), since the unit at \(a\) paired with \(b_0\) fills its row.

Truncating the integer power-series inverses through degrees below \(4a\) gives
\[
\begin{aligned}
D&\equiv M-3ZM+6Z^2M-10Z^3M,\\
J&\equiv M-2ZM+3Z^2M-4Z^3M\pmod {X^{4a}}.
\end{aligned}
\]
Both are polynomial identities modulo \(X^{4a}\), obtained by writing \(Z=X^aK\) with \(K_0=1\). At \(2a\) this gives
\[
 D_{2a}=M_{2a}-3z_{2a}+6\ge3,\qquad
 J_{2a}=M_{2a}-2z_{2a}+3 .
\]

Let \(K_0'=D_{2a}\). The coefficient \(b_{3r+2a}\) has cubic coordinate \(-K_0'\), distinct from the six leading terms above. Thus if \(q=7\), these seven actual values exhaust the spectrum. Including coefficients zero and one, every \(D_j\) belongs to \(\{0,1,-3,K_0'\}\). Every coefficient with zero cubic coordinate has quadratic coordinate in \(\{0,1,-2\}\). The Lean counting argument obtains exhaustion by a bijection from the seven indices into the actual finite set of values.

At \(i=2r+2a\) the cubic slot vanishes since \(2a<r\). Its quadratic coordinate is \(J_{2a}\). As \((M_{2a},z_{2a})\) is either \((0,0),(0,1)\), or \((1,0)\), this coordinate takes one of \(3,1,4\). Only \(1\) is permitted. Therefore \(M_{2a}=0,\ z_{2a}=1,\ K_0'=3\).

## The final two rows

A mask unit \(p\) with \(a<p<2a\) would give \(w=a+p<3a\) and \((Z^2M)_w\ge2\) from the two ordered pairs \((a,p),(p,a)\) reading \(M_0\). At \(w\) the cubic power \(Z^3M\) vanishes, so \(D_w\ge -3+12=9\). This contradicts the four allowed integral letters. Consequently \(Z=X^a+X^{2a}L\). The equation \(z_{2a}=1\), together with \(M_a=0\), gives \(L_0=1\). At \(3a\) we have \((Z^2M)_{3a}=M_a+2L_0M_0=2\) and \((Z^3M)_{3a}=1\).

It follows that \(D_{3a}=M_{3a}-3z_{3a}+2\) lies in \(\{2,-1,3\}\). Intersecting with \(\{0,1,-3,3\}\) forces \(D_{3a}=3,\ M_{3a}=1,\ z_{3a}=0\). The inverse-square identity gives \(J_{3a}=3\). The genuine row \(F_{3a}\) forces the shifted coefficient \(M_{3a-r}=0\). If \(3a\ge r\), this index is below \(a\), where \(D=M\). If \(3a<r\), the slot vanishes by definition. Thus \(D_{3a-r}=0\) in both cases, including equality whenever it is under consideration.

The actual coefficient \(b_{2r+3a}\) now has cubic coordinate zero and quadratic coordinate three. This violates the exhaustive seven-value list. The argument applies to arbitrary polynomial degrees, and switching the factors gives the same bound on the other side. [Formal theorem](../lean/EightResults23.lean) · [Actual last row](../lean/LastRead23.lean)
