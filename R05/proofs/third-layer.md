# The third overlap layer

Let a binary polynomial have every coefficient in $\{0,1\}$, zero coefficients included. Fairness quantifies over all monic, coefficientwise nonnegative factorizations in $\mathbb R[x]$. Write $\mathcal F(n)$ for fairness of every binary polynomial of degree at most $n$. For $P=\sum p_i x^i$ put $P_{\le r}=\sum_{i=0}^{r}p_ix^i$ and $P_{\downarrow r}=\sum_{j\ge0}p_{r+j}x^j$.

**Theorem.** Take $g\ge1$, $k=g+3$, $d=2g+3$, $L=3g+3$, $N=L+d=5g+6$. Let $V,W$ be binary of degree exactly $d$ with $V(0)=W(0)=1$. Suppose at least one of $V,W$ is fair and both $V_{\le k}, W_{\downarrow g}$ are fair. Then $F=V+x^LW$ is fair. The Lean theorem proves this implication from $\mathcal F(21)$. A replayed exact finite certificate supplies this numerical input. No bound on the number of terms in either global factor is used.

The windows are $F_{\le k}=V_{\le k}$ and $F_{\downarrow(N-k)}=W_{\downarrow g}$, where $N-k=4g+3$. Each has $k+1$ original coefficient positions. The first coefficients of the latter list can be zero.

## Coefficients and orientations

Write $F=AB$, with both factors monic and coefficientwise nonnegative. Write $a_i,b_j,f_n$ for their two coefficient sequences and the convolution. Each coefficient lies in $[0,1]$, by comparison with the product coefficient involving the leading coefficient of the other factor. Thus $a_0=b_0=1$. A positive summand makes $f_n=1$. A unit summand forces every competing summand there to vanish. A sole positive summand must have both coefficients equal to 1. Once one full factor is binary, monic integer division makes the other integral, and its coefficient bounds make it binary.

First assume $V$ is fair. By using a unit endpoint in a product term, the degree of either factor is at most $d$ or at least $L$. Their degrees sum to $d+L$, so a factor of degree at most $d$ exists. Orient it as $B$. Write $b=\deg B$, $p=d-b$, $M=\deg A=L+p$. Every positive pair satisfies $i+j\le d$ or $i+j\ge L$. If no occupied $i\le d$ has $i+b\ge L$, then $F_{\le d}=A_{\le d}B=V$. Indeed every occupied row starting at or below $d$ ends at or below $d$. The nonzero prefix has leading coefficient 1 since the top of its product with the monic $B$ is binary. Fairness of $V$ finishes this case.

In a crossing, let $s=\max\{i\le d:a_i>0\}$ and $q=d-s$. Applying the gap to the pairs $(i,0),(i,b),(s,j)$ gives
$$
  p+q\le g+3,\qquad
  \operatorname{supp}A\subset[0,p]\cup[g+p,s]\cup[L,M],\qquad
  \operatorname{supp}B\subset[0,q]\cup[g+q,b].
$$
The first inequality follows from $s+b\ge L$. Reflection in the actual full degrees of $A,B$ preserves this crossing and $p$. Its own low-end parameter is $\bar q$. If the displayed containment for $B$ is mechanically reversed, its low width is $b-g-q$. Computing $\bar q$ from the last occupied index of the reflected $A$ is a separate operation. The two numbers can differ.

When $g\le3$ the entire product has degree at most 21. For the remaining cases assume $g\ge4$.

## Equal deficit $p=g$

Here $b=g+3$. The end widths $q$ and $z=b-(g+q)$ sum to 3. In either orientation every occupied index of $A$ lies at most at $g$ or at least at $2g$, by pairing it with $b$.

