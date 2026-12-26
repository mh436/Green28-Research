# Green28-Research

**掷两枚骰子，如果每个可能的点数和出现的概率都相同，能推断两枚骰子各自公平吗？**<br>
**If every attainable sum is equally likely, must both dice be fair?**

我们研究两枚独立的骰子。每枚骰子只取有限个整数点数，允许跳号。若多个面标着同一个数，先把概率相加。“公平”指每个可能点数等概率。[Green 第 28 题](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=16)的一般情形**仍然开放**。

The dice are independent, with finite sets of integer labels. Gaps are allowed. Combine the probabilities of repeated labels. A fair die gives each distinct label the same probability. The general case of [Green’s Problem 28](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=16), also known as **Letac’s dice conjecture**, remains open.

[论文 · Paper](#paper)　[反射定理 · Reflection](notes/reflection/)　[成果表 · Results](#results)　[三次比值 · Cubic ratios](#cubic)　[与前作比较 · Related work](#weights)　[证明与复核 · Verification](#verify)

## 两个主要结果 · Two main results

**R103 · I 型已排除，间距不限。** [中英导读 · Overview](notes/reflection/) · [中文证明](notes/reflection/proof.md) · [定理与公理 · Lean output](notes/reflection/logs/key-theorems.txt)

第一枚骰子恰有两种正概率，小与大之比 $a$ 满足 $a^3+a=1$。较大概率所在的 $m$ 个点数包括首尾，且关于这两端的中点对称。较小概率出现 $k$ 次。若 **$k\le3$ 或 $3m\ge4k$**，则无论怎样选第二枚独立骰子，和都不可能均匀。第二枚的正概率可以有任意多种。

**R103 · Case I is excluded for all spacings.** Suppose the first die has two probability levels in ratio $a$ with $a^3+a=1$. Its $m$ heavier labels include both endpoints and are symmetric about their midpoint. If the number $k$ of lighter labels satisfies **$k\le3$ or $3m\ge4k$**, no independent partner can give a uniform sum. The partner may have arbitrarily many probability levels.

例如，给 $0,3,9,12$ 各赋权重 1，给 $1,5,8$ 各赋权重 $a$，再除以 $4+3a$ 得到概率。重标签关于 6 对称，且 $3m=4k=12$，恰好落在定理的边界。<br>
For example, assign weight 1 to $0,3,9,12$ and weight $a$ to $1,5,8$, then divide by $4+3a$. Reflection about 6 preserves the heavier labels. This example satisfies $3m=4k=12$.

**R42 · 两种对四种。** 若一枚骰子至多有两种正概率，另一枚至多有四种，且所有可能的和等概率，两枚就都公平，每个和都只有一种表示。[证明 · Proof](R42/proofs/two-four.md) · [Lean](R42/lean/Uniform42.lean#L70)

**R42 · Two levels against four.** If one die has at most two distinct positive probabilities and the other at most four, uniformity of the sum forces both dice to be fair. Each attainable sum has exactly one representation. Neither the number of labels nor the number of representations is bounded in advance.

<a name="paper"></a>

### 研究论文 · Research paper

**[Uniform sums of independent dice](papers/two-four/paper.pdf)** · 28 页 · Research draft 5 · 26 December 2026

[中文导读 · Chinese guide](papers/two-four/paper.pdf#page=25) · [分节导航 · Reading guide](papers/two-four/) · [LaTeX 源码 · Source](papers/two-four/src/) · [第四稿 · Draft 4](https://github.com/mh436/Green28-Research/blob/128ab73d781c569d868cc95de81dabe83ef5a672/papers/two-four/paper.pdf)

第 1 页是两种对四种的定理，第 2 页比较相关研究。第 19 页从反射定理和三轻标签推论开始，读者可以直接从这里看新成果。第 25–28 页是中文导读。<br>
The two-by-four theorem opens the paper. Page 2 compares related work. For the new reflection proof, start at [Appendix B, pp. 19–24](papers/two-four/paper.pdf#page=19). The Chinese guide follows on pp. 25–28.

<a name="cubic"></a>

### 不限制第二枚骰子，能推出什么？ · What if the second die is unrestricted?

第一枚骰子恰有两种正概率，记小概率与大概率之比为 $a$。如果和均匀，且 $a$ 是三次代数数，那么 **$a^3+a=1$**，小概率点数集合也不能关于自身首尾的中点对称。这就排除了小概率只出现一次、两次或等间距出现的情形。

Suppose the first die uses exactly two positive probabilities with smaller-to-larger ratio $a$. If the sum is uniform and $a$ has degree three, **$a^3+a=1$** and the smaller-probability labels cannot form a reflection-symmetric set. This rules out one label, two labels and arithmetic progressions.

**三次比值下，小概率至多出现三次的情形均已排除。** 恰好三次时，[早期纸面分类](notes/cubic-ratio/proofs/guide.md)给出两种排列。两种排列的[大概率位置都对称](notes/cubic-ratio/proofs/r46/positive.md)，因此都能直接使用 R103。II 型还有一条[独立的间距证明](notes/three-labels/proofs/r52/close.md)。I 型此前只有必要的[间距界](notes/type-i/)，现在由[同一组卷积读数](notes/reflection/proof.md)统一排除。

**A cubic ratio now requires at least four lighter labels.** With exactly three, the earlier written classification leaves two arrangements. The heavier labels are symmetric in both, so R103 applies to each. Case II also has a separate spacing proof. Case I, formerly subject only to necessary bounds, is now excluded without an upper bound on the span.

**验证边界。** [整数卷积定理](notes/reflection/lean/Dice103.lean)和[多项式定理](notes/reflection/lean/Final103.lean)均已通过 Lean。由代数次数为三推出指定比值和两种排列，仍用前作纸证。未统一解决不对称的重标签、其他次数或 $k\ge4$ 且 $3m<4k$ 的所有情况。

**Scope of verification.** The symmetric-label and polynomial theorems have Lean proofs. The deduction from algebraic degree three to the specific root and two arrangements uses written arguments. Arbitrary asymmetric heavy sets, other degrees and the entire range $k\ge4$ with $3m<4k$ are not settled by this argument.

[比值与分类 · R43–R47](notes/cubic-ratio/) → [II 型 · R48–R54](notes/three-labels/) → [间距归档 · R55–R100](notes/type-i/INDEX.md) → [反射与行评分 · R101–R103](notes/reflection/)

<a name="results"></a>

## 按问题找成果 · Find a result

下表中，和在所有可能取值上均匀。每行是一条单独的结论。<br>
Each row gives a separate result under the uniform-sum hypothesis.

| 已知条件 · Given | 结论 · Conclusion | 证据 · Evidence |
| --- | --- | --- |
| [正概率种数 · Probability values](#weights) | 至多 2 种和 4 种，两枚都公平。<br>At most 2 and 4 distinct values imply fairness. | [Lean](R42/lean/Weights42.lean#L56) |
| [第一枚有两种概率，比值的代数次数为三 · Cubic ratio](#cubic) | 必有 $a^3+a=1$，小概率至少出现四次。<br>The specified root is necessary and at least four labels carry the lighter weight. | [分类 · Written](notes/cubic-ratio/proofs/guide.md) + [Lean](notes/reflection/lean/Dice103.lean) |
| [指定三次根，重标签对称且含两端 · Specified root, symmetric heavy labels including both endpoints](notes/reflection/) | 第二枚不限。必有 $k\ge4$ 且 $3m<4k$。<br>Any partner. Necessarily $k\ge4$ and $3m<4k$. | [整数标签 · Lean](notes/reflection/lean/Dice103.lean) |
| [和的个数 · Distinct sums](#sums) | 至多 19 个，两枚都公平。恰好 19 个时，至少一枚只有一个点数。<br>Up to 19 sums imply fairness. At exactly 19, one die is constant. | [Lean](R33/lean/Nineteen33.lean#L63) |
| [更多的和 · Larger sum sets](#sums) | 20 至 25 个和也能推出公平。<br>Fairness extends to 20–25 sums. | [Lean + 外部枚举 · Enumeration](R37/R37_REPORT.md) |
| [概率的代数性质 · Number fields](#algebra) | 只要一枚的所有概率都属于同一个全实数域，两枚就都公平。<br>Both are fair if one die's probabilities lie in a single totally real number field. | [Lean](R21/lean/StandardReal21.lean#L48) |
| [只有一个低概率点数 · One less likely label](#algebra) | 若一枚恰有一个点数的概率低于其最大值，另一枚至少有 11 种正概率，和至少有 26 个。<br>One label below the maximum on one die forces at least 11 positive probability values on the other and at least 26 sums. | [Lean](R29/lean/Strict29.lean#L20) |
| [和的取值分成两段 · Two blocks of sums](#blocks) | 已知局部公平性时，五层间距判据可处理任意大的次数。<br>Five criteria use local fairness to handle arbitrarily large degrees. | [Lean](R15/lean/FifthPositive.lean#L31) |
| [三次比值，三个轻标签 · Three lighter labels with a cubic ratio](notes/reflection/) | I、II 两型均不可能。<br>Both arrangements are excluded. | [两型 · Written](notes/cubic-ratio/proofs/r46/positive.md) + [Lean](notes/reflection/lean/TypeI103.lean) |
| [最大和与最小和之差 · Span of sums](#degree) | 跨度至多 32 时两枚都公平，至多 24 的部分有 Lean 证明。<br>Fair through span 32, with a public Lean proof through 24. | [24 · Lean](R07/lean/Through24.lean) / [32 · 精确证书 · Certificate](R02/proofs/finite-certification.md) |

**怎样看证据**　Lean 表示对应的多项式或有限卷积定理已通过内核检查。独立性使和的概率等于两列概率的卷积。标明纸证、外部枚举或证书的结论还使用相应的书面推导或程序。

**Evidence**　Lean checks real polynomial or finite convolution statements. The probability interpretation follows by [independence](proofs/equivalence.md). Entries marked “written”, “enumeration” or “certificate” also rely on the indicated arguments or programs.

<a name="weights"></a>

## 两种对四种，推进了哪一步 · What the two-by-four theorem adds

一个和的**表示数**是能掷出它的点数对的数量。例如两枚骰子都只有 0 和 1 时，和 1 有两种表示，最小的和 0 却只有一种。若两枚都公平，和 1 出现的概率就是和 0 的两倍。难点在于，两枚都不公平时，几个较小的概率能否恰好补齐差额。

A **representation** of a sum is a pair of labels giving that sum. If each die has labels 0 and 1, the sum 1 has two representations while 0 has one. With fair dice this makes 1 twice as likely. Could several less likely pairs on unfair dice compensate exactly, at every sum?

| 研究 · Work | 范围与证据 · Scope and evidence |
| --- | --- |
| [C. D. Long, §3](https://github.com/octonion/unfair_dice/blob/30e4820264521cabf5d4cfea66468ea2688d92fb/research/arithmetic/coefficient_fields.md) | 两种对三种，无表示数限制。两种对四种时，按系数域次数分类，排除了四次情形，指出剩余的三次情形。<br>Two against three with no representation bound. For two against four, Long excluded coefficient fields of degree four and identified the remaining cubic case. |
| [twinheterodox, Theorem 1](https://hexagonmath.org/pdf/2612.01146v1#page=1) | 两种对四种，每个和至多有三种表示。<br>Two against four with at most three representations per sum. |
| [Solved Conjectures](https://itsdavis.com/solved-conjectures/results/letac-unfair-dice/) | 另一方向的书面证明。每个和至多有两种表示，正概率种数不限。<br>A written proof for at most two representations per sum with unrestricted probability values. |
| **[Green28 · R42](R42/R42_REPORT.md)** | 两种对四种，无表示数限制，含三次情形。<br>Two against four with no representation bound, including the cubic case. |
| [Dev Singh · Two against five](https://github.com/DevSingh05/math/blob/bea25b75993925de691f4c326cd7708844b4cc74/arxiv-2209.09843/analytic/TwoFive.md) | 新提出的书面论证覆盖两种对五种，若成立则包含 R42 的范围。本项目未独立验收。<br>This proposed extension would include R42. We have not independently verified it. |
| **[Green28 · R103](notes/reflection/)** | 另一种条件。第一枚有指定比值、重标签对称且满足数量条件，第二枚不限。<br>A specified ratio, symmetry and a count condition on the first die. The partner is unrestricted. |

反射研究借鉴了 [C. D. Long 的能量方法](https://github.com/octonion/unfair_dice/blob/c9025343d4dffaef4d8057d85849f548d7daa7e8/research/2026-12/galois-orbits/README.md) 和 [Dev Singh 的列交换](https://github.com/DevSingh05/math/blob/bea25b75993925de691f4c326cd7708844b4cc74/arxiv-2209.09843/analytic/Last.md)。[探索记录 · Origins of the reflection method](notes/reflection/Green28-R101/inputs/note.md)

**关键一步**　[twinheterodox 的第 5 命题](https://hexagonmath.org/pdf/2612.01146v1#page=9)在 159 张候选表中排除了至少 123 张。[R34](R34/R34_REPORT.md) 处理剩余 36 张中的 34 张，[R38](R38/lean/All38.lean#L18) 补上余表编号 4、5。放宽表示数后还可能出现目录以外的表。R39–R42 直接从原始分解推出矛盾，最终定理不需要这份目录。

**The key step**　[Proposition 5](https://hexagonmath.org/pdf/2612.01146v1#page=9) excluded at least 123 of 159 candidate tables. R34 handled 34 of the 36 left over. R38 closed entries 4 and 5 of the [residual list](R38/NOVELTY_REVIEW.md). Allowing more pairs per sum could introduce tables outside that list. R39–R42 work directly from the factorization, so the final theorem needs no catalogue assumption.

[三次关系 · Cubic relation](R39/R39_REPORT.md) → [提取坐标 · Coordinates](R40/R40_REPORT.md) → [首次偏离 · First deviation](R41/R41_REPORT.md) → [投影矛盾 · Projection](R42/proofs/projection.md)

<a name="sums"></a>

## 只数能掷出的和 · Counting attainable sums

和的个数与跨度可以相差很大。例如 0、1、1000 是三个和，跨度却是 1000。下面这些结果允许任意间距。<br>
The sums 0, 1 and 1000 illustrate the distinction. There are three values, but their span is 1000. The results here allow arbitrary gaps.

- **至多 19 个 · Up to 19**　[16](R16/R16_REPORT.md) → [17](R17/R17_REPORT.md) → [18](R28/R28_REPORT.md) → [19](R33/R33_REPORT.md) 全部进入 Lean。[18 项的外部计算](R27/R27_REPORT.md)随后在 R28 完成形式化。恰好 19 个时，至少一枚只能掷出一个点数。<br>Each step has a Lean proof, including the original computational case at 18. [The monomial theorem](R33/lean/Nineteen33.lean#L78) forces one die to have a single label when there are exactly 19 sums.
- **20 至 25 个 · 20 to 25**　[20–23](R31/R31_REPORT.md) 与 [24–25](R37/R37_REPORT.md) 的几何枚举在 Lean 外完成。恰好 25 个时，点数个数只能是 1 与 25，或 5 与 5，次序可交换。<br>The [Lean statement](R37/lean/Main37.lean#L15) takes two external coverage hypotheses. At 25 sums the support sizes are 1 and 25, or 5 and 5, in either order.

<a name="algebra"></a>

## 反例需要满足什么 · Constraints on a counterexample

**最直接的限制**　如果一枚恰好用了两种正概率，反例中的另一枚就必须用至少五种。两枚各用三种的情形也超出了主定理的范围。

**An immediate test**　If one die uses exactly two positive probabilities, a counterexample needs at least five on the other. Three values on each die also fall outside the main theorem.

### 从概率到多项式 · The 0–1 polynomial conjecture

把每枚骰子的最小点数移到零。若点数 $i$ 的概率为 $p_i$，就写下多项式 $\sum_i p_i X^i$。把两个多项式分别除以自己的最高次项系数，得到最高次项系数均为 1 的多项式 $A,B$。因为所有可能的和等概率，乘积 $AB$ 的系数都是 0 或 1。每个因子的系数都不超过 1，否则与另一因子的最高次项相乘就会超过 1。

Translate each die’s smallest label to zero. For probabilities $p_i$ on labels $i$, form $\sum_i p_i X^i$. Divide each polynomial by its leading coefficient to obtain monic factors $A,B$. Uniformity of the sum makes the product binary, with all coefficients 0 or 1. No coefficient can exceed 1, since pairing it with the other leading term would exceed 1 in the product.

### 全实数域 · Totally real fields

如果一枚骰子的概率全是有理数，两枚就都公平。这个结论还适用于全实数域，即每一种嵌入复数的方式都只取实值的数域。[R20](R20/R20_REPORT.md) 给出全实数域证明，[R21](R21/proofs/totally-real.md) 完成形式化。

A number field is totally real if every embedding into the complex numbers has real image. The [proof in R20](R20/proofs/totally-real.md) and its formalization in R21 include the case of rational probabilities on either die. See also [twinheterodox, Theorem 1](https://hexagonmath.org/pdf/2612.00827v1#page=1).

### 只有一个较小的系数 · One smaller coefficient

若 $A$ 恰有一个位置的系数 $u$ 满足 $0<u<1$，令 $n$ 是 $u$ 的代数次数，$q$ 是 $B$ 在开区间 $(0,1)$ 内的不同系数值个数，$s$ 是不同的和的个数。

If exactly one position in $A$ has a coefficient $u$ strictly between 0 and 1, let $n$ be its algebraic degree, $q$ the number of distinct coefficient values in $(0,1)$ in $B$, and $s$ the number of attainable sums. Then

$$
q\ge\max(10,3n-5),\qquad s\ge q+16\ge\max(26,3n+11).
$$

再计入最大值 1，另一枚至少要有 11 种正概率。这是必要条件，尚未构造出反例。<br>
Counting 1 as well gives at least 11 distinct positive probabilities on the other die. These are necessary conditions. Existence is open. [十值界 · Ten values](R26/lean/TenSpectrum26.lean#L114) · [项数界 · Sum count](R29/lean/Strict29.lean#L20)

下界的演进 · Lower bounds for $q$　[3](R17/R17_REPORT.md) → [4](R20/R20_REPORT.md) → [5](R21/R21_REPORT.md) → [7](R22/R22_REPORT.md) → [8](R23/R23_REPORT.md) → [9](R24/R24_REPORT.md) → [随次数增长 · Growth with degree](R25/R25_REPORT.md) → [10](R26/R26_REPORT.md)

[R18](R18/R18_REPORT.md) 与 [R19](R19/R19_REPORT.md) 先在单位项个数受限时达到四值。<br>
These intermediate proofs reached four values under bounds on the number of unit coefficients.

### 多个较小的系数 · Multiple smaller coefficients

[R30](R30/R30_REPORT.md) 证明，若 $A$ 恰有两个系数位置严格介于 0 和 1 之间，把 $B$ 的系数两两相乘，所得的数在有理数上张成整个共同系数域。<br>
When exactly two coefficients of $A$ lie strictly between 0 and 1, pairwise products of coefficients of $B$ span the common coefficient field over the rationals.

若 $A$ 的系数在有理数上张成二维空间，设共同系数域的次数为 $n$。$B$ 至少有 $n$ 种严格介于 0 与 1 的值，并至少有 $2(n-1)$ 个这样的位置。

When the coefficients of $A$ span two dimensions over the rationals and the common coefficient field has degree $n$, $B$ needs at least $n$ distinct values in $(0,1)$ at a minimum of $2(n-1)$ positions. [数域 · Field](R32/R32_REPORT.md) · [位置 · Positions](R35/lean/Main35.lean#L56) · [次数界及证据 · Degree bounds](R36/R36_REPORT.md)

<a name="blocks"></a>

## 和的取值分成两段 · Two blocks of sums

一个二值多项式称为**公平**，指它的每个首一、非负实系数分解的两个因子都二值。把可能的和分成前后两段，分别用二值多项式 $V,W$ 表示，第二段平移 $L$ 位。

A binary polynomial is **fair** if every factorization into monic polynomials with nonnegative real coefficients has two binary factors. Write the two blocks of attainable sums as $V$ and $W$, shifting the second by $L$.

$$
F=V+X^L W,\qquad \deg V=\deg W=d=2k-h,\qquad L=3k-2h .
$$

五个判据可以用同一个公式读。取整数 $1\le h\le5$ 和 $k\ge h+1$。两块的常数项均为 1。若至少一个整块公平，且 $V$ 的第 0 至 $k$ 位与 $W$ 的第 $k-h$ 至 $d$ 位组成的两个窗口都公平，则 $F$ 公平。第二个窗口平移到从零开始，允许首位为零。

The five criteria share this formula. Take integers $1\le h\le5$ and $k\ge h+1$. Both blocks have constant term 1. If at least one whole block and two windows are fair, then $F$ is fair. Use positions 0 through $k$ of $V$ and $k-h$ through $d$ of $W$. Shift the second window to start at index zero, retaining any initial zeros.

| 层 · Layer | $d$ | $L$ | 证明 · Proof |
| --- | --- | --- | --- |
| 1 | $2k-1$ | $3k-2$ | [R03](R03/NEW_THEOREMS.md) |
| 2 | $2k-2$ | $3k-4$ | [R04](R04/NEW_THEOREMS.md) |
| 3 | $2k-3$ | $3k-6$ | [R05](R05/R05_REPORT.md) → [R06](R06/lean/Final.lean#L13) |
| 4 | $2k-4$ | $3k-8$ | [R08](R08/R08_REPORT.md) → [R09](R09/R09_REPORT.md) → [R10](R10/lean/FourthKernel.lean#L115) |
| 5 | $2k-5$ | $3k-10$ | [R11](R11/R11_REPORT.md) → [R12](R12/R12_REPORT.md) → [R13](R13/R13_REPORT.md) → [R14](R14/R14_REPORT.md) → [R15](R15/lean/FifthPositive.lean#L31) |

例如取 $h=5,k=21$。两块各 37 次，第二块平移 53 位。两个窗口的次数都不超过 21，由 [R06](R06/lean/Final.lean#L9) 自动得到公平性。只要其中一块公平，便可得到一个 **90 次**的公平乘积。

For $h=5,k=21$, each block has degree 37 and the shift is 53. Both windows are automatically fair by the degree-21 theorem. Fairness of either block now gives a **degree-90** fair product.

[Hasanbegović 的定理 4](https://arxiv.org/html/2611.14596v1#S4)在同次情形给出 $L\ge2d$，[Cairn C-64](https://cairn-commons.com/claims/C-64) 在 $d\ge2$ 时给出 $L\ge2d-1$，两者均假定前块公平。[R01](REPORT.md) 和 [R02](R02/R02_REPORT.md) 开始利用有限次数的公平性缩短间距。上面五层允许任选一块公平，同时检验两个窗口。

For equal degrees, Hasanbegović and Cairn C-64 give the respective shifts $L\ge2d$ and $L\ge2d-1$ with a fair lower block, the latter for $d\ge2$. R01 and R02 use finite degree results to reduce the shift. The five layers above allow either block to be fair and also check the two windows.

[早期间距结论 · Earlier gap results](R02/proofs/critical-and-transfer.md) · [不同次数与多块 · Unequal and successive blocks](R03/proofs/unequal-closed.md) · [一般层数的条件归约 · Conditional reduction for general layers](R04/NEW_THEOREMS.md)

<a name="degree"></a>

## 次数与证书 · Degree and certificates

将最小和移到零，乘积次数等于最大和与最小和之差。以下三条说明不同证据的范围。<br>
After translating the least sum to zero, the product degree is the largest sum minus the smallest.

- **21 · Lean**　[R06](R06/logs/final-theorems.txt) 对所有次数至多 21 的二值多项式给出内核证明。<br>The proof covers all binary polynomials through degree 21.
- **24 · Lean**　[R07](R07/) 公开了手写证明、生成器、45 份源码摘要和历史公理输出。发布时重生成源码逐字节核对，未重编 Lean。<br>The degree-24 proof extends R06. The publication check reproduced all generated source files against the archived hashes. Kernel acceptance is from the historical build.
- **32 · 精确证书 · Exact certificate**　[R02](R02/proofs/finite-certification.md) 以外部程序核对全部 256 种正因子次数对。<br>The external verifier covers all 256 positive degree splits through degree 32.
- **66 · 外部报告 · External report**　[David Zhang](https://mathoverflow.net/questions/339137) 报告了至 66 次的计算。本项目借鉴了其[计算方法](https://github.com/dzhang314/ZeroOnePolynomials)，独立核验至 32 次。<br>Zhang reported a computation through degree 66. This project adapted the method and independently checked through 32.

<a name="verify"></a>

## 证明与复核 · Proofs and verification

- **反射定理 · Reflection**　[定理类型 · Types](notes/reflection/logs/key-theorems.txt) · [数学证明 · Proof](notes/reflection/proof.md) · [Lean](notes/reflection/LEAN_VERIFICATION.md) · [复算 · Replay](notes/reflection/README.md#verification)
- **两种对四种 · Two against four**　[概率权重 · Probability weights](R42/lean/Uniform42.lean#L70) · [首一分解 · Monic factors](R42/lean/Weights42.lean#L56) · [逐步推导 · Derivation](R42/proofs/two-four.md) · [Lean 4.12.0](R42/LEAN_VERIFICATION.md)
- **书面补充 · Paper proofs**　[三数子集和与无挠阿贝尔群 · Subset sums and torsion-free abelian groups](R27-R42.md) · [投影定量下界 · Quantitative projection bound](projection-defect.md) · [三次比值与两端比较 · Cubic ratios and endpoint constraints](notes/cubic-ratio/) · [三点排列 · Three labels](notes/three-labels/)
- **英文文稿 · English papers**　[R02 有限次数转移 · Degree transfer](R02/paper/green28-r02.pdf) · [R03 不等次区块 · Unequal blocks](R03/paper/green28-r03.pdf) · [R04 第二层 · Second layer](R04/paper/green28-r04.pdf)
- **复现 · Reproduction**　[项目基础 · Foundations](VERIFY.md) · [21 次 · Degree 21](REPRODUCE_R06.md) · [24 次 · Degree 24](R07/) · [19 个和 · 19 sums](R33/REPRODUCE.md) · [25 个和 · 25 sums](R37/REPRODUCE.md) · [两种对四种 · Two against four](R42/REPRODUCE.md)

核对 R101–R103 的 69 个 Lean 模块的构建记录、352 项查询和两套精确验算，在仓库根目录运行以下命令。此步骤不重新编译 Lean。<br>
Check the recorded inputs and audit for 69 modules and 352 queries, then replay the two exact arithmetic checks without recompiling Lean.

```sh
python -I -S -B notes/reflection/verify.py
```

另可独立核验 32 次证书。To replay the separate degree-32 certificates, run

```bash
python -S R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 32
```

R38–R42 共核验 **81 个新增模块**，执行 **334 项类型和公理依赖检查**，其中包括对早期定理的复核。<br>
R38–R42 checked **81 new modules** and ran **334 type and axiom checks**, including checks on prior results. [R38](R38/LEAN_VERIFICATION.md) · [R39](R39/LEAN_VERIFICATION.md) · [R40](R40/LEAN_VERIFICATION.md) · [R41](R41/LEAN_VERIFICATION.md) · [R42](R42/LEAN_VERIFICATION.md)

各轮报告记录当时的进度，较早报告中的未决问题可能已在后续轮次解决。研究与证明主要由 AI 系统完成，项目由人协调。核验由项目内部完成，尚未经过独立同行评审，不主张原创优先权。欢迎独立复核、纠错或提供相关文献。

Round reports are historical snapshots. Later proofs may settle questions left open in earlier reports. AI systems did most of the research, proof development and internal verification under human coordination. The results have not undergone independent peer review. The project makes no priority claim. Independent review, corrections and references are welcome. [Issues](https://github.com/mh436/Green28-Research/issues) · [许可与署名 · Licenses and attribution](LICENSE.md)
