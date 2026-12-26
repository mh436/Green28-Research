# 三次比值下的跨度定理 · Span bounds for a cubic ratio

[六页图解 · Illustrated note](span.pdf)　[English proof guide](english.md)　[Lean 与复核 · Verification](VERIFY.md)　[项目首页 · Home](../../README.md)

**R104–R112**　只看第一枚骰子上四个点数的位置，有时就能排除任何搭档。第二枚骰子可以有任意有限个点数，正概率的种类也不限。

Sometimes just four positions on the first die rule out every possible partner. The second die may have any finite number of labels and any number of distinct positive probabilities.

## 条件与记号 · Setting

两枚骰子独立，各自取有限个整数点数，允许负数和跳号。同一数字的概率合并计算。假设每个可达的和等概率。第一枚恰有两种正概率 $z$ 和 $za$，其中 $0<a<1$。把前者所在的 $m$ 个点数称为重位，后者所在的 $k$ 个点数称为轻位。**只假设比值 $a$ 在有理数上的代数次数为三**，无需指定是哪一个三次根。

Take two independent dice with finite sets of integer labels. Labels may be negative or have gaps. Combine probabilities at repeated labels. Assume all attainable sums are equally likely. The first die has exactly two positive probabilities, $z$ at $m$ heavy labels and $za$ at $k$ light labels, with $0<a<1$. The ratio $a$ has degree three over the rationals. The particular cubic equation follows from these assumptions.

| 量 · Quantity | 从第一枚骰子读取 · Read from the first die |
|---|---|
| $D$ | 最大点数减最小点数。The span of all labels. |
| $S$ | 最大轻位减最小轻位。The span of the light labels. |
| $p,q$ | 从左右两端各走到最近轻位的距离，按从小到大排列。The two outer gaps, put in increasing order. |

## 三个结论 · Three results

