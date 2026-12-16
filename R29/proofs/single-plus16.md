# A product support bound for one fractional position

## Theorem

Let \(A,B\) be monic, coefficientwise nonnegative real polynomials. Suppose \(AB\) has only zero and one as coefficients and exactly one **position** of \(A\) has coefficient strictly between zero and one. Denote this coefficient by \(u\), its algebraic degree by \(n=[\mathbb Q(u):\mathbb Q]\), the number of **distinct** coefficients strictly between zero and one in \(B\) by \(q\), and the number of nonzero coefficients of \(AB\) by \(s\). Then
\[
                  s\ge q+16\ge\max(26,3n+11).
\]
There is no restriction on the initial zeros or on the gaps of either factor. The theorem also holds with the two factors exchanged. See [Strict29](../lean/Strict29.lean).

## Normalization and degree

Extract the lowest powers of \(X\) from both factors. This translates supports and preserves all the data in the conclusion. Pairing any coefficient with the opposite leading term bounds it by one. After the shift the two strictly positive constant coefficients multiply to one, so each is one. Write
\[
 A=P+uX^p,\quad P=\sum_{i\in U}X^i,\quad d=\deg A,\quad D=\deg B.
\]
Here \(U\) is the set of unit positions, \(K=|U|\ge2\), \(0,d\in U\), \(0<p<d\) and \(p\notin U\). Set \(b_i=[X^i]B\), extended by zero outside the support, including at negative indices. Write \(Y=\operatorname{supp}B\), \(F=\{i:0<b_i<1\}\) and \(m=|Y|-|F|\).

We use the project's earlier single-fraction results. R21 gives \(n\ge4\). R26 gives \(q\ge\max(10,3n-5)\). In particular \(D>0\) and \(m\ge2\). These are proved theorems in the imported environment. The exact interfaces are listed in the [audit](../logs/audit.txt).