Let $r\le3$ describe the lower end in the chosen orientation, so $B$ is supported in $[0,r]\cup[g+r,b]$. If $b_{g+r}\in\{0,1\}$, the lower piece $B_{\le r}$ is binary. To see this put $T=A_{\le g}B_{\le r}$. When $b_{g+r}=0$, all terms through $g+r$ come from $T$, because $g+r<2g$, and $T$ has no higher terms. When $b_{g+r}=1$, the pair $(0,g+r)$ occupies all of $f_{g+r}$. A pair in $T$ of that same sum would have first index $g>0$, hence cannot contribute. Thus $T=F_{\le g+r-1}$ in this case. In either case $T$ is a complete binary product with unit constants. Its nonzero prefixes are monic, since the product of their leading coefficients is 1 and both are at most 1. Apply the review's cubic-factor lemma to $B_{\le r}$.

Reverse if necessary to have $r\le1$. When $r=0$ the low coefficient is already 1. When $r=1$, the preceding argument applies if $b_{g+1}=0$. Otherwise $b_2=0$ by the support bands, and $a_2=0$ because $(2,g+1)$ competes with the unit pair $(0,b)$. Hence $f_1=a_1+b_1$, $f_2=a_1 b_1$. If $a_1=0$, then $b_1=f_1$ is a bit. If $a_1 b_1>0$, the product is 1, forcing $b_1=1$. The remaining case has $b_1=0$.

In both width allocations the lower band is binary, including its last position $r$ even if it is missing. At the opposite end of width $3-r$, the possible contaminant has coefficient $b_r$. Apply the same complete-prefix argument there. This handles $0+3$, $1+2$, both reflections and all omissions. Both factors are binary.

## Successor deficit $p=g+1$

Now $b=g+2$ and the two end widths sum to 2. The R04 width-two dichotomy gives a binary short factor or, after reflection in its degree,
$$
 B=1+\beta x^2+x^b,\qquad 0<\beta<1 .
$$
The reflected frame has the same $p,b$ and the same zero interval. The competitor of $(0,b)$ gives $a_{b-2}=0$. Also $a_{b+1}=0$, since an occupied $i$ must satisfy $i\le p$ or $i\ge g+p$, and $p<b+1<g+p$. At degree 1, $a_1=f_1$ is a bit. At $b+1$ the equation is $f_{b+1}=a_1+\beta a_{b-1}$. If $a_1=1$, saturation gives $a_{b-1}=0$. If $a_1=0$, a positive $a_{b-1}$ would give a coefficient strictly between 0 and 1. Thus the top two entries of the prefix $A_{\le p}$, with $p=b-1$, vanish. Consequently
$$
 F_{\le b-1}=A_{\le b-1}(1+\beta x^2).
$$
All positive terms on the right stay at most at $b-1$, and every contribution on the left has $j=0$ or $2$. This nonzero complete binary product would have as leading coefficient a number at most $\beta<1$. This is impossible. The Lean proof uses the already proved cubic prefix rule for the same contradiction. This proof applies to every parity of $b$ under the frame hypotheses.

## Wide end $q\ge g$

The reverse wide-end case uses the same argument in the reflected frame. Put
$$
  u=g+q,\quad t=g+3-p-q,\quad
  D=A_{\downarrow L},\quad G=B_{\downarrow u},\quad E=B_{\le q}.
$$
Here $D,G$ are monic of degrees $p,t$, $p+t\le3$, $s=g+p+t$, and $s+b=L+t$. We claim
$$
 F_{\downarrow (L+u)}=DG .
$$
Indeed a non-upper $A$ index paired with any $B$ has sum at most $s+b=L+t<L+u$. An upper $A$ index paired with a low $B$ has sum at most $L+p+q<L+u$, since $p\le3<g$. This establishes an exact suffix, including any initial zero positions. The R04 quadratic small-factor lemma allowing zero constants applies to at least one of $D,G$. Monic division gives the other. Both are binary.

Write $H=DE$. Its coefficients are in $[0,1]$ by comparison with the full coefficients $f_{L+m}$. For $t<m\le p+q$, $H_m=f_{L+m}$ because a non-upper $A$ index cannot reach that sum, and two upper indices would sum to at least $L+u>L+p+q$. Above $p+q$, $H_m=0$. Also $H_0=D_0$ and $H_p=1$ by its unit summand $D_p E_0$. If $p=0$, $D=1$. For $m\le t\le3<g$ the original $f_m=b_m$, since no positive $A$ index precedes $g$. These observations settle every coefficient except
$$
 (p,t,m)=(2,1,1)\quad\text{or}\quad (1,2,2).
