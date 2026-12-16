# A coefficient inner product and the last two cubic tables

Green28-Research · R38 · Local research note for review

Write $[i]F$ for the coefficient of $X^i$. A binary polynomial has coefficients in $\{0,1\}$, including at gaps in its support. All polynomials have finite support. No upper bound on the number of representations of a sum or difference is assumed.

## 1. An integer factor lemma

**Lemma.** Suppose $D,R,P,Q\in\mathbb Z[X]$, $DR=PQ$, and $P,Q$ are binary. Then
\[
\langle D,R\rangle=\sum_{i\ge0} D_iR_i\ \ge 0 .
\]
The signs of the coefficients of $D,R$ are unrestricted. The product $PQ$ need not be binary.

**Proof.** The case $D=0$ is immediate. Split the divisibility $D\mid PQ$ in the unique factorization domain $\mathbb Z[X]$. Distribute the prime powers of $D$ between the divisors of $P$ and $Q$, absorbing the unit in either divisor. This yields
\[
D=fg,\quad P=fh,\quad Q=gt,\quad R=ht
\]
with integer polynomials. The last equality follows by cancellation of $D$. Equivalently one may use the decomposition monoid lemma `exists_dvd_and_dvd_of_dvd_mul`, including the case of a zero product.

Choose a **common** width $m$ at least the four degrees. Write $E^*=X^mE(X^{-1})$ for the four pieces and use width $2m$ on products. This retains padding, even when a constant term vanishes or the actual degrees differ. Put
\[
Z=fh^*+tg^*.
\]
Then $Z(1)=P(1)+Q(1)$ and
\[
 ZZ^*=PP^*+QQ^*+DR^*+RD^*.
\]
Indeed $Z^*=f^*h+t^*g$, so the two cross terms have unreversed factors $fg$ and $th$. Extract degree $2m$. The binary diagonal terms give $P(1)+Q(1)$, whence
\[
2\langle D,R\rangle=\sum_{i=0}^{2m}(Z_i^2-Z_i)\ge0.
\]
Every $Z_i$ is an integer. This last inequality cannot be inferred just from reality of the coefficients. This proves the lemma. □

**Consequence on paper.** All the correlations $\sum_i D_{i+k}R_i$ are nonnegative as well. For $k\ge0$ replace $R,Q$ by $X^kR,X^kQ$. For the other sign, interchange $D,R$. The formal proof uses only the unshifted statement. Equality there means precisely that the constructed $Z$ is binary. For example $D=1+X$, $R=1-X+X^2$, $P=1$, $Q=1+X^3$ give zero inner product.

**Boundary.** Replacing the hypothesis on $P,Q$ by $DR$ having nonnegative integer coefficients fails. For $D=1-X+3X^2+X^3$ and $R=1+3X+X^3$ the product has coefficient list $(1,2,0,11,2,3,1)$ and the inner product is $-1$.

## 2. The real-polynomial statement

**Theorem.** Let $0<a<1$, $a^3+a^2=1$. Let $A,B\in\mathbb R[X]$ be monic and coefficientwise nonnegative, with $AB$ binary. Assume
\[
 A_i\in\{0,1,a\},\qquad
 B_i=w_i-aq_i+a^2r_i,\qquad w_i,r_i\in\mathbb Z,\quad q_i\in\{0,1\}.
\]
These coordinates may vary with $i$. Then $A,B$ are binary.

In particular, the second factor can use **any subset**, with arbitrary repetitions, of
\[
\{0,1,1-a,2a^2-1,a^2,1-a+a^2\}.
\]
This allows both extra weights from entries 4 and 5 of the fixed remaining list in the same factor. Examples of permitted numbers outside this union include $4a^2-2$. Indeed $3/4<a<4/5$ by monotonicity and evaluation of the cubic, and the basis below distinguishes its coordinates. The theorem rules out nonbinary factorizations satisfying these hypotheses.

**Normalization.** Each coefficient is at most one by pairing it with the opposite leading coefficient. Remove the lowest powers of $X$ from the two factors. The product stays binary and its constant coefficient is nonzero, hence one. Both new constant coefficients are therefore one. The hypotheses on the coefficient sets persist under this shift. Below we write $A,B$ for this normalized pair.

