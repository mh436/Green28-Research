# Correlation of signed integer factors

For an integer polynomial $P$ put $E(P)=\sum_i p_i(p_i-1)$. This is nonnegative, with equality precisely for binary coefficients. For arbitrary integer polynomials satisfying $DR=PQ$ we have
$$
2\langle D,R\rangle + E(P)+E(Q)\ge0.
$$
In particular $DR=Q^2$ implies $\langle D,R\rangle\ge-E(Q)$. [Verified inequalities](../lean/Defect39.lean)

When $D=0$ the result follows at once. Otherwise R38's factor splitting over $\mathbb Z[X]$ gives $D=fg,\ P=fh,\ Q=gt,\ R=ht$. Take $M$ at least the four degrees and write $s^*=X^M s(1/X)$ for each of the four factors. Put $Z=fh^*+tg^*$. Its coefficient sum equals $P(1)+Q(1)$. Multiplying by its reflection at $2M$ gives
$$
Z\,\operatorname{rev}_{2M} Z
 = P\,\operatorname{rev}_{2M}P+Q\,\operatorname{rev}_{2M}Q
 + D\,\operatorname{rev}_{2M}R+R\,\operatorname{rev}_{2M}D.
$$
Reading coefficient $2M$ and subtracting $Z(1)$ yields $E(Z)=E(P)+E(Q)+2\langle D,R\rangle$. This proves the bound and characterizes equality by binarity of the patch $Z$ for this splitting. The inequality is formalized. The equality characterization is the displayed calculation on paper.

For binary $P,Q$ the right side of the lower bound is zero. Applying the estimate to $(X^i D)(X^j R)=(X^iP)(X^jQ)$ yields nonnegative correlation at every relative shift $i-j$, including negative shifts. [Verified shifted inequality](../lean/Correlation39.lean)

## Sharpness when the linear coordinate is allowed to equal two

Take
$$
f=1+X^2+X^5,\qquad g=1-X^2+X^4+X^5,\qquad D=f^2,\quad Q=X^4 fg,\quad R=X^8g^2.
$$
Then $DR=Q^2$, $D_0=Q_4=R_8=1$ with those indices minimal, and
$$
Q=X^4(1+2X^5+X^6+X^9+X^{10}).
$$
Exactly one coefficient is two, all others are bits. The overlap of the supports of $D$ and $R$ consists only of index $10$, with $D_{10}=1$ and $R_{10}=-2$. Thus $\langle D,R\rangle=-2=-E(Q)$.

A signed example with the same equality uses $D=(1-X^2)^2$, $Q=X(1-X^2)$, $R=X^2$. The only nonbinary coefficient of $Q$ is $-1$.

Both examples concern integer product identities. Neither supplies a factorization meeting the full real coefficient conditions. Any extension to a cofactor with one exceptional linear coordinate must account for the excess, exploit further restrictions from the actual product, or find another argument.

## Independent tests

The [exact control script](../scripts/controls.py) reconstructs both examples. It checks all $9^4$ ordered quadruples of polynomials of degree at most one with coefficients in $\{-1,0,1\}$. Their seven relative shifts from $-3$ to $3$ give 45,927 tests, including 7,623 binary-right tests. It also checks rational local boxes at $a=i/16$ for $1\le i\le15$, $0\le m\le12$, $-14\le k\le15$, $-14\le r\le14$ and both values of $q$. It enumerates every admissible integer $d$ using exact division. The selected parameter and edge conditions yield 156,324 and 357 local tuples respectively. These rational inputs test the inequalities only. They need not be algebraic weights from the cubic problem.

Both strict walls in the real local sign test are sharp. With $b=2$, the choice $c=-2,d=q=r=1$ gives weight one. The choice $c=3,d=r=-1,q=1$ gives weight zero. In both examples $dr=1>0$. The quotient positivity proof rules out both walls for the nonreal conjugate case.