$$
In both cases $q=g$, $s=g+3$, $p+q<s<2g$, and $m=t$.

Write $C_i=a_{g+p+i}$ for the middle row, $0\le i\le t$, with $C_t=a_s>0$. For any $i$ such that $D_i=1$, the unit pair $(L+i,0)$ blocks $(g+p+i,b)$, so $C_i=0$ when that position is in the middle row. If $C_0,\ldots,C_{t-1}$ all vanish then $f_s=C_t=1$ because low-low pairs end at $p+q<s$ and every upper $B$ index exceeds $s$. Therefore $(s,b)$ saturates $f_{L+t}$ and $H_t=0$.

* In the first case $D_0=1$ kills $C_0$, giving the last conclusion. If $D_0=0$, then $H_1=D_1$ is binary.
* In the second case $D_1=1$ kills $C_1$. If $D_0=1$ or $C_0=0$, the last conclusion applies again. Otherwise $D=x$ and $H_2=b_1$. At $g+p+1$ the only possible positive pair is $(g+p,1)$ because low-low pairs end earlier, $C_1=0$, and the upper $B$ interval starts beyond this sum. Thus $f_{g+p+1}=C_0 b_1$. Since $C_0>0$, either $b_1=0$ or the product is 1 and $b_1=1$.

Now $H$ and its monic divisor $D$ are binary, so $E$ is binary. Reading the two pieces $E,G$ recovers all of $B$. This argument uses the width budget in just the two exceptional coefficients, and requires no window fairness in this branch.

## Closing the partition and reflecting the windows

If $p\ge g+2$, invoke the independent review's large-deficit lemma (total end width at most one). For $p,q,\bar q<g$, suppose every occupied $j$ of $B$ satisfies $j\le q$ or $b-j\le\bar q$. The review's narrow-ends lemma uses the two original fair windows and complete products with a cubic factor. This settles the peripheral cases for all $g\ge4$ without a finite-degree input.

If an occupied $j$ belongs to neither end, R04's coefficient-preserving packing theorem applies to the *actual* product. With $h=3$ its packed total degree is at most $7h=21$. Its hypotheses require the forward and reflected crossing geometries, a positive central coefficient and the strict inequalities $q<j,\ \bar q<b-j$, all of which have just been obtained. Its input $\mathcal F(21)$ gives both factors binary. This argument also works without checking whether the inner block endpoints are occupied. The four support-representative counts from the review play no part in this proof. [R04 packing theorem](https://github.com/mh436/Green28-Research/blob/de51ed1e6f27ccba2ecca66b8fd4416e82176f73/R04/lean/BandPacking.lean)

Finally, if the given fair whole block is $W$, reflect the full product to $W^*+x^LV^*$, with the blocks reversed in width $d$. The fixed-width involution $R_k(P)=x^kP(x^{-1})$ on $\deg P\le k$ exchanges each relevant low prefix of a reversed block and the opposite high window. This identity uses the prescribed $k+1$ positions, including zeros. Fairness transfers by the R03 fixed-width reflection theorem (monomial factors can be stripped), and a second full reflection gives fairness of $F$.

## Degree transfer

Assume $\mathcal F(K)$ as well as the established $\mathcal F(21)$. With $0<d<L$, $2K\le d+3$, $2d\le L+K$, and the same exact binary blocks and choice of fair whole block, the product is fair with no separate window tests. Set $k'=\max(0,2d-L)\le K$. If $2k'\le d+2$, R04's transfer applies with $k'$. Otherwise integrality gives $d=2k'-3,\ L=3k'-6,\ k'\ge4$. Both windows have degree at most $k'$, so $\mathcal F(K)$ supplies their fairness. For $K\ge21$, its input automatically supplies $\mathcal F(21)$ as well. [Lean corollary](../lean/ThirdTransfer.lean)