Write $A=U+aV$ with disjoint binary indicators. The cubic $T^3+T^2-1$ has no rational root, so $1,a,a^2$ are independent over $\mathbb Q$. Use $B=W-aQ+a^2R$ with the integer coordinates of the theorem. In particular $W_0=1$, $Q_0=R_0=0$, and $U_0=1$. Zero coefficients have zero coordinates. The notation $D=W-Q$ here differs from the R34 system field `b.D`, which equals $W$ for these entries.

**Coordinate equations.** Suppose $V\ne0$. Since $a^3=1-a^2$ and the product is rational,
\[
 UQ=VW,\qquad UR=V(Q+R).
\]
Multiplying the first identity by $R$ and the second by $Q$, then cancelling $V$, gives
\[
                   DR=Q^2. \tag{1}
\]
These identities read complete convolutions. In particular there is no step assuming that indices are multiples of the first nonunit position.

**The box constraint.** For a coefficient set $d=w-q$, $s=(1-a)q$, $b=a^2$. We have $0\le s<1/2$ and $b>1/2$ since $(1+a)a^2=1$ and $0<a<1$. Thus
\[
                    0\le d+s+br\le1 .
\]
If $d<0$, then $r>0$. If $d>0$, then $r<0$ or $(d,r)=(1,0)$. If $d=0$, then $r\in\{0,1\}$. In every case $dr\le0$. Equality forces both $d,r$ to be binary digits.

**Separation.** Apply the lemma to (1), taking both binary inputs equal to $Q$. Since every $D_iR_i$ is nonpositive, each must vanish. It follows that $D,R$ are binary. This step is the only use of the box constraint in the normalized argument.

**Rigidity of a binary square.** Let $p$ be the first position of $V$. From $UQ=VW$ we see that $Q$ starts in degree $p$ with a one. By (1) and $D_0=1$, $R$ starts in degree $2p$ with a one. Set
\[
           L=X^{2p}D,\qquad M=X^pQ,\qquad N=R.
\]
These three binary polynomials start at $\ell=2p$ and $LN=M^2$. In fact $L=M=N$. Otherwise take the first index $i$ where the three digits are not all equal. Compare degree $i+\ell$ in $(L-M)N=(M-N)M$. The two differences vanish below $i$, giving $L_i-M_i=M_i-N_i$. Binary digits force all three equal, a contradiction. Thus $Q=X^pD$.

**End of proof.** Substitute into the first coordinate equation and cancel the nonzero $D$. This yields
\[
                    X^p U = (1+X^p)V.
\]
At $2p$, the left side is $U_p=0$ by disjointness, while the right side is $V_{2p}+V_p\ge1$. Hence $V=0$. Returning the initial shifts shows the original $A$ binary. For completeness, if a monic binary $A$ has a nonnegative real cofactor $B$ with $AB$ binary, read coefficients from the top. In degree $\deg A+i$, all contributions other than $B_i$ are nonnegative integers by descending induction on $i$. Hence $B_i$ is a nonnegative integer at most one. This finishes the proof. □

## 3. Two routes to the catalogue

In the two finite tables let $Y,H,J$ denote the indicators of $1,1-a,2a^2-1$. Let $K_4,K_5$ denote those of $a^2,1-a+a^2$. Indicators on the right are mutually disjoint. Then
\[
 Q=H+K_5,\quad D=Y-J,\quad R=2J+K_4+K_5,\quad
 \langle D,R\rangle=-2J(1).
\]
R34's `Trace.next_joint` forces a position of $J$ in either original table when $V\ne0$. This gives the short contradiction in `Both38`. The proof in `Mixed38` instead uses binary-square rigidity and covers the union without a jump hypothesis. Section 2 supplies a self-contained proof of both original entries. The alternative [counting argument](fifth.md) for entry 5 also avoids the integer inner product lemma.

For all 36 fixed remaining entries, `Green28R38.binary36` in `All38.lean` combines the R34 screen for the other 34 with the argument of `Both38`. The cited external treatment of 123 further entries is not a dependency of this declaration. No assertion of an exhaustive classification of cubic weights is made.

## 4. Precise remaining restriction

For normalized $A=U+aV$ and binary $AB$, $A_0=1$ implies $B_i\in\mathbb Z[a]$ by solving the product equation successively from the constant end. Therefore a nonbinary example with this left palette would have a right coefficient whose linear coordinate in the basis $1,a,a^2$ is outside $\{0,-1\}$. This last reformulation uses the elementary recurrence on paper. The formal theorem takes the coordinate condition as a hypothesis. No bound on this coordinate in arbitrary factorizations is asserted.