The key length bound is
\[
       d+D\ge nd,\qquad D\ge3d,\qquad K\le3\ \Longrightarrow\ D\ge4d.       \tag{1}
\]
Indeed \(u\) is an algebraic integer since the roots of \(A\) are roots of the monic integer polynomial \(AB\). Polynomial division puts \(B\) in \(\mathbb Q(u)[X]\). Each conjugate \(P+u'X^p\) divides \(AB\) over a splitting field. Two distinct such polynomials are coprime because their difference is a nonzero scalar multiple of \(X^p\) and their constant terms are one. Their product has degree \(nd\). In Lean we use the equivalent R21 divisibility identity and the leading degree computation for its integer norm polynomial.

For the last assertion of (1), the previous quartic geometry theorem of R22 says that if \(n=4\), one can choose the orientation with \(p<d-p\), in which \(P\) is reciprocal and its first positive position \(a\) satisfies \(2a\le p\). Then \(0,a,d-a,d\) are four different units. Reversing a factor through its own degree permutes its unit positions. Thus \(K\le3\) gives \(n\ge5\). This is the proof in [Length29](../lean/Length29.lean). A variant avoiding the quartic input specifically for the counting argument is given at the end.

## Two ways of increasing the count

At any occupied exponent the convolution has total mass one. A unit pair is the only positive pair at its sum. Hence the \(Km\) unit sums are distinct and disjoint from \(p+Y\), whose elements have a contribution strictly between zero and one.

At row \(p\), each term from a positive unit of \(A\) would involve a column below \(p\). Those columns are binary by induction on the exponent in \(AB=PB+uX^pB\). Any positive such contribution would saturate the row despite \(u b_0>0\). Thus \(b_p=1-u\), and \(p\) is the first fractional column.

Call \(z\) an extra index if \(b_z=0\) and \(p+z=i+j\) with \(i\in U,\ j\in F\). Such a sum is occupied, is not a unit sum and lies outside \(p+Y\). Every \(i\in U\setminus\{0\}\) is an extra index since the unit pair \((i,0)\) forces \(b_i=0\) and \(b_p=1-u\). For any set \(Z\) of extra indices,
\[
                   s\ge Km+m+|F|+|Z|.                                \tag{2}
\]
On the other hand any \(W\subseteq F\) satisfies
\[
                  |F|\ge q+|W|-|\{b_i:i\in W\}|,                       \tag{3}
\]
by counting new values outside \(W\). These estimates may be added without any disjointness assumption between \(Z\) and \(W\). They count different quantities.

For \(K\ge3\) we construct lists \(Z,W\) in each orientation, each index strictly below \(D/2\), with every coefficient at an index of \(W\) in \(\{u,1-u\}\). The reversed polynomials are taken through \(d,D\) respectively, so the fractional position becomes \(d-p\). Each index \(z\) from the other end corresponds to \(D-z\) in the original coordinates. The extra-sum condition is preserved because the sum \((d-p)+z\) corresponds to \(p+D-z\). Thus the two lists of each kind are disjoint when combined. If \(|Z|+|W|\ge N\) in each orientation, (2) and (3) give
\[
                 s\ge q+(K+1)m+2N-2.                                 \tag{4}
\]
This step is formalized in [Fresh29](../lean/Fresh29.lean) and [Ends29](../lean/Ends29.lean).

For \(K\ge4\) take \(Z=U\setminus\{0\}\) and \(W=\{p\}\). By (1) they lie in the required half. With \(N=K\), (4) gives at least \(q+4K\).

## Three units

Let \(U=\{0,w,d\}\) and \(v=d-w\). The unit row \(w\) forces \(b_w=0\). In row \(p+w\) the unit at \(w\) reads \(1-u\), the fractional term reads zero, and any column read by \(d\) is below \(p\), thus zero if present in this row. Hence \(b_{p+w}=u\). In row \(p+d\), since \(b_d=0\),
\[
                       b_{p+d}+b_{p+v}=u.                              \tag{5}
\]
Start with \(Z=\{w,d\}\), \(W=\{p,p+w\}\). We gain a fifth entry in one of these lists.

* If \(b_{p+d}=u\), add \(p+d\) to \(W\).
* Otherwise \(0<b_{p+v}<1\). For \(v\ne w\), the unit pair \((d,0)\) forces \(b_v=0\) by considering \((w,v)\). The index \(v\) is extra via the fractional cell \((0,p+v)\), and differs from \(w,d\).
* If \(v=w\), equation (5) forces \(b_{p+d}=0\). Here \(p<2w=d\). Row \(2p\) has the contribution \(u(1-u)\), and the two shifted ordinary slots are binary. To see this, the \(d\) slot is below \(p\). The \(w\) slot is also below \(p\) if \(p<w\). If \(p>w\), then \(b_{p-w}=0\) by saturation at row \(p\), and at row \(2p-w\) the fractional slot vanishes while all positive-unit shifts are below \(p\). This proves the binary assertion. Consequently \(b_{2p}=1-u(1-u)\in(0,1)\). Now \(p+d\) is extra via \((d,2p)\). This is also the earlier R22 near-double lemma used in Lean.

All indices are strictly below \(2d\), so (1) permits the same construction from the other end. With \(N=5\), (4) gives \(s\ge q+4m+8\ge q+16\). This proof covers arbitrary \(m\), including \(m=2\). See [Middle29](../lean/Middle29.lean) and [Three29](../lean/Three29.lean).

## Two units

Now \(U=\{0,d\}\), and all rows satisfy
\[
                      b_i+u b_{i-p}+b_{i-d}\in\{0,1\}.
\]
For all \(k\ge1\) with \((k-1)p<2d\), put \(a_k=b_{kp}\) and \(v_k=b_{d+kp}\). Then \(a_0=1\), \(v_0=b_d=0\) and
\[
 b_{kp-d}=0,\qquad 0<a_k=1-u a_{k-1}<1,\qquad v_k=1-a_k-u v_{k-1}.         \tag{6}
\]
For the induction suppose \(b_{(k-1)p-d}=0\) and \(a_{k-1}>0\). The initial zero here is \(b_{-d}=0\). If \(kp-d\ge0\), the fractional slot in that row is zero and \(kp-2d<p\), so the last slot is binary. Therefore \(b_{kp-d}\) is binary by nonnegativity. At row \(kp\), \(u a_{k-1}>0\) excludes one, leaving zero. This also proves the formula for \(a_k\). At \(d+kp\), the contribution \(a_k>0\) forces total mass one and gives the formula for \(v_k\). The argument admits any number of internal units in \(B\).

Each of \(p,\ldots,kp\) at positive multiples of \(p\) is in \(F\) but outside \(d+F\). Together with \(d+F\) these positions are distinct occupied sums, all outside the \(2m\) unit sums. Thus
\[
                           s\ge 2m+|F|+k.                             \tag{7}
\]
See [Ternary29](../lean/Ternary29.lean) and [Starts29](../lean/Starts29.lean).

Equation (6) gives \(v_2=u(1-2u)\ge0\). Since \(n\ge4\), \(u\ne1/2\), and hence \(0<u<1/2\). The values through order four, wherever defined, satisfy
\[
             0<v_2<v_4<v_3<v_1<a_1<a_3<a_4<a_2<1 .
\]
Indeed the consecutive differences from left to right are
\[
 u(1-2u),\quad u^3(3-4u),\quad4u^4,\quad u^2(2-3u),\quad1-2u,\quad
 u^2(1-u),\quad u^4,\quad u^3(1-u),\quad u(1-u).
\]
The same numerical labels occur in the opposite orientation when the row range permits. The two occurrences of \(a_k\) lie at \(kp,D-k(d-p)\), and those of \(v_k\) at \(d+kp,D-d-k(d-p)\). Respective coincidences would require \(D=kd\) and \(D=(k+2)d\). In addition \(D=(k+1)d\) is impossible because \(v_k\) would coincide with the reversed \(a_k\).

If both directions reach \(t=3\), then \(D\ge4d\) and the cross comparison at \(k=3\) excludes \(4d\). All three \(a\)-values and \(v_1,v_2\) are doubled. If both directions reach \(t=4\), the comparison at \(k=4\) also excludes \(5d\). All four \(a\)-values and \(v_1,v_2,v_3\) are doubled. Thus \(|F|\ge q+2t-1\) by (3). [Doubles29](../lean/Doubles29.lean) proves the count by adding distinct doubled values in increasing order. [PairedRows29](../lean/PairedRows29.lean) verifies the real positions and the cross comparisons.

Reverse if necessary so \(2p\le d\). The equalities \(2p=d\) and \(3p=d\) contradict the zero in (6) at \(b_0\). If \(3p<d\), (7) permits \(k=7\) and both directions reach \(t=3\). If \(3p>d\), we have \(4p<2d\) and \(3(d-p)<2d\), permitting \(k=5\) and \(t=4\). In either case \(s\ge 2m+q+12\ge q+16\).

This proves every normalized case. Removing the initial shift does not change \(s\) or \(q\). The R26 bound gives the claimed second inequality. [Support29](../lean/Support29.lean) and [Strict29](../lean/Strict29.lean) implement this last step.

## Independent check of the separation step

Here is a paper alternative using \(n\ge4\) without the quartic shape assertion. If \(D=3d\), then \(n=4\) and the product is exactly the monic conjugate product by equality of degrees. When there is any interior unit, choose the orientation in which one interior unit precedes the fractional position. The first positive unit is then the first positive exponent of every conjugate. Its coefficient in the product is 4, a contradiction. Thus \(D>3d\) for the three-unit case. In that case the largest possible indices in the two constructions are \(d+p\) and \(d+(d-p)\). Their sum is \(3d<D\), enough for disjointness without requiring both lists to lie below the midpoint. For two units the comparison of \(v_2\) with the reversed \(a_2\) already excludes \(D=3d\). The rest of the count applies unchanged. The Lean proof uses (1), which gives convenient separate half-intervals.
