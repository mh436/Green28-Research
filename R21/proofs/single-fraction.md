# A single fractional coefficient has degree at least four

Let \(F=AB\) be binary, where \(A,B\in\mathbb R[X]\) are monic with nonnegative coefficients. Suppose exactly one coefficient \(u\) of \(A\) lies strictly between zero and one. Let \(q\) count the **distinct** coefficients of \(B\) strictly between zero and one. Then
\[
4\le [\mathbb Q(u):\mathbb Q]\le q-1.
\]
If the monic minimum polynomial is \(m(Y)=Y^n-TY^{n-1}+QY^{n-2}+\cdots\), both \(T,Q\) belong to \(\{0,1\}\).

## The two ends

Every factor coefficient is at most one, by pairing it with the leading unit of the other factor. Remove the initial powers of \(X\). The two new constant coefficients are positive, at most one and have product one. Both equal one. Write \(A=P+uX^t\), where \(P\) records the unit positions, \(P_0=P_d=1\), \(P_t=0\), and \(0<t<d=\deg A\). Write \(b_j=[X^j]B\), with zero outside the index range. R17 gives \(b_t=1-u\), and all \(b_j\) for \(0\le j<t\) are binary. The unit pair \(A_db_0=1\) gives \(A_{d-t}=0\), since \(b_t>0\). In particular \(d\ne 2t\). Reversing both original factors, if necessary, gives \(0<t<s=d-t\). This preserves \(u\) and the set of positive fractional values. Put \(R=X^dP(1/X)\).

## The integer factor of \(F\)

A monic divisor of a monic integer polynomial has algebraic-integer coefficients. Let \(u_1=u,\ldots,u_n\) be the distinct conjugates. The polynomial
\[
H=\prod_i(P+u_i X^t)=(-X^t)^n m(-P/X^t)
\]
is monic of degree \(nd\), has integer coefficients and constant term one. Division by the monic \(P+uX^t\) shows that \(B\) lies in \(\mathbb Q(u)[X]\). Conjugation gives division of \(F\) by each conjugate of \(A\). Any common divisor of two of them divides \(X^t\) and is coprime to \(X\) because the constant terms are one. Thus \(H\mid F\). Long division gives \(F=HD\) with \(D\in\mathbb Z[X]\) and \(D_0=1\).

The Lean proof gives an independent construction over integer polynomial quotients. Evaluation at \(u\) embeds \(\mathbb Z[Y]/(m)\) in \(\mathbb R\), and divisibility by a monic polynomial descends along this embedding. In \(\mathbb Z[X]/(H)\), \(X\) is a unit since \(H_0=1\). Send \(Y\) to \(-P X^{-t}\). The homogenization identity gives \(m(-P X^{-t})=0\), so this sends the universal divisor \(P+Y X^t\) to zero. It sends \(F\) to zero too, which is \(H\mid F\). This construction uses no choice of complex roots. See [MaskDivision21.lean](../lean/MaskDivision21.lean).

Let \(H^*=X^{nd}H(1/X)\) and \(G=H^*D\). Reversing one factor preserves the sum of the product coefficients and their sum of squares. The latter follows by taking the constant Laurent coefficient of \(F(X)F(X^{-1})\). Consequently \(\sum_j(G_j^2-G_j)=0\). Every summand is a nonnegative integer, hence \(G\) is binary. Its norm factor is obtained by substituting \(R,s\) for \(P,t\). The quotient \(D\) is the same and can have negative coefficients.

## Two low coefficients of the minimum polynomial

If \(P_i=R_i\) for \(i<j\), then
\[
 [X^j](P^nD-R^nD)=n(P_j-R_j).
\]
Factor \(P^n-R^n\) and use \(P_0=R_0=D_0=1\). R20 excludes a monic quadratic relation for \(u\), and R18 shows it is irrational. Thus \(n\ge3\). Below \(t\), only the leading powers \(P^nD,R^nD\) contribute. A first discrepancy of the masks would change a binary coefficient by \(\pm n\). Therefore they agree below \(t\). At \(t\) both mask coefficients are zero. The shift by \(s\) has not yet contributed, and \(F_t=1\), giving \(T=1-G_t\in\{0,1\}\).