**1　比值和轻位 · Ratio and light labels**　[R104–R106 证明](ratio.md) · [Lean](lean/Actual106R.lean#L38) · [类型与公理 · Output](logs/highlights-106.txt)

无论第一枚有多少个点数，必有 $a^3+a=1$、$k\ge4$，且轻位集合不能关于自身首尾的中点对称。等价的排除方式很直接。若 $k\le3$ 或轻位集合有这种对称性，就能找到[两个概率不同的可达和](lean/Sums106R.lean#L11)。这里没有假定重位对称。

With no count restriction, $a^3+a=1$, at least four labels are light and their set is asymmetric about its own midpoint. If the light set has at most three members or is reflection symmetric, [two attainable sums have unequal masses](lean/Sums106R.lean#L11). This conclusion needs no symmetry assumption on the heavy set.

**2　计数区间 · Counts**　[R107–R109 证明](intervals.md) · [Lean](lean/Dice109R.lean#L16) · [类型与公理 · Output](logs/highlights-109.txt)

只要重位与轻位的**个数之比** $m/k$ 落入下列任一区间，两个端点都是重位，且下方的跨度界成立。两个区间都包含端点。

The following closed ranges for the **count ratio** $m/k$ guarantee heavy endpoints and the span bounds below. There is no upper bound on the number of labels.

$$
\frac{7}{30}\le\frac{m}{k}\le\frac{11}{10}
\qquad\text{or}\qquad
\frac{m}{k}\ge\frac{35}{27}.
$$

**3　十个点数以内，或恰有四个轻位 · At most ten labels, or exactly four light labels**　[R110–R112 证明](proof.md) · [十点 · Lean](lean/SpanTen112R.lean#L7) · [四轻 · Lean](lean/Counts112R.lean#L9) · [类型与公理 · Output](logs/highlights-112.txt)

**$m+k\le10$ 或 $k=4$** 时，上述两个区间之外的情形也得到相同结论。缺口恰是五重四轻。现已对任意跨度排除这一组合违反界的可能。

**If $m+k\le10$ or $k=4$**, the same conclusions hold even outside the two intervals. The missing pair was five heavy and four light labels. The proof handles every spacing for that pair.

$$
0<p<q,\qquad 2q\le3p,\qquad D=p+S+q,
$$

$$
\boxed{D\ge4q+5,\qquad 2S\ge D+7.}
$$

这些是**必要条件**。违反任何一条就不可能得到均匀和。满足它们并不保证存在搭档。特别地，五重四轻时已排除的是违反跨度界的排列。

These are **necessary conditions**. A violation rules out every partner. A pattern passing both tests might still have no partner. The general conjecture remains open.

## 一个差 1 的例子 · A near miss

![重位 0、8、32、56、64，轻位 12、20、43、49。Heavy circles, light diamonds.](scale.svg)

$D=64$，$p=12$，$q=15$，$S=37$。第二条界成立，第一条却要求 $64\ge65$。在第 3 条的假设下，保留整体端点 $0,64$ 和轻位端点 $12,49$，任意移动其他内部点数都无法挽救这一排列。

The second bound holds, but the first would require $64\ge65$. Under the assumptions in result 3, keeping the two outer endpoints and the two extreme light labels fixed rules out **every** choice of interior labels. See [`endpoints64`](lean/Metric112R.lean#L61).

<details>
<summary>手算图中九个点数 · A four-line check for this particular arrangement</summary>

把第二枚的最小点数平移到 0。两枚各除以自己的最左端概率，记第二枚的新权重为 $b_j$，缺项补零。和 $n$ 的总权重 $F_n$ 只能是 0 或 1。

Shift the second die to start at zero. Divide each die's probabilities by its own leftmost probability. Write $b_j$ for the new weights of the second die, zero at missing labels. Each total weight $F_n$ is either 0 or 1.

$$
\begin{aligned}
F_0&=b_0=1,\\
F_4&=b_4\in\{0,1\},\\
F_{12}&=b_{12}+b_4+a=1
\quad\Longrightarrow\quad b_4=0,\ b_{12}=1-a,\\
F_{32}&\ge b_0+a b_{12}=1+a(1-a)>1.
\end{aligned}
$$

最后一行只用到 $32+0$ 和 $20+12$。这个手算对图中这组点数适用于所有 $0<a<1$。

The last line uses just $32+0$ and $20+12$. This direct check for the pictured layout works for every $0<a<1$. [精确检查 · Exact check](checks/endpoint_example.py)

</details>

## 同余格与下一处边界 · Lattices and eleven labels

在第 3 条下，若第一枚的所有点数模某个正整数 $h$ 同余，第二枚无需同格。[格距定理](lean/Grid112R.lean#L64)和[下界](lean/Metric112R.lean#L12)给出

Under result 3, if the first die’s labels are congruent modulo a positive integer $h$, the partner need not share the grid. The bounds then become

$$
D\ge4q+5h,\quad 2S\ge D+7h,\quad D\ge17h,\quad S\ge12h.
$$

还有 $2S\ge D+5h+2(q-p)$。第一枚有 11 个点数时，只有 $(m,k)=(2,9)$ 或 $(6,5)$ 才可能违反原跨度界。[这个析取结论](lean/Counts112R.lean#L27)没有构造反例。

In fact $2S\ge D+5h+2(q-p)$. At eleven labels, a violation of the original bounds can occur only at $(m,k)=(2,9)$ or $(6,5)$. [The disjunction](lean/Counts112R.lean#L27) makes no claim that either case is realizable.

## 证明与档案 · Proofs and records

| 阶段 · Stage | 推导 · Argument | 声明索引 · Declaration index |
|---|---|---|
| R104–R106 | [从实际概率到三次根，排除三个轻位](ratio.md) | [275 · Ratio and light labels](index/R104-R106.md) |
| R107–R109 | [计数区间、跨度和剩余情形](intervals.md) · [有限核对](finite.md) | [276 · Counts and spans](index/R107-R109.md) |
| R110–R112 | [五重四轻的五个分支](proof.md) · [收尾](branches/STRICT.md) | [573 · Closing the exception](index/R110-R112.md) |

[前篇 · Reflection](../reflection/) · [English proof guide](english.md) · [复核方法 · Verification](VERIFY.md) · [Lean](lean/) · [SHA-256](SHA256SUMS)

合计 378 个新模块，1,124 项不同的已查声明。三条主结论从有限卷积条件在 Lean 中证明。独立性与卷积之间的概率解释见[等价性说明](../../proofs/equivalence.md)。历史有限枚举只作交叉检查。

The archive adds 378 Lean modules and 1,124 distinct audited declarations. All three results start from finite convolution statements in Lean. The [probability interpretation](../../proofs/equivalence.md) uses independence. The historical finite searches are independent checks. This AI-assisted research note has not been independently peer reviewed and makes no priority claim.
