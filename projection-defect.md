# A quantitative form of the projection obstruction

This is a supplementary paper proof from the R42 review. The [main theorem](R42/lean/Weights42.lean) uses the qualitative obstruction proved in [Lean](R42/lean/Projection42.lean). It does not depend on the bounds in this note.

## Statement

Let $U,V$ be binary polynomials with disjoint supports, $U(0)=1$, $V(0)=0$, $V\ne0$ and $\deg V<\deg U$. For integers $k,T,b$ and integer polynomials $D,Q,R$ suppose

$$
R\ne0,\qquad DR=Q^2,\qquad (U-kV)R=VQ,\qquad
\Delta=4b-T^2>0 .
$$

Put $P=D+TQ+bR$ and $m=\lceil\Delta/4\rceil$. The coefficient defect satisfies

$$
E=\sum_i P_i(P_i-1)\ \ge\ \min\{m(m-1)+2,\ 2m+2\}.
$$

Here $m$ is local to this note. Every term in $E$ is a nonnegative even integer. Vanishing is equivalent to $P$ being binary. The bound gives $2,4,8$ for $m=1,2,3$ and $2m+2$ for $m\ge4$.

## A reflected product

Take $t\in\{0,1\}$ with $t\equiv T\pmod 2$, so $\Delta=4m-t$. Let $C$ be the monic gcd of $U,V$ over the integers and set

$$
B=V/C,\qquad A=U/C+((T-t)/2-k)B,\qquad c=\Delta/4 .
$$

The constant coefficient of $C$ is $1$. It divides $1$ and cannot be negative since a monic polynomial with negative constant coefficient has a positive real zero, whereas $U$ has none. Thus $A$ has both endpoint coefficients $1$ and $B$ has first and last nonzero coefficients $1$. Write $a=\deg A$, $r=\min\operatorname{supp} B$ and $s=\deg B$. Then $0<r\le s<a$.

Write $L=U/C-kB$. Since $LR=BQ$ and $DR=Q^2$, we have $DB^2=RL^2$. Coprimality of $L,B$ in the unique factorization domain $\mathbb Z[X]$ gives $B^2\mid R$. With $W=R/B^2$, we obtain $Q=WLB$ and $D=WL^2$. Substitution gives

$$
P=W(A^2+tAB+mB^2).
$$

Use $F^*(X)=F(X^{-1})$ without conjugating coefficients. With $\omega=t/2+\mathrm i\sqrt c$, form the Laurent polynomial

$$
Z=W(A+\omega B)(A^*+\omega B^*)=\sum_i(x_i+\mathrm i\sqrt c\,y_i)X^i .
$$

Then $y_i\in\mathbb Z$ and $x_i\in\mathbb Z+ty_i/2$, since $\omega^2=t\omega-m$. Regrouping gives $Z\bar Z^*=PP^*$, hence

$$
\sum_i |Z_i|^2=\sum_i P_i^2,\qquad |Z(1)|=|P(1)|.
$$

The two extreme coefficients of $Z$ are real and equal to the extreme coefficients of $W$. Also

$$
Y=\sum_i y_iX^i=WJ,\qquad
J=AB^*+BA^*+tBB^* .
$$

The extreme exponents of $J$ are $\pm\max(a-r,s)$. The cross terms supply coefficients $1$ or $2$ there, and $BB^*$ has smaller width in either direction. Thus $Z$ has at least two nonreal coefficients. In particular $n=\sum_i y_i^2\ge2$.

## Two estimates

The triangle inequality for $Z(1)$ is strict because there are nonzero real and nonreal coefficients. It gives

$$
E>\sum_i (|Z_i|^2-|Z_i|)\ge n(m-\sqrt m).
$$

Indeed, real coefficients are integers. When $|y_i|=1$ the squared norm is at least $m$. When $|y_i|\ge2$ use $|Z_i|\ge\sqrt c\,|y_i|$ and $c-\sqrt c/2\ge m-\sqrt m$. The latter follows from $m-c\le1/4$ and $\sqrt m\ge1$.

If $W(1)\le0$, then $P(1)\le0$. The two real endpoints and two nonreal coefficients already give $E\ge2+2m$. Now assume $W(1)>0$. Put $q=W(1)B(1)^2$ and $v=Y(1)$. Here $q$ is a positive integer since $V(1)>0$, and $v\equiv tq\pmod 2$. Evaluation at one gives

$$
P(1)=cq+v^2/(4q),\qquad \sum_i x_i=-cq+v^2/(4q).
$$

Consequently

$$
E=cn+\sum_i(x_i^2+x_i)-\frac{v^2}{2q}
\ \ge\ (m-t/2)n-\frac{v^2}{2q}.
$$

In the sum, integers contribute nonnegatively and half-integers contribute at least $-1/4$. The latter occur at most $tn$ times. **If all nonzero $y_i$ have the same sign, add 4 to this lower bound.** Indeed $Y$ then has no positive real root, so neither does $W$. Both extreme coefficients of $W$ are positive as $W(1)>0$. The corresponding real endpoints of $Z$ each contribute at least 2.

## Completing the bound

Strict positivity and evenness suffice for $m=1$. For $m=2$ the first estimate suffices when $n\ge4$, and for $m=3$ when $n\ge5$. For $m\ge4$ and $n\ge4$ it gives $E> 4(m-\sqrt m)\ge2m$, as required. Only the following cases remain. In each, all nonzero $y_i$ have absolute value one since there are at least two and $n\le4$.

- **$n=2$.** Opposite signs would give a simple zero of $Y$ at one. This is impossible since $W(1)\ne0$ and $J=J^*$ gives $J'(1)=0$. Thus $|v|=2$. The second estimate gives $E\ge 2m-t+4-2/q\ge2m+2$, using $q\ge2$ if $t=1$.
- **$n=3$.** Parity forces $t=1$. For $|v|=1$ the second estimate gives $E\ge3m-2$. For $|v|=3$ the extra 4 gives the same bound. Evenness now suffices.
- **$n=4,m=3$.** For $|v|\le2$, the second estimate gives $E\ge8$. For $|v|=4$, use the extra 4 and $q\ge2$ if $t=1$ to get $E\ge8$.

Finally, for either parity take $U=1+X^3$, $V=X$, $k=(T-t)/2$ and $(D,Q,R)=((U-kV)^2,(U-kV)V,V^2)$. Then

$$
P=1+tX+mX^2+2X^3+tX^4+X^6.
$$

Its defect is $m(m-1)+2$, proving sharpness for $m\le3$.

The bound is also attained for $\Delta=16$. Set $F=1-X^2+X^6$, $G=1+X^2+X^4$, $U=GF=1+X^8+X^{10}$ and $V=XG$. Take $k=T=0$, $b=4$, and $(D,Q,R)=(F^2,XF,X^2)$. The required identities are immediate. Here

$$
P=1+2X^2+X^4+2X^6-2X^8+X^{12},
$$

so $E=2+2+6=10$. This is an example for the abstract integer estimate. It does not give a nonnegative real factorization of a binary polynomial.
