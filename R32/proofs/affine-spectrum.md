# A strict bound on the number of distinct fractional weights

## Statement

Let \(A,B\in\mathbb R[X]\) be monic and coefficientwise nonnegative, with \(C=AB\) binary. Put
\[
 L(P)=\operatorname{span}_{\mathbb Q}\{P_i:i\ge0\},\qquad
 K(P)=\mathbb Q(P_i:i\ge0),\qquad q=\big|\{B_j:0<B_j<1\}\big|.
\]
If \(\dim_{\mathbb Q}L(A)=2\), then
\[
 K=K(A)=K(B),\qquad L(B)=K,\qquad 3\le n=[K:\mathbb Q]\le q .
\]
Here \(L(B)=K\) is equality of rational vector spaces inside the reals. The set defining \(q\) counts repetitions only once. No bounds on the exponents, positions or number of distinct left coefficients are imposed. This is [affine_spectrum](../lean/Affine32.lean). The proof below follows the kernel proof, including the direct use of first occurrences in place of power-basis computations.

## Preliminaries

Every coefficient lies in \([0,1]\), by pairing it with the opposite leading unit. Strip the least powers of \(X\) separately from both factors. The new constant coefficients multiply to 1 and so both equal 1. The coefficient spaces, fields and distinct positive values are preserved. We work with these normalized factors for now.

The factors are algebraic over the rationals, since their roots are roots of the monic integer polynomial \(C\). Their coefficient fields are finite, and they coincide by coefficient division starting at the leading term. The two-dimensional space of \(A\) contains 1. Choose \(p\) least with \(a=A_p\notin\mathbb Q\). Then \(p>0\) and
\[
 A=U+aV,\qquad U,V\in\mathbb Q[X],\quad U_0=1,\quad V_{<p}=0,\quad V_p=1.
\]
At every binary position of \(A\), \(V_i=0,\ U_i=A_i\). Neither rational polynomial needs to be nonnegative. In Lean, the rational coefficients are embedded in real polynomials with a rational representation for each pair of coefficients. See [Line32](../lean/Line32.lean).

The common field is \(\mathbb Q(a)\). Coefficient comparison in \(C=UB+aVB\) at \(p+i\) gives \(aB_i\in L(B)\) by induction on \(i\), because terms involving \(a\) at other slots use only earlier \(B\)-indices and \(1\in L(B)\). Thus \(L(B)\) contains every nonnegative power of \(a\), which span \(K\) by algebraicity. The Lean implementation uses the already verified, more general R30 power theorem with exponent 1. We have \(n\le q+1\), since 1 and the strict fractional weights span \(L(B)\).

For the lower bound we use the project's R21 theorem that under the given product hypotheses, if one factor is defined over a totally real number field then both factors are binary. A field inside \(\mathbb R\) of degree at most two is totally real. A nonreal embedding and its conjugate together with the inclusion would otherwise give three different embeddings. Binarity would force \(\dim L(A)\le1\). Thus \(n\ge3\). This argument is [SmallField32](../lean/SmallField32.lean).

## First occurrences give a forced chain

Assume \(q<n\). Then \(n=q+1\), and the set of nonzero values of \(B\), including 1, is a basis of \(K\). In particular there are at least two distinct fractional values.

Call \(i\) a first occurrence if \(B_i\ne0\) and \(B_u\ne B_i\) for all \(u<i\). For such an index, let \(T_i\) be the binary polynomial with a 1 exactly where \(B\) takes the value \(B_i\). For \(i>0\) this value is fractional. Let \(\phi\) select \(B_i\) in the above basis, so \(\phi(1)=0\). Applying this rational linear functional coefficientwise to the actual product gives
\[
 U T_i=V J,\qquad J_u=-\phi(a B_u).
\]
In [Projection32](../lean/Projection32.lean) a rank argument shows the selected value lies outside the span of the rest. The functional is extended to all reals and only rational scalars are taken through it. No multiplicativity of \(\phi\) is assumed.

The first term of \(UT_i\) is \(X^i\). The first term of \(V\) is \(X^p\), hence \(i\ge p\) and \(J\) starts with \(X^{i-p}\). This follows directly by comparing successive coefficients, without division of sequences. Since \(J\) vanishes at zero values and is constant on each weight class, \(i-p\) is itself a first occurrence. Iteration forces every first occurrence to be a multiple of \(p\), and all previous multiples down to zero occur. In particular \(B_p\ne0\).

Take the largest first occurrence \(k\). There are at least three nonzero classes so \(k>p\). The last three first occurrences are \(l,j,k\) with \(j=l+p,\ k=j+p\). Write \(F=T_k,\ G=T_j,\ H=T_l\). The right side \(J\) for the projection at \(k\) vanishes on every class with first occurrence below \(j\), and has value 1 on the class of \(j\). The analogous statement at \(j\) has threshold \(l\). Therefore for some \(u,v,w\in\mathbb Q\)
\[
 UF=V(G+uF),\qquad UG=V(H+vG+wF).
\]
The case \(l=0\) is allowed. No projection onto the unit class is used. See [Chain32](../lean/Chain32.lean) and [LastThree32](../lean/LastThree32.lean).

## Rigidity and the leading unit

Set \(z=X^p,\ F=X^k f,\ G=X^j g,\ H=X^l h\). The masks \(f,g,h\) are binary with constant term 1, and \(h,zg,z^2 f\) have disjoint supports. Multiply the two equations respectively by \(G,F\), subtract, and cancel \(V\ne0\). Cancelling the common power of \(X\) gives
\[
 g^2-fh=-\epsilon zfg+wz^2 f^2,\qquad \epsilon=u-v.
\]
By [the three-mask rigidity lemma](rigidity.md),
\(g=(1-\epsilon z+\lambda z^2)f\).
Substitute into the first projection equation and cancel \(X^j f\) to get
\[
 zU=V+(u-\epsilon)zV+\lambda z^2V.
\]

Let \(D=\deg A\). We have \(p\le D,\ U_D=1,\ V_D=V_{D+p}=0\). At row \(D\) the product already contains \(A_D B_0=1\), so \(B_p\ne0\) forces \(A_{D-p}=0\), giving \(V_{D-p}=0\). Now read row \(D+p\) of the displayed identity. The left side is 1, and the three terms on the right all vanish. This contradiction does not require any sign or nonvanishing assumption on \(\lambda\). See [Terminal32](../lean/Terminal32.lean).

Consequently \(q\ge n\). [Affine32](../lean/Affine32.lean) transports this through the shifts and supplies the original unnormalized statement. In particular there is no extra hypothesis about a decomposition \(U+aV\) or about a field chosen by the user.

## Specializations

For a nonbinary factor, a coefficient space of dimension at most two has dimension exactly two. Indeed, dimension at most one would leave only rational coefficients, and R21 applies to the rational field. If all strictly fractional weights of \(A\) have one common value, the span has dimension at most two regardless of their multiplicity. If only two positions are strictly fractional and their values are rationally affine in each other, the same applies, including opposite slopes or equal values. Both specializations and the explicit improvement of the R30 equal-pair statement are in [Pairs32](../lean/Pairs32.lean).

The argument is a necessary condition for a counterexample. It does not construct a factorization realizing the bound or assert sharpness.
