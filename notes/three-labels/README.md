# 三个轻标签的两种排列 · The two arrangements of three light labels

[项目首页 · Project](../../README.md) · [前置归约 · Cubic ratios](../cubic-ratio/) · [证明地图 · Proof map](proofs/README.md) · [复算 · Checks](#checks)

**后续证明 · Later proof**　[R106 的 Lean 定理](../span/lean/Sums106R.lean#L11)已从两种实际概率和比值的代数次数直接推出两个可达和的概率不同。下文保留分别处理两型的早期路线。

R106 now excludes three light labels from the actual weights and degree-three hypothesis, independently of the written classification used below. [Theorem and proof](../span/) · [Research path](../)

**问题。** 两枚独立骰子都取有限个整数值，允许跳号。假设每个可能的和等概率。第一枚恰有两种正概率，小概率出现三次，小与大之比 $a$ 的代数次数为三。第二枚可以有任意多个点数和任意多种概率。这样的骰子能存在吗？

**Question.** Suppose two independent dice with finite integer supports have a uniform sum on its support. The first has two distinct positive probabilities. Exactly three labels carry the smaller one, and the ratio $a$ of the smaller to the larger has degree three over the rationals. The partner is unrestricted. Can such a pair exist?

**结论。两种排列都不可能。** [先前的归约](../cubic-ratio/proofs/guide.md)给出 $a^3+a=1$ 和两种排列，最大概率的位置在两种排列中都对称。下文保留了 R48–R54 对 II 型的独立反证。[R103 的反射定理](../reflection/)直接排除了两种排列。沿这条历史路线，由三次比值走到对称性用的是前作纸证。

**Neither arrangement can occur.** The earlier written classification gives $a^3+a=1$ and symmetric heavy labels in both cases. These notes preserve the R48–R54 proof for II. The [reflection theorem](../reflection/lean/Dice103.lean) excludes both arrangements once the root and symmetry are given.

[反射定理与证明 · Reflection](../reflection/) · [I 型间距史料 · Earlier bounds](../type-i/) · [论文附录 B · Appendix B](../../papers/two-four/paper.pdf#page=19)

## 两种排列差在哪里 · Reading the three labels

第一枚从两端读到首个小概率点数的距离分别为 $p<q$。令 $r=q-p$，$b=2r$，$d$ 为三个小概率点数之间较短的相邻间距。下表统一从距离为 q 的一端读。<br>
Read the first die from both ends. Let $p<q$ be the distances to the nearest lighter label, set $r=q-p$ and $b=2r$, and let $d$ be the shorter internal gap. The table reads from the end at distance q.

| 排列 · Case | 三个位置 · Three offsets | 结论 · Status |
|---|---|---|
| I | $q,\ q+d,\ q+b+2d$ | [全部排除 · Excluded](../reflection/lean/TypeI103.lean) |
| II | $q,\ q+d,\ q+b+d$ | [全部排除 · Excluded](proofs/r52/close.md) |

例如 $r=7,d=4$ 时，把首个小概率位置当成起点，两排分别为 $0,4,22$ 和 $0,4,18$。只凭两种排列的分类，不能推断第一排一定可行。<br>
For $r=7,d=4$, the two patterns relative to the first lighter label are $0,4,22$ and $0,4,18$. This illustrates the classification. Neither row supplies a construction.

## 为什么 II 型不行 · Why case II fails

把每枚骰子的最大概率缩放为 1，每个可达和的总权重也是 1。某一行若已由一对最大权重点数占满，就不能再有任何正贡献。把第一枚的最大权重位置反射后，这条简单的限制还能按列使用。第二枚无需对称。

研究中最棘手的一步是同一组三个位置可以沿两个方向循环配对。把整张表平移后，方向甚至可以改变。但不同表格若读到了第二枚的同一个位置，就必须给出相同的数。用这个条件逐一比较，最后要么同一张表被迫同时朝两个方向转，要么同一个和被两对权重各为 1 的位置占满。

Normalize each die by its largest probability. Every occupied sum now has weight one. A pair of unit weights leaves no room for any other positive contribution. Reflecting the **first** die's unit positions applies this constraint to columns as well as rows.

Three positions must form a cycle. Its orientation may change when the table is translated. But entries addressing the same label on the second die must agree across all tables. The possible spacings then force incompatible orientations in one table or two unit pairs in one sum. The [proof map](proofs/README.md) separates the equal-gap obstruction from both unequal cases.

[反射表 · Reflection](proofs/r48/matrix.md) → [三循环 · Cycle](proofs/r51/triangle.md) → [远处读数 · Distant rows](proofs/r52/anchor.md) → [末段矛盾 · Contradiction](proofs/r52/close.md)

## I 型还剩什么 · Constraints in case I

以下改从距离为 p 的一端读。写 $e=b+d,\ S=b+2d$。用 $U,Z$ 分别标记两枚骰子的最大权重位置。令 $\epsilon=U_S$，$u=(1+\epsilon)S+x$ 是第一枚在 $(1+\epsilon)S$ 之后的首个最大权重位置。<br>
Now read from the p end. Put $e=b+d,\ S=b+2d$. The masks $U,Z$ mark the maximum weights of the first and second dice respectively. Put $\epsilon=U_S$ and denote the first mark of U beyond $(1+\epsilon)S$ by $u=(1+\epsilon)S+x$.

| 条件 · Hypothesis | 必要条件 · Necessary conditions |
|---|---|
| $\epsilon=0$ | $x\ge6$ and $p\ge2u+d+\max\{\min(e,x),\min(e,b+2x,3b)\}$ · [证明 · Proof](proofs/r54/narrow.md) |
| $\epsilon=0,\ Z_b=1$ | $p\ge6u+1-S$，第一枚至少 8 个最大权重位置 · At least eight unit weights on die one · [计数 · Count](proofs/r54/count.md) |
| $\epsilon=0,\ p<2u+S$ | $d>r,\ 14\le x<d$，且 $x$ 不整除 $d-5r$ · Also $x\nmid(d-5r)$ · [加强 · Refinement](proofs/grid.md) |
| $\epsilon=1$ | $x\ge\max(7,2r-d+1)$ · [两端 · Two ends](proofs/r54/supplement/gap.md) · [步长 · Step size](proofs/r54/supplement/six.md) |

**整条链的规律。** 当 $\epsilon=0$，在 $0\le j<d$ 的每个 $Z_j=1$ 处，$b+j$ 和 $2e+j$ 恰好一处也是最大权重。沿步长 x 走，只能由高位转向低位一次。若 $p<2u+S$，每条链都从高位开始。若经过至少两个高位才转向低位，则第一枚还须在 $[2u,2S+j]$ 中有一个最大权重位置。

**A rule for the entire chain.** For $\epsilon=0$, each $Z_j=1$ with $0\le j<d$ forces exactly one mark at $b+j$ or $2e+j$. Moving by x, a high choice can change to a low one at most once. When $p<2u+S$ every chain starts high. A change after two or more high choices forces a further mark of U in $[2u,2S+j]$. [完整双向推导 · Proof](proofs/switch.md)

这还允许一直选择高位。在 $\epsilon=1$ 一支，局部条件甚至允许两个位置都命中。<br>
An all-high chain is still possible under these tests. For $\epsilon=1$ the local constraints even allow both marks. [适用边界 · Limitations](proofs/r54/controls.md)

<a name="checks"></a>

## 证据与复算 · Evidence and reproduction

在本目录用 Python 3.10 或更高版本运行，无需安装其他包。<br>
From this directory, use Python 3.10 or later with the standard library.

```sh
python -I -B -S checks/replay.py
```

[复算程序](checks/replay.py)校验[文件摘要](SHA256SUMS)、整数恒等式、有限关系和边界对照。本目录记录的 R48–R54 间距证明属于书面推导。[论文第 5 稿](../../papers/two-four/)的附录 B 给出新的统一证明。

The replay checks the file digests, exact identities, finite relations and boundary examples. The R48–R54 spacing arguments are written proofs. [Appendix B of draft 5](../../papers/two-four/) gives a separate proof with a formal convolution theorem.

Green28 Research · R48–R54 and joint analysis · AI 辅助研究，未经独立同行评议，不主张原创优先权。AI-assisted research, without independent peer review or a priority claim. [许可与署名 · Licenses and attribution](../../LICENSE.md)
