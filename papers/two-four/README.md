# Uniform sums of independent dice

**[论文全文 · Read the paper](paper.pdf)** · [LaTeX 源码 · Source](src/) · [Lean 定理 · Theorem](../../R42/lean/Uniform42.lean#L70) · [项目首页 · Project](../../README.md)

Green28 Research · 17 December 2026 · Research draft 3

If two independent dice with finite integer supports have a uniform sum, must both dice be fair? This paper proves the implication when one die has at most two distinct positive probabilities and the other at most four. Every attainable sum then has a unique representation. The proof places no prior bound on the number of representations.

**第三稿新增附录 A。** 去掉第二枚骰子的概率种数限制后，若第一枚恰有两种正概率，且其比值 $a$（小除以大）的代数次数为三，则和均匀要求 $a^3+a=1$。这是一条必要条件。当时留下两种三点排列。详见[配套研究笔记](../../notes/cubic-ratio/)。

**New in draft 3.** Appendix A proves a necessary condition with an unrestricted second die. If the first die uses exactly two positive probabilities whose ratio $a$ has degree three, a uniform sum forces $a^3+a=1$. The [companion notes](../../notes/cubic-ratio/) examine the locations of the smaller-probability labels. Theorem 1.1 is unchanged.

**第三稿之后 · After draft 3**　恰好三个点数取小概率时，[后续研究笔记](../../notes/three-labels/)已用书面证明排除 II 型，I 型仍开放。此进展独立于原 PDF 和 Lean 主定理。

For exactly three lighter labels in the cubic case, the [follow-up notes](../../notes/three-labels/) rule out case II by a written argument. Case I remains open. This result postdates the PDF and is separate from the Lean theorem.

[上一稿 · Draft 2 (PDF)](https://github.com/mh436/Green28-Research/blob/263569c024f71568ddacd480aabfa6864c5a6495/papers/two-four/paper.pdf)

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

## 阅读与复核 · Reading and verification

| 页码 · Pages | 内容 · Contents |
| --- | --- |
| 1–2 | 主定理、概率与多项式的对应、前作比较 · Theorems, polynomial formulation and prior work |
| 3–7 | 三次域中的整数坐标、二次型与核心矛盾 · Integer coordinates, the norm and the central contradiction |
| 7–14 | 为什么只剩三次域，为什么一定出现位置 $j$ · Proofs of the two reductions |
| 14–16 | 推论、适用范围、Lean 声明与文献 · Extensions, scope, formal statements and references |
| 17–18 | 附录 A，三次比值的必要条件 · Appendix A, a necessary condition on cubic ratios |
| 19–20 | 中文摘要与导读 · Chinese abstract and guide |

Lean 4.12.0 已验证[多项式主定理](../../R42/lean/Uniform42.lean#L70)。概率解释、一般投影引理、第 8 节的推广和附录 A 采用书面证明。本文由 AI 辅助完成，尚未经过独立同行评审，不主张原创优先权。

Lean 4.12.0 checks the polynomial theorem. The probability translation, the projection lemma for general parameters, the extensions in Section 8 and Appendix A are written arguments. This AI-assisted draft has not undergone independent peer review and makes no priority claim.

[证明基线 · r42](https://github.com/mh436/Green28-Research/tree/4ace019b75ff6ce06cdffac30e1b3c347ebf8947) · [公理审计 · Axiom log](../../R42/logs/audit.txt) · [复现 · Reproduction](../../R42/REPRODUCE.md) · [许可与署名 · Attribution](../../LICENSE.md)
