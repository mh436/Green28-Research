# The remaining quartic geometry

Suppose \(u\) has degree four in an actual factorization with exactly one fractional coefficient on its side. Use \(A=P+uX^t,\ R=P^*,\ d=\deg P,\ s=d-t>t\), and let \(a\) be the first positive unit position. The preceding results give \(2a\le t\) and
\[
 m(Y)=Y^4-Y^3+Y^2-CY+N .
\]
In particular \(0<a<t\). With the integer quotient \(D\), set \(M=P^3D,\ E=P^2D,\ J=PD\). The flipped binary word \(G\) is formed using \(R,s\). We prove \(s<2t+a\) and \(P=P^*\).

## Excluding the larger shift

Assume \(s>2t+a\). Use integer polynomials
\[
 U=M+X^tE+X^{2t}J,\qquad I=F+X^sM-G,\qquad \delta=R-P.
\]
At \(i<3t\), \((PU)_i=F_i\). For \(i<2t\), \(b_i=M_i+(1-u)E_{i-t}\). If \(b_i=0\), irrationality gives \(M_i=E_{i-t}=0\) and hence \(U_i=0\). For \(j\le3t+a\), \(M_{j-s}\) reads a genuine early bit or zero since \(j-s<t\), so \(-1\le I_j\le2\). When \(F_j=1\), also \(I_j\ge0\). [Polynomial identities](../lean/QuarticJet22.lean)

Induct on \(j<3t\). Suppose the masks agree at all smaller indices and \(U_{i-t}\ge0\) there. The unshifted fourth powers at a first discrepancy contribute \(4\delta_j\), and the shifted reverse term agrees with \(M_{j-s}\). Consequently \(I_j=U_{j-t}-4\delta_j\). The identity \(PU=F\) at \(j-t\), using nonnegative earlier \(U\) entries and \(P_0=1\), gives \(U_{j-t}\le1\). If \(\delta_j=1\) then \(I_j\le-3\). If \(\delta_j=-1\), the unit \(P_j=1\) precludes a positive \(b_{j-t}\) by saturation, so \(U_{j-t}=0\) and \(I_j=4\). Thus \(\delta_j=0\). A nonzero \(U_{j-t}\) implies \(b_{j-t}>0\) and \(F_j=1\), proving \(I_j=U_{j-t}\ge0\) and closing the induction. At \(3t\) both masks vanish by the actual positive slots \(b_{2t},b_{3t}\). [Agreement and signs](../lean/JetAgreement22.lean)

For \(j\le3t+a\), the square of \(\delta\) starts beyond the range in question. The exact binomial expansion of the two fourth powers and the cubic shift give
\[
 I_j=(X^t U)_j+(C-1)(X^{3t}PD)_j-4(\delta P^3D)_j .
\]
Multiplying the prefix identity by \(P\) is legitimate coefficient by coefficient. It gives
\[
 (PI)_j=(X^t PU)_j+(C-1)(X^{3t}P^2D)_j-4(\delta P^4D)_j .
\]
[Integer extension to the endpoints](../lean/JetExtension22.lean)

Both left sides at \(j=3t,3t+a\) are nonnegative. Their constant-mask slots read \(I_j\ge0\) since the actual \(F_j=1\), by positivity of \(b_{2t}, b_{2t+a}\). Every nonconstant-mask slot reads an index at most \(3t\). The discrepancy term vanishes at \(3t\). At \(3t+a\) its sign can be checked directly in the convolution \(\delta P^4D\). A contributing mask index must exceed \(3t\). Its partner \(r\) then satisfies \(r<a\), where \((P^4D)_r=b_r\) is a bit since \(P\) agrees with one below \(a<t\). A negative contribution would require \(P_p=b_r=1\) and \(p+r=3t+a\), while that product row already receives \(u b_{2t+a}>0\). Hence \((\delta P^4D)_{3t+a}\ge0\). This sign check needs only the single endpoint after multiplication.

Finally \((P^2 D)_a=-1\), since \(F_a=1\), \(F_a=(P^4D)_a\), \(P_a=1\) and \(P\) agrees with one earlier. As \(F_{2t}=F_{2t+a}=1\), the first endpoint gives \(0\le C\). The second gives \(0\le(PI)_{3t+a}\le2-C\). [Genuine unit-pair obstruction](../lean/JetFar22.lean)

Let \(f=u^2-u^3+u^4\). Then \(0<f<u\), and \(N=Cu-f\). For \(0\le C\le2\), \(-1<N<2\). The nonzero integer \(N\) must be one, forcing \(C=2\), at which point \(m(1)=0\). Minimality and \(u\ne1\) exclude this rational root. This eliminates \(s>2t+a\). Equality \(s=2t+a\) would put the actual positive \(b_{2t+a}\) in a row saturated by the unit at \(d=t+s\).

## Recovering the full mask

Below \(2t\), the only shifts in the norm comparison are at \(s,t\). At a first discrepancy the shift corrections are early cofactor bits, with difference of magnitude at most one. They cannot balance \(4(P_j-R_j)\) in the difference of two binary words. Thus \(P_j=R_j\) for \(j<2t\). Since \(s<2t+a,\ a<t\), one has \(d<4t\). Each index between \(0\) and \(d\) or its reflected index lies below \(2t\), giving full equality \(P=P^*\). This proves the claimed necessary geometry. [Normalized shape](../lean/QuarticShape22.lean)

For the raw entry point the witnesses explicitly satisfy \(A=X^lU_0,\ B=X^rV_0\); the shifted fractional index of \(U_0\) recovers the original index, its fractional coefficient and the opposite value set are preserved. The conclusion specifies which of \(U_0\) and \(U_0^*\) admits the short orientation. In the latter orientation both members of the pair can be reversed. [Original-factor interface](../lean/SingleResults22.lean)

The proof leaves \(T=Q=1,\ 2a\le t,\ t<s<2t+a,\ P=P^*\). These conditions can be tested on the arithmetic and the unit mask alone. For example \(Y^4-Y^3+Y^2-3Y+1\) changes sign between \(0\) and \(1/2\). Modulo two it has no linear factor or irreducible quadratic factor, hence is irreducible over the rationals. The unit set \(\{0,2,15,17\}\) and \(t=7,\ s=10\) meet the geometric inequalities. No binary product or real cofactor has been constructed for these data. [Exact control](../evidence/controls.json)
