# Uniform sums of independent dice

**[论文全文 · Read the paper](paper.pdf)** · [中文导读 · Chinese guide, p. 25](paper.pdf#page=25) · [LaTeX 源码 · Source](src/) · [项目首页 · Project](../../README.md)

Green28 Research · 26 December 2026 · Research draft 5

**第五稿后的进展 · After draft 5**　[六页图解 · Illustrated note](../../notes/span/span.pdf) · [R104–R112 定理 · Statements](../../notes/span/) · [全部文稿 · Papers](../)

第 19 页起的推论 B.2 在第五稿中借助早期纸面分类。R106 现已[从三次比值条件直接在 Lean 中推出该结论](../../notes/span/lean/Actual106R.lean#L38)。R112 的十点及四轻跨度定理见[后续证明](../../notes/span/proof.md)。第五稿与其 LaTeX 源码保持原样。

Draft 5 derives Corollary B.2 using the earlier written classification. R106 now gives a formal route from the degree-three input to the conclusion. See the [English proof guide](../../notes/span/english.md) for the subsequent span bounds at ten labels or four light labels. The dated PDF and source remain unchanged.

## 两个可以分开读的定理 · Two independent results

| 从这里读 · Start here | 结论 · Result | 证明入口 · Formal proof |
| --- | --- | --- |
| [第 1 页 · Theorem 1.1](paper.pdf#page=1) | 两枚独立的有限整数骰子至多用两种和四种正概率。若和均匀，则各自公平，每个和只有一种表示。<br>With at most two probability levels on one die and four on the other, a uniform sum forces fairness and unique representations. | [Polynomial theorem, R42](../../R42/lean/Uniform42.lean#L70) |
| [第 19 页 · Theorem B.1](paper.pdf#page=19) | 第一枚有指定的三次比值和对称的重标签，且满足下述计数条件。任何第二枚独立骰子都不能使和均匀。<br>A cubic ratio, symmetry and a count condition on the first die rule out **every** independent partner. | [Integer convolution, R103](../../notes/reflection/lean/Dice103.lean) |

**第五稿新增。** 第一枚有两种正概率，小与大之比 $a$ 是 $a^3+a=1$ 的正根。大概率出现于 $m$ 个点数，包括两端，关于两端中点对称。小概率出现于 $k$ 个点数。只要 $k\le3$ 或 $3m\ge4k$，和就不可能在其支撑上均匀。轻标签不需要对称。第二枚的概率种数、点数间距都不限。

**New in draft 5.** Let the smaller-to-larger probability ratio on the first die be the positive root of $a^3+a=1$. Its $m$ heavier labels include both endpoints and are symmetric about their midpoint. Let $k$ count the lighter labels. If $k\le3$ or $3m\ge4k$, the sum cannot be uniform on its support. The second die has no bound on its probability levels or spacing.

**推论 B.2 · Corollary B.2.** 把 [R43–R46 的纸面分类](../../notes/cubic-ratio/proofs/guide.md)与[新定理](../../notes/reflection/)合用，三次比值下小概率恰出现三次的两种排列均被排除。With the earlier written classification, this excludes both arrangements of three lighter labels when the ratio has degree three. The new proof needs no spacing bounds from the earlier appendix.

[第四稿 · Draft 4, spacing proof](https://github.com/mh436/Green28-Research/blob/128ab73d781c569d868cc95de81dabe83ef5a672/papers/two-four/paper.pdf#page=19) · [第三稿 · Draft 3](https://github.com/mh436/Green28-Research/blob/65d4f6dee6747b95d806e4ea1cf5d0422d2e1f1f/papers/two-four/paper.pdf) · [第二稿 · Draft 2](https://github.com/mh436/Green28-Research/blob/263569c024f71568ddacd480aabfa6864c5a6495/papers/two-four/paper.pdf)

## 中文导读

**两枚骰子的点数和均匀，每枚骰子也公平吗？**

在本文的条件下，答案是肯定的。两枚骰子相互独立，各自可以有任意多个不同的整数点数，允许跳号。同一个点数若印在多个面上，先把这些面的概率相加。

### 两种概率可以对应多少个点数？

看看这枚骰子。

| 点数 | 0 | 1 | 4 | 9 |
| --- | ---: | ---: | ---: | ---: |
| 概率 | 1/6 | 1/6 | 1/3 | 1/3 |

它有四个点数，只用了两种概率。点数 4 出现的概率是点数 0 的两倍，所以它不公平。定理 1.1 告诉我们，无论怎么设计第二枚独立骰子，只要第二枚骰子各点数的正概率至多有四种，两者的和就不可能均匀。

### 为什么配对数是关键？

两枚公平骰子的每对点数都等可能。最小的和只有一种拼法，因此只要另一个和能由两对点数得到，它出现的概率就至少是最小和的两倍。

难点在于尚未证明骰子公平时，不同配对的概率可能相差很大。几个小概率加起来，会不会恰好补足一个大概率？在相同的概率种数限制下，[twinheterodox 的定理 1](https://hexagonmath.org/2612.01146v1) 要求每个和最多有三种表示。本文去掉了这项假设，并推出每个可能的和最终只有一种表示。

### 三行卷积怎样连在一起？

先把每枚骰子的最小点数平移到零，将取得点数 $i$ 的概率写成 $X^i$ 的系数。两个多项式相乘，第 $n$ 项就把所有和为 $n$ 的配对概率加了起来。把两个因子各自除以最高次项系数后，若点数和均匀，乘积的每个非零系数都等于 $1$。

假设存在反例。第一边除去 $0$ 和 $1$ 只剩一个系数值 $a$，它第一次出现的位置记作 $p$。命题 2.2 找到另一个位置 $j$，两边在这里分别取 $a$ 和 $1-a$。第 $j$ 行两端的贡献相加已经等于 $1$，中间再多一项正贡献都会矛盾。

| 看哪一行 | 这一行告诉我们什么 |
| --- | --- |
| $2p$ | 系数 $a$ 与 $1-a$ 恰好配对一次。 |
| $p+j$ | 这样的配对恰好有两次。若还有第三次，平移其中一个位置便会在第 $j$ 行中间产生正贡献。第 6 页的图展示了两种平移。 |
| $2p+j$ | 一个必然存在的配对把前两行的计数转化成整数不等式。 |

三行合在一起，迫使一个辅助多项式的系数全为 $0$ 或 $1$。引理 3.2 用二次型证明，在这些参数下这样的多项式不可能存在。至此排除反例。一般猜想仍未解决。

### 第二枚骰子完全不设限时，怎么证明？

以点数 $0,3,9,12$ 的权重为 1、$1,5,8$ 的权重为 $a$ 为例。反射之后，四个重标签保持原位，轻标签变成 $4,7,11$。两种读法中，第二枚骰子的每个点数始终使用同一个权重。这个约束连不能掷出的和也能利用，详见[第 21 页的空行算例](paper.pdf#page=21)。最终每行的二次式都非负，合计却严格为负。

## 阅读与复核 · Reading and verification

| 页码 · Pages | 内容 · Contents |
| --- | --- |
| 1–2 | 主定理、概率与多项式的对应、前作比较 · Theorems, polynomial formulation and prior work |
| 3–7 | 三次域中的整数坐标、二次型与核心矛盾 · Integer coordinates, the norm and the central contradiction |
| 7–14 | 为什么只剩三次域，为什么一定出现位置 $j$ · Proofs of the two reductions |
| 14–16 | 推论、适用范围、Lean 声明与文献 · Extensions, scope, formal statements and references |
| 17–18 | 附录 A，三次比值的必要条件 · Appendix A, a necessary condition on cubic ratios |
| 19–21 | 附录 B 的新定理、两种读法与空行约束 · Reflection theorem and the empty-row identity |
| 22–24 | 总分矛盾、证书范围、如何核验无界变量 · Cancellation, certificate ranges and unbounded variables |
| 25–28 | 中文摘要与导读 · Chinese abstract and guide |

Lean 4.12.0 已分别验证 [R42 的多项式形式](../../R42/logs/audit.txt)与 [R103 的有限整数卷积形式](../../notes/reflection/logs/key-theorems.txt)。附录 B 的九份矩阵均由 Lean 核验。在第五稿中，将概率翻译为卷积、一般投影引理、第 8 节的推广、附录 A 和推论 B.2 所引用的早期分类保留为书面论证。[复算方法](../../notes/reflection/README.md#verification) · [文献与假设比较](../../RESULTS.md#weights)

Lean checks the two-by-four polynomial theorem and the reflection theorem on finite convolution, including all nine matrices. In draft 5, the translation from independence, general projection lemma, extensions in Section 8, Appendix A and the classification used by Corollary B.2 are written mathematics.

AI 辅助研究稿，尚未经过独立同行评审，不主张原创优先权。一般猜想仍开放。<br>
This AI-assisted draft has not undergone independent peer review and makes no priority claim. The general conjecture remains open.
