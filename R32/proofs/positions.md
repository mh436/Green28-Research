# Two further consequences checked on paper

These are separate from the 57 new Lean theorem queries. Neither assertion below is needed by the main theorem. The arguments follow the review team's two notes, with the reduction to the actual product and the equality case spelled out.

Use the hypotheses and normalization of [the main theorem](affine-spectrum.md). Write \(A=U+aV\) as there. Each coefficient of a monic factor of \(C\) is an algebraic integer by the root description. Every rational coefficient is therefore an integer and, here, a bit. Thus the index \(p\) of the first irrational coefficient equals the first fractional index. Denote its counterpart in the reverse of \(A\) by \(t\), and let \(D=\deg B\).

## Where a further value is forced

For \(j\ge0\) the coefficient \(B_j\) has a polynomial expression in \(a\) of degree at most \(\lfloor j/p\rfloor\). Indeed solve \(C=UB+aVB\) successively for \(B_j\) using \(U_0=1\) and \(V_{<p}=0\). At \(j=kp\) only \(-aB_{(k-1)p}\) can contribute to degree \(k\) for \(k>0\), since \(V_p=1\). It follows that \(\beta_k=B_{kp}\), \(0\le k<n\), have triangular leading coefficients \((-1)^k\). As the degree of \(a\) is \(n\), these expressions are unique and form a rational basis of the common field. No earlier \(B_j\) can have a nonzero \(\beta_k\) coordinate. In particular \(\beta_0=1\) and \(\beta_k\) is fractional for \(1\le k<n\).

Expand \(B=\sum_k\beta_k T_k\) with rational coefficient polynomials. There must be some \(B_j\) whose last three coordinates, in the order \(n-3,n-2,n-1\), are neither zero nor any one of the three standard coordinate vectors. Otherwise the last three masks are binary, pairwise disjoint and start at \((n-3)p,(n-2)p,(n-1)p\) with coefficient 1. For \(k<n-1\), \(a\beta_k\) has coefficient \(-1\) at \(\beta_{k+1}\) and zero in higher coordinates by triangularity. Taking the two highest coordinates of \(AB\) gives exactly the two equations for \(F,G,H\) in the main proof. In particular the two highest coordinates of \(C\) vanish since \(n\ge3\). Rigidity and the leading unit then give a contradiction. The masks below those last three are unrestricted.

The exceptional value is a strict fraction different from every \(\beta_k\), and has degree at least \(n-3\) **in its polynomial representative in \(a\)**. This gives a second route to the distinct-value count without any assumption on the number of classes.

## The two lists of forced positions are strictly separated

We claim
\[
 D>(n-1)(p+t).
\]
Let \(g=\gcd(U,V)\) over \(\mathbb Q[X]\), monic, and put \(U=gP,\ V=gQ,\ m=\deg P\). Then \(P\) is monic and \(\deg Q=m-t\), since the last nonzero coefficient of \(V\) occurs at distance \(t\) from the end of \(A\). The rational monic divisor \(g\) of \(C\) has integer coefficients, as does the rational monic quotient \(C/g\). Indeed rational polynomial division has zero remainder here and each monic factor has algebraic integer coefficients. Hence \(g(0)=\pm1\), and the negative sign would force a positive real root, impossible because \(C(0)=1\) and \(C\) is nonnegative. It follows that \(P_0=1\) and \(Q\) starts with \(X^p\). Thus \(m\ge p+t\).

Let \(a=a_1,\ldots,a_n\) be the conjugates of \(a\). Over \(\mathbb C\), all \(P+a_iQ\) divide \(C/g\) by applying the embeddings to \((P+aQ)B=C/g\). They are pairwise coprime, since a common divisor would divide \(Q\) and then \(P\). They are monic of degree \(m\), so
\[
 \prod_{i=2}^n(P+a_i Q)\mid B,\qquad D\ge(n-1)m\ge(n-1)(p+t).
\]
Equality in the last bound forces \(Q=X^p,\ m=p+t\), and \(B\) equals the displayed product by monicity. For \(j\ne p\) each \(P_j\) is integral because it is a rational coefficient of the monic factor \(P+aX^p\) of \(C\). Inductively for \(0<j<p\), all earlier positive indices are zero, so \(B_j=(n-1)P_j\), forcing \(P_j=0\) because \(0\le B_j\le1,\ n\ge3\). All factors have constant and leading coefficient 1. The same argument read backwards gives \(P_j=0\) for \(p<j<m\). Therefore \(P=1+P_pX^p+X^m\).

In the original product \(B_p=1-a>0\). Indeed all earlier left coefficients are bits and coefficient division by the constant term gives only bits on the right up to \(p-1\). At \(p\), no pair of two earlier positive bits can accompany \(a\). Thus \(p=t\) would put \(A_{\deg A-t}B_p>0\) at the leading-unit row \(\deg A\), a contradiction. Choose the orientation with \(\ell=\max(p,t)\), giving \(\ell<m<2\ell\). In this orientation \(B\) is a product of \(n-1\) polynomials of the form \(1+(P_p+a_i)X^\ell+X^m\). Its coefficient at \(m\) is \(n-1>1\). This proves strict separation.

The first list \(kp\) and the second list \(D-kt\), \(1\le k<n\), therefore give at least \(2(n-1)\) distinct **positions** carrying strict fractions. The second list follows by applying the triangular argument in the reversed orientation, whose first irrational weight is rationally affine in \(a\) with nonzero slope, so has the same degree. This position bound is not used to count distinct values.
