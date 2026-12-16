# Two strict fractional positions

**Theorem.** Let \(A,B\) be monic polynomials over \(\mathbb R\) with nonnegative coefficients and \(AB\) binary. Assume that *exactly two positions* \(p<r\) of \(A\) have coefficients strictly between 0 and 1. Denote their values by \(a,b\), respectively. Write \(y_i=[X^i]B\) for \(i\ge0\), put \(y_i=0\) for \(i<0\), and set

\[
 V=\langle y_i:i\ge0\rangle_\mathbb Q,\qquad
 S=\{y_i:0<y_i<1\},\qquad q=|S|.
\]

Then the common coefficient field is \(K=\mathbb Q(a,b)\), it is finite over \(\mathbb Q\), and \(V^2=K\). More precisely,

* If \(a\ne b\), then \([K:\mathbb Q]\le q(q+1)/2\).
* If \(a=b\), then \(V=K\) and \([K:\mathbb Q]\le q+1\).

No bound is imposed on degrees, gaps, zero prefixes, the number of unit entries, or multiplicities on the right.

## Original coordinates and complementary weights

Every coefficient is at most one, by pairing it with the other leading coefficient. The coefficients of \(A\) outside \(p,r\) therefore belong to \(\{0,1\}\). This proves the field identification by [the common-field lemma](field-and-prefix.md). The coefficient dimension of \(A\) is at most 3, and at most 2 if \(a=b\). The power theorem gives \(V^2=K\) and, in the equal case, \(V=K\). As \(V\) is spanned by \(\{1\}\cup S\), this proves the equal case in full.

Let \(f=1-a,\ g=1-b,\ \Delta=r-p>0\). We need \(f\in S\) and an occurrence \(y_j=g\) at the **greatest** strict fractional index of \(B\).

Remove the two lowest monomials separately. The two new constant terms are positive, at most one, and have product one, so both are one. Their binary product is the old product with its initial zeros removed. At the first strict fractional index on either side the row contains a positive fractional term. Every interior nonzero term would be a unit paired with a unit, exceeding the remaining capacity. The end terms must therefore sum to one and both be fractional. Reversing both normalized factors at their respective full degrees preserves their unit constant and leading coefficients, and gives the corresponding last-index assertion. Undoing the two independent shifts preserves the order and values on each side. Thus the two contact statements hold for the original \(B\). This argument uses R17 normalization and the two end lemmas of R27.

## The actual shifted rows

The row at \(p+i\) is a binary number. After subtracting contributions from unit coefficients of \(A\) it gives, for every \(i\ge0\),

\[
 D_i=a y_i+b y_{i-\Delta}\in V,\qquad
 R_i=f y_i+g y_{i-\Delta}=y_i+y_{i-\Delta}-D_i\in V.
\]

In particular these rows hold past the degree of \(B\). With \(j\) the last fractional index, \(y_{j+\Delta}\) is zero or one. Subtract \(f y_{j+\Delta}\in V\) from \(R_{j+\Delta}\) to obtain \(g^2\in V\).

## Eliminating quadratic generators

Suppose \(a\ne b\), so \(g\ne f\). Set \(E=S\setminus\{f\}\). Let \(M\) be the rational span of
\[
  \{1\}\cup S\cup\big(\{xy:x,y\in E\}\setminus\{g^2\}\big).
\]
This contains \(V\) and every product of two elements of \(E\), including the previously recovered square. In particular \(g y_i\in M\) whenever \(y_i\ne f\), including out-of-range slots.

In the row \(R_j=fg+g y_{j-\Delta}\), the lagged coefficient might itself equal \(f\). In that case \(2fg\in V\) and multiplication by the rational \(1/2\) gives \(fg\in M\). In all other cases subtract \(g y_{j-\Delta}\in M\). Hence \(g y_i\in M\) for every index, and \(f y_i=R_i-g y_{i-\Delta}\in M\). All pairwise products of coefficients of \(B\) now belong to \(M\). Rational bilinearity yields \(K=V^2\subseteq M\).

There are at most \(q(q-1)/2\) unordered products with repetition in \(E\). The number \(g^2\) occurs there since \(g\in E\), so erasing **its value** reduces that finite set's cardinality by exactly one, even when two product expressions agree. Taking the union with \(\{1\}\cup S\) therefore gives
\[
 [K:\mathbb Q]\le (q+1)+q(q-1)/2-1=q(q+1)/2.
\]
This is \(q+1\) below the unrestricted count of all degree-two products from \(q+1\) named generators. No linear independence of these generators is needed.

## A direct check of the square argument

The shifted rows also give an independent route to stability. For \(i,j\ge0\),
\[
 D_i y_j-D_{j+\Delta}y_{i-\Delta}
 = a(y_i y_j-y_{i-\Delta}y_{j+\Delta})\in V^2.
\]
Induct on \(i\), keeping \(j\) arbitrary, with the negative-index convention. This yields \(a y_i y_j\in V^2\) and then \(b y_i y_j\in V^2\) by the row \(D_{i+\Delta}y_j\). When \(a=b\), induction in \(D_i\) instead gives \(a y_i\in V\). Extending from these generators by linearity gives the needed stability, and the field argument in the preceding note applies. The Lean module Shift30 verifies both generator calculations. The public proof obtains the field equalities through the more general prefix theorem.

If more fractional positions carry the same two values, \(D_i\) would have additional shifted summands. Only the general power consequence has been proved here for that situation. The theorem imposes necessary conditions on a putative factorization and makes no existence assertion.
