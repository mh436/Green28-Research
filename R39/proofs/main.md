# A single weight satisfying a monic integral cubic

## Statement

Let $0<a<1$ and let $f(Y)=Y^3+kY^2+mY+l$ with $k,m,l\in\mathbb Z$ and $f(a)=0$. Suppose $A,B$ are monic, coefficientwise nonnegative real polynomials and $F=AB$ is binary. Assume

* $A_i\in\{0,1,a\}$ for every $i$.
* For each $j$ there are $w,r\in\mathbb Z$ and $q\in\{0,1\}$ with $B_j=w-aq+a^2r$.

Then both factors are binary. The weight $a$ can be repeated arbitrarily. The cubic need not be irreducible. Both factors may have initial zero terms. [Lean statement](../lean/AllCubic39.lean)

## The nonreal conjugate

Suppose a nonbinary factorization exists. If $A$ is binary, integrality of its cofactor and the coefficient bound already give the conclusion. Thus $a$ occurs in $A$. Each coefficient of a monic factor of $F$ is integral over $\mathbb Z$. The field $K=\mathbb Q(a)$ is a number field. If all its embeddings into $\mathbb C$ are real then R21 applies directly to $A$. So some embedding takes $a$ to $z$ with $\operatorname{Im}z\ne0$. A real embedding on the generator is real on the field. The three numbers $a,z,\overline z$ are distinct roots of $f$. In particular $1,a,a^2$ are rationally independent. [Embedding argument](../lean/Embedding39.lean) · [Independent coordinates](../lean/Conjugate39.lean)

Write
$$
H(x)=x^2+(k+a)x+m+ka+a^2=(x-\operatorname{Re}z)^2+(\operatorname{Im}z)^2.
$$
This quotient of $f$ by $Y-a$ is strictly positive on the real line. Its values at $-a$ and $-1-a$ give $m+a^2>0$ and $1+m-k+a+a^2>0$. Since $f(0)<0<f(1)$ we have $l<0<1+k+m+l$. Integrality gives $m\ge0$ and $m+k\ge1$. For
$$
b=m+a^2,\qquad c=k-a
$$
we obtain $-b<c<1+b$. Indeed $b+c\ge1-a+a^2>0$. [Parameter bounds](../lean/AllCubic39.lean)

## From the actual product to integer masks

Multiplying any coefficient by the other factor's leading unit shows that it is at most one. Remove the lowest powers of $X$ from both factors. The shifted product is binary and has constant one. Thus the shifted factors have constant one. Call them $A,B$ again. Choose
$$
A=U+aV,\qquad B=W-aQ+a^2 R.
$$
Here $U,V$ are disjoint binary masks, $Q$ is binary, and $W,R$ are signed integer polynomials. Choose zero coordinates beyond the degrees and the constant coordinates $U_0=W_0=1$, $V_0=Q_0=R_0=0$. These choices are compatible with the hypotheses.

Expanding $AB$ and substituting $a^3=-ka^2-ma-l$ gives
$$
F=UW-lVR,\qquad UQ=V(W-mR),\qquad UR=V(Q+kR).
$$
The last two equations follow by rational independence at each index. Put $D=W-mR-kQ$. Then
$$
VD=(U-kV)Q,\qquad (U-kV)R=VQ.
$$
Multiplication followed by cancellation of $V\ne0$ gives $DR=Q^2$. At the first occupied index $p$ of $V$ one has $p>0$ and $V_p=1$. The identity $UQ=V(W-mR)$ gives $Q_j=0$ below $p$ and $Q_p=1$ since $U_0=(W-mR)_0=1$. Similarly $D_0=1$ and $DR=Q^2$ imply $R_{2p}=1$. [Coordinate lifting](../lean/Coordinate39.lean) · [First entries](../lean/Mask39.lean)

## Two uses of the integer inner product

For integer polynomials $D,R$ with $DR=Q^2$ and $Q$ binary, R38 gives $\langle D,R\rangle=\sum_i D_iR_i\ge0$. See the [quantitative argument](correlation.md).

At each position write $d=D_i$, $q=Q_i$, $r=R_i$. The actual weight condition gives
$$
0\le d+cq+br\le1.
$$
Since $b>0$ and $-b<c<1+b$, two strictly positive integers $d,r$ give a value greater than one. Two strictly negative integers give a value less than zero. Hence $dr\le0$ everywhere. The inner product inequality forces $dr=0$ everywhere. In particular $d=0$ wherever $r\ne0$.

Suppose first $m\ge1$. Now $b>1$. At $2p$ the weight is $cq+b\le1$, forcing $q=1$ and $c<0$. At any position with $r\ne0$, the inequalities $0\le cq+br\le1$ force $q=1$ and $r=1$. Negative $r$ makes the expression negative, and $r\ge2$ gives at least $2b+c>b>1$. Thus $Q-R$ is binary. Apply the same inner product inequality to
$$
(D-2Q+R)R=(Q-R)^2.
$$
On every occupied position of $R$ the new product of corresponding coefficients is $-1$, and elsewhere it is zero. This contradicts $R_{2p}=1$. This step allows $D$ to have negative coefficients. For example the coordinates $w=q=1,r=0$ at $k=2$ give $d=-1$. [Two inner products](../lean/Correlation39.lean) · [Local inequalities](../lean/Boxes39.lean)

## The two edge cubics

Suppose $m=0$. The bounds imply $1\le k<1+a+a^2<3$ and $-1-k<l<0$.

* For $k=1$, necessarily $l=-1$. The theorem is R38's `binary_linear`.
* For $k=2$, $l=-1$ is impossible since $Y^3+2Y^2-1=(Y+1)(Y^2+Y-1)$, contrary to rational independence. It remains to consider $Y^3+2Y^2-2$.

In the remaining case $b=a^2$ can be less than one. The first inner product still gives $dr=0$. At $r=0$ one has $w\ge0$ from $w-aq\ge0$. At $r\ne0$ we have $w=2q\ge0$, and if $r<0$ then $q=1$ by the lower bound on the actual weight. Hence every negative position of $R$ has $W_i=2$.

If $i$ were the first such position then $(VR)_i\ge0$ since $V_0=0$ and $V$ is nonnegative. Also $(UW)_i\ge U_0W_i=2$. The exact constant coordinate $F=UW+2VR$ violates $F_i\le1$. Thus $R$ is nonnegative. But then $F_{3p}\ge 2V_pR_{2p}=2$, again impossible. [Delayed nonnegativity](../lean/Edge39.lean) · [Exact constant coordinate](../lean/EdgeMask39.lean) · [Real factorization](../lean/EdgeReal39.lean)

This proves the stated result. The hypotheses are imposed on coefficients of the original factors. Exchanging $A,B$ gives the other orientation.

## Infinitely many weights

For example $f_m(Y)=Y^3+Y^2+mY-1$ has a unique root in $(0,1)$ for every integer $m\ge1$ by monotonicity and the endpoint signs. The only possible rational roots are $\pm1$, and neither is a root. These cubics are irreducible, and different $m$ give different roots by subtraction. This illustration is a paper argument. The Lean statement accepts each such root directly.
