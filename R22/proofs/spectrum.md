# Two sequences of actual cofactor values

Let \(A,B\in\mathbb R[X]\) be monic, coefficientwise nonnegative, with binary product \(F=AB\). Suppose \(A\) has exactly one coefficient strictly between zero and one, with value \(u\). Each coefficient of either factor is at most one by pairing it with the other leading coefficient. Set \(n=[\mathbb Q(u):\mathbb Q]\) and let \(q\) count *distinct* strict values in \(B\).

Strip the two lowest powers of \(X\) separately. The resulting constant coefficients multiply to one, so each is one. This operation preserves \(u,q\). In the normalized factorization write \(A=P+uX^t\), where \(P\) is the integer polynomial of the unit positions and has both endpoints occupied. Let \(a\) be the least positive exponent of \(P\), and \(b_i=[X^i]B\), with negative subscripts read as zero. The fraction is interior. R17 gives \(b_a=0,\ b_t=1-u,\ b_{t+a}=u\). R21 gives \(n\ge4\), integrality of \(u\), and equality of the degrees of its integer and rational minimal polynomials. [R21](https://github.com/mh436/Green28-Research/releases/tag/r21)

## The degree-dependent bound

The actual convolution at \(j\) reads
\[
 b_j=f_j-u b_{j-t}-\sum_{p>0,\;P_p=1}b_{j-p}.
\]
For \(j<kt\), strong induction on \(j\) represents \(b_j\) by an integer polynomial in \(u\) of degree less than \(k\). A present center index has \(j-t<(k-1)t\). All present positive unit indices are smaller than \(j\). An absent slot has zero representative. For \(k=0\) the index range is empty.

At \(kt\), the term of degree \(k\) comes exclusively from the center and has coefficient \((-1)^k\), starting at \(b_0=1\). At \(kt+a\) group together the center and the unit \(a\). Every larger unit reads a position strictly below \(kt\). If \(c_k\) denotes the coefficient of degree \(k\) in this second representation, then \(c_0=0\) and \(c_k=-c_{k-1}-(-1)^k=-k(-1)^k\). The base uses the equality \(b_a=0\) at the actual \(u\). For \(a\ge t\) the formal coefficient of \(F/(P+YX^t)\) at \(a\) can be a nonzero polynomial in \(Y\). Replacing its evaluated value by zero gives the indicated representative.

For \(1\le k<n\), the representative is distinguished by its degree and leading coefficient since a nonzero integer polynomial of degree less than \(n\) cannot vanish at \(u\). In each layer these two coefficients are distinct and nonzero. All \(2(n-1)\) represented values differ from both zero and one. Nonnegativity and the coefficient bound put each strictly inside the unit interval. This proves \(q\ge2(n-1)\) for the original factors. [Lean proof](../lean/Spectrum22.lean)

## A seventh value in degree four

For \(n\ge5\) the preceding theorem already yields eight. In degree four orient the normalized product, reversing *both* factors if needed, so \(0<t<s=d-t\), \(d=\deg A\). Reversal preserves the set of opposite values. Write the minimal polynomial as \(Y^4-TY^3+QY^2-CY+N_0\). The endpoint proof gives \(2a\le t\) and \(T=1\). Use the integer quotient \(D\) of the norm mask from R21, and set \(M=P^3D\). The real cofactor satisfies \(M_i=b_i\) for \(i<t\) and \(M_t=1-T=0\). [Endpoint proof](third-coefficient.md)

Write \(P=1+X^a K\), \(K_0=1\), and put \(j=2a\). Expansion of the cube, retaining terms through \(j\), gives the exact integer identity
\[
 D_j=M_j-3[(P-1)M]_j+6 .
\]
Indeed \(1-3Z+6Z^2\) is the inverse of \((1+Z)^3\) through \(Z^2\), and the constant coefficients of \(K,D\) are one. Here \(M_j\ge0\), also when \(j=t\). In \([(P-1)M]_j\) every present slot reads \(M_{j-p}=b_{j-p}\) with \(p>0\), hence \(j-p<t\). These slots form part of the genuine \(F_j\), so their sum is at most one. Consequently \(D_{2a}\ge3\). For \(2a=t\), a unit contribution to \(F_t\) from one of these slots would collide with \(u b_0>0\). All are zero, yielding \(D_t=6\) for \(T=1\). The proof of the lower bound covers this endpoint directly. [Integer identity and bound](../lean/DeepCoefficient22.lean)

Exact division by \(P+uX^t\), using \(m(u)=0\), gives
\[
 B=P^3D+(T-u)X^tP^2D+
   (Q-u(T-u))X^{2t}PD+(C-u(Q-u(T-u)))X^{3t}D .
\]
This is a full polynomial identity over \(\mathbb R\). In the basis \(1,u,u^2,u^3\) the cubic coordinate of \(b_{3t+2a}\) is \(-D_{2a}\le-3\). The six known cubic coordinates are \(0,0,0,0,-1,3\). Minimality certifies a seventh distinct strict value. The argument applies with the factors exchanged. [Global cofactor identity](../lean/QuarticCofactor22.lean) · [Seven-value theorem](../lean/SevenResults22.lean)

Both bounds quantify arbitrary finite nonnegative real polynomials. Their proofs use no enumeration, assumptions on the unit count, degree bound on the product, or assumption on the number of values of \(B\).
