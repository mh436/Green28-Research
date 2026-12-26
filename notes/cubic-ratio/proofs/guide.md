# 证明导航 · Guide to the arguments

[返回总览 · Overview](../README.md) · [论文附录 A · Appendix A](../../../papers/two-four/paper.pdf#page=17) · [检查程序 · Checks](../checks/)

以下按证明的依赖次序排列。各页保留局部记号。例如 [R47 早段递推](r47/chain.md)中的 $D$ 是步长，本页用 $\delta$ 表示这个步长，$D$ 始终表示第一枚的点数跨度。第二枚的正概率种数和每个和的表示数始终不限。

This guide gives the hypotheses and the main arguments in English. The linked calculations are in Chinese. Some pages use local notation. Here $D$ denotes the span of the first die, and $\delta$ denotes a step size. No step bounds the number of probabilities on the second die or the number of representations of any sum.

## 1. 第一枚用两种概率 · Two values on the first die

Translate the least label of each die to zero and divide each set of probabilities by its largest entry. The least and greatest sums each have one representation. Each of the four endpoint weights must be maximal, since replacing a smaller one by a larger one would exceed the common sum probability. In polynomial language,

$$
C=(U+aV)B,\qquad 0<a<1,\qquad C_i\in\{0,1\}.
$$

The binary masks $U,V$ mark the larger and smaller probabilities of the first die. The second die has weights in $[0,1]$. The two factors have both endpoint coefficients equal to one.

**R43.** [Appendix A](../../../papers/two-four/src/beyond.tex) uses integral reflections to constrain the first two coefficients below the leading term of the minimal polynomial of $a$. **Only when the degree is three** does this leave just $a^3+a=1$. For the cubic calculation see [三次归约](r44/cubic-input.md).

**R44.** In this cubic case the smaller-probability labels cannot be symmetric under reflection around their own midpoint. One must distinguish reflecting an integral common factor, which gives a new pair of nonnegative dice, from reflecting the product over conjugates, which guarantees only a binary product. The last step recovers asymmetry of the original labels from autocorrelation.

[双向输入](r44/arrival.md) · [首差](r44/first.md) · [短端单独先到](r44/short.md) · [严格上界](r44/sixth.md) · [镜面对称的排除](r44/reflection.md)

**R45.** Compare the first mismatch between a translated large-weight mask and a small-weight mask at each end. The indices at which the two discrepancies first affect a product coefficient can coincide even when the labels differ. In the three-label case the smaller internal gap satisfies $d<2p-q$, where $p<q$ are the distances of the small labels from the nearer and farther ends.

[配对规则](r45/setup.md) · [两端同时少一项](r45/first.md) · [平方项](r45/square.md) · [同步首差](r45/coordinate.md) · [延迟接触](r45/late.md) · [长端先到](r45/long.md)

三位置的专门计算 · Specialization to three labels — [第一种正差](r45/three.md) · [第二种正差](r45/three-second.md) · [提前到达](r45/three-early.md) · [同时负差](r45/three-negative.md) · [长端单独到达](r45/three-long.md)

## 2. 小概率恰好出现三次 · Exactly three smaller-probability labels

**R46.** From now on assume both the cubic condition and exactly three such labels. Their pairwise distances determine their gaps up to reversal. Combining this with the asymmetry argument makes the common factor reciprocal. In the two surviving cases the large-weight mask $U$ is reciprocal too. We may now compare the actual factors with their simultaneous reflections.

[单端先到](r46/solo.md) · [甲支](r46/first.md) · [乙支](r46/second.md) · [内部单位](r46/inner.md) · [同步比较](r46/sync.md) · [两型表](r46/positive.md) · [I 型](r46/positive-i.md) · [II 型](r46/positive-ii.md) · [共同限制](r46/chain.md)

**R47.** Set $r=q-p$, $b=2r$. The labels are $p,p+S-d,p+S$, and $D=p+q+S$. The cases differ in the first gap. Let $Z_+$ and $Z_-$ mark the ones in the second factor read from the short and long ends of the first die, respectively. Read positions outside the support as zero.

* **I.** $S=b+2d$ and $p\ge 2S-d$. If $U_S=0$, the first positive label of weight one lies at $S<u\le p-d$. If $U_S=1$, the next such label lies at $2S<u\le p-d-S$, forcing $p\ge3S+d+1$.
* **II.** $S=b+d$ and $0<d<r$. Let $u$ be the first label of weight one after $b$. There are exactly two such labels $u,v$ in $[u,u+b)$. For $k=b-(v-u)$ we have $Z_{+,k}=0$ and $Z_{-,k}=1$. These entries refer to opposite ends of the same die. Their indices in a common orientation are $k$ and $M-k$. Also $u\ge3b+\min(b,4d+3)$ and $q\ge2u+d$, which together give the bound on $p$ in the [overview](../README.md).

[两端公式](r47/input.md) · [I 型接触](r47/i-contact.md) · [I 型位置](r47/i-location.md)

[II 型首项](r47/first.md) · [两端配对](r47/ii-pairs.md) · [后继](r47/successor.md) · [早段递推](r47/chain.md) · [首段两项](r47/pair.md) · [方向差异](r47/gap.md) · [第二段](r47/next.md)

[排除短跨度](r47/second.md) · [最早位置](r47/ii-next.md) · [定量余量](r47/margin.md) · [短端补充](r47/ii-short.md)

## 3. 把同一枚骰子的两端合起来 · Coupling the two ends

**The span bound.** Partition the support of $B$ into connected components as in the [overview](../README.md). Different components give disjoint sets of sums. Retain one component and translate it to start at zero. The product is still binary, so all the preceding restrictions apply again. Write $M$ for its span.

Here is the argument in the coprime case. Put $P=1+x^{S-d}+x^S$, $V=x^pP$ and $G=\gcd(U,P)$. Write $B=B_0+aB_1+a^2B_2$ with integer coordinate polynomials, and $T=B_0-B_2$. The two nonconstant coordinates of the product give $UB_1=-VT$ and $UB_2=-VB_1$. For $G=1$ this gives $T=U^2\lambda$ with $\lambda$ integral.

Let $A_0$ be $1$ or $1+x^S$ in I according as $U_S=0$ or $1$, and $1+x^b$ in II. Put $t=\deg A_0$. Then $u$ above is the first exponent of $U-A_0$. The polynomial $H=A_0^2\lambda$ has degree $N=M-2D+2t$. Through degree $u$ it satisfies

$$
H\equiv Z_+-2x^u,\qquad H^*\equiv Z_--2x^u \pmod{x^{u+1}}.
$$

Indeed $T$ agrees with the unit mask before the first small label, and $(A_0/U)^2$ starts with $1-2x^u$. Both unit masks vanish at $u$ since the first die already supplies a unit pair there. Thus both readings of $H$ have their first negative entry at $u$. If $N<2u$, one of those entries would have to be zero or one when read from the other end. Hence $M\ge2D+2(u-t)>2D$.

For $G\ne1$, set $g=\gcd(b,d)$. The [full argument](common.md) shows $G$ divides $W=1+x^g+x^{2g}$. Clearing the denominator gives two readings with kernel $W^2$. Taking finite differences using $(1-x^g)^2W^2=(1-x^{3g})^2$ bounds their overlap and yields $M\ge2D+2(u-t)-9g>2D$. The [quadratic coordinate](quadratic.md) also gives $M\ge 2D+5b-3d$ in II, independently of coprimality.

**Forbidden ratios in II.** Let $e=b+d$ and $\delta=b-2d$. The [extended recurrence](ratios.md) propagates ones of $Z_-$ from $j$ to $j+\delta$ for $0\le j<b+2d$. It starts at zero. A one at $e$ is impossible because two contributions of $a$ would meet. A one at $3r+d$ would exclude every contribution from $U$ at $q+e$ by reflection. The remaining contributions there would sum to a positive integer multiple of $a$, also impossible. Thus $\delta$ divides neither target. The last starting indices needed are respectively $3d$ and $r+3d$, both strictly below the cutoff.

Write $r:d=R:n$ in lowest terms and $m=R-n$. The earlier restriction is $m\ge3$. Divisibility by $\delta$ at the two targets reduces to $2m$ dividing $3n$ or $3m+4n$, respectively. Coprimality rules out $m=3$ with even $n$, and all of $m=4$.

**Limits at R47.** Compatible finite prefixes can be realized at the two ends of a single integer polynomial while producing invalid coefficients in the middle. The [negative controls and open step](limits.md) explain why the length bound alone does not close either case.

**后续进展 · Subsequent work.** [三点排列与反射表](../../three-labels/)排除了 II 型。[R103](../../reflection/)从两型共有的重标签对称性统一排除它们。这里的分类仍为书面推导。The [spacing argument](../../three-labels/proofs/README.md) excludes II. The [new theorem](../../reflection/lean/Dice103.lean) excludes both using symmetry of the heavy labels. The reduction in this guide remains a written argument.