Set \(M=P^{n-1}D\). Up to degree strictly less than \(3t\), the cofactor agrees with
\[
 M+(T-u)X^t P^{n-2}D+(Q-Tu+u^2)X^{2t}P^{n-3}D.
\]
To verify, multiply by \(A\), expand \(HD\) to the same order, and cancel modulo \(X^{3t}\) using \(A_0=1\). Thus \(M_i=b_i\) for \(i<t\), and \(M_t=1-T\). In particular \(b_{2t}=u^2+c_1u+c_0\) with \(c_0,c_1\in\mathbb Z\). It is positive, since zero would give a quadratic relation and \(B\) is nonnegative.

Below \(2t\) a first discrepancy would give
\[
 F_j-G_j=n(P_j-R_j)+T(b_{j-t}-b_{j-s}).
\]
Negative indices read zero. The shifted terms use earlier, equal mask coefficients, and the displayed \(b\)'s are binary. A nonzero first difference has absolute value at least two. At \(2t\), \(P_{2t}=0\) because \(u b_t>0\) already contributes; \(R_{2t}=0\) because the degree-\(d\) row is saturated and \(b_{2t}>0\). Finally \(b_{2t-s}=b_{3t-d}=0\). When its index is nonnegative it is an early binary value, and a unit there would add to the positive term \(u b_{2t}\) at degree \(3t\). Hence
\[
  1-G_{2t}=F_{2t}-G_{2t}=Q+T(1-T-b_{2t-s})=Q.
\]

## The cubic and the first positive unit

If \(n=3\), write \(m=Y^3-TY^2+QY-N\). The integer \(N=u^3-Tu^2+Qu\) determines the four possibilities. For \((T,Q)=(0,0),(1,0),(1,1)\) it belongs respectively to \((0,1),(-1,0),(0,1)\). For \((0,1)\) it lies in \((0,2)\), hence equals one. Thus \(m=Y^3+Y-1\) and \(u>1/2\). No hypothesis on the other roots is required.

Let \(\alpha\) be the least positive unit exponent of \(A\). Such an exponent exists since \(P_d=1\) and \(\alpha\ne t\). R17's least-unit contact says \(b_{\alpha+t}=u\), in either order of \(\alpha,t\).

If \(\alpha>t\), the \(2t\) row already contains \(u b_t>0\). Every positive-unit row there except the constant row reads an index below \(t\), or outside the support. Such an entry must vanish, by saturation. Hence \(b_{2t}=1-u(1-u)\). In the single row \(2t+\alpha\), the unit at \(\alpha\) and the fraction at \(t\) give distinct contributions with sum \(b_{2t}+u b_{\alpha+t}=1+u(2u-1)>1\). This also proves the unconditional bound \(u\le1/2\) whenever \(\alpha>t\).

If \(\alpha<t\), put \(x=2t+\alpha<3t\). Now \(H=P^3+X^{2t}P+X^{3t}\). Its first positive-degree coefficient occurs at \(\alpha\) and equals three. Since \(F_\alpha=1\), \(D_i=F_i\) for \(i<\alpha\), \(D_\alpha=-2\), and \((PD)_\alpha=-1\). For \(j\le x\) such that all earlier mask coefficients agree,
\[
 F_j-G_j=3(P_j-R_j)+(PD)_{j-2t}-(RD)_{j-2s}.
\]
For \(j<x\), the last two entries are binary. Indeed the nonnegative indices are below \(\alpha\), and \(R\) agrees with \(P\) at those earlier positions. Induction forces \(P_j=R_j\) throughout \(j<x\). At \(x\) the first shifted term is \(-1\), while the second is nonnegative because \(s>t\). The original row contains \(u b_{\alpha+t}=u^2>0\), so \(F_x=1\) and \(P_x=0\). This would give \(1-G_x\le-1\), contradicting binary \(G\). Both orders of the least positive unit have now been excluded.

## Distinct values

Let \(W\) be the set of the \(q\) strictly fractional values of \(B\). By R17 their additive integer span equals \(\mathbb Z[u]\); R17 also supplies an integer dependence with at least one nonzero coefficient on \(W\). Over \(\mathbb Q\) we may delete that one generator. The \(n\) independent elements \(1,u,\ldots,u^{n-1}\) remain in the span of at most \(q-1\) elements. Hence \(4\le n\le q-1\) and \(q\ge5\). Initial index shifts and coefficient repetitions leave this count unchanged. See [WeightDegree21.lean](../lean/WeightDegree21.lean) and [SingleResults21.lean](../lean/SingleResults21.lean).
