# Green28-Research

**两枚独立骰子的每个可达和都等概率，能推出两枚骰子各自公平吗？**<br>
**If every attainable sum of two independent dice is equally likely, must both dice be fair?**

[按问题查成果 · Results](RESULTS.md)　[按轮次查进展 · R01–R112](RESULTS.md#rounds)　[论文与图解 · Papers](papers/)　[验证 · Verification](VERIFY.md)

这是 [Green 第 28 题](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=16)，也称 Letac 骰子猜想。每枚骰子只取有限个整数点数，允许负数和跳号。重复标号的概率先相加。公平指所有不同点数等概率。**本项目已证明若干特殊情形，一般情形仍未解决。**

This is Letac’s dice conjecture, listed as Green’s Problem 28. The supports are finite sets of integers, possibly negative or with gaps. Combine probabilities at repeated labels. Fairness means equal probability for every distinct label. **The results here settle special cases. The general question remains open.**

<a name="results"></a>
<a name="weights"></a>

## 哪些条件能推出公平？ · When does fairness follow?

以下每行单独成立，前提都是和在可达值上均匀。Each row gives a separate sufficient condition under the uniform-sum hypothesis.

| 已知条件 · Given | 已证明 · Result | 证据 · Evidence |
|---|---|---|
| 一枚至多 **2 种**正概率，另一枚至多 **4 种**。<br>At most **2** and **4** probability levels. | 两枚都公平，每个和只有一种表示。点数个数与间距不限。<br>Both dice are fair and each sum has a unique representation, for arbitrary supports. | [R42 证明 · Proof](R42/proofs/two-four.md) · [Lean](R42/lean/Uniform42.lean#L70) |
| 至多 **25** 个不同的和。<br>At most **25** attainable sums. | 两枚都公平。恰有 19 个和时，至少一枚是常量。<br>Both are fair. At exactly 19 sums, one die is constant. | [≤19 · Lean](R33/lean/Nineteen33.lean#L63) · [20–25 · Lean + 枚举 / enumeration](RESULTS.md#sums) |
| 一枚的所有概率都属于同一全实数域。<br>All probabilities on one die lie in one totally real field. | 两枚都公平。点数个数和概率种数不限。<br>Both are fair with no count restriction. | [R21 · Lean](R21/lean/StandardReal21.lean#L48) |
| 最大和与最小和相差至多 **32**。<br>The span of the sums is at most **32**. | 两枚都公平。<br>Both are fair. | [≤24 · Lean](R07/lean/Through24.lean) · [≤32 · 精确证书 / certificate](R02/proofs/finite-certification.md) |

<a name="cubic"></a>

## 另一枚骰子不设限 · An unrestricted partner

**新结果 · R104–R112**　[六页图解 · Illustrated note](notes/span/span.pdf) · [完整条件 · Statements](notes/span/) · [English proof guide](notes/span/english.md) · [Lean](notes/span/VERIFY.md)

第一枚恰有两种正概率。称取较大概率的点数为重位，取较小概率的为轻位。若小概率与大概率之比 $a$ 在有理数上的代数次数为三，则 **$a^3+a=1$，至少有四个轻位，且轻位集合不关于自身中点对称**。这条结论已经[从实际卷积条件在 Lean 中证明](notes/span/lean/Actual106R.lean#L38)。

Suppose the first die uses two probabilities and their smaller-to-larger ratio $a$ has degree three over the rationals. Then **$a^3+a=1$ and at least four labels carry the lighter probability**. Those labels cannot be symmetric about their own midpoint. The second die may have any finite number of labels and probability levels.

**第一枚至多有十个点数，或恰有四个轻位时**，记 $D$ 为第一枚的点数跨度，$S$ 为轻位跨度，$q$ 为从两端各走到最近轻位所需的两个距离中较大的一个。必有

**For at most ten labels on the first die, or exactly four light labels**, write $D$ for the span of the first die, $S$ for its light-label span and $q$ for the larger outer gap. Then

$$
D\ge4q+5,\qquad 2S\ge D+7.
$$

![重位用圆点，轻位用菱形。Heavy circles and light diamonds on a span of 64.](notes/span/scale.svg)

上图第二条界成立，但第一条要求跨度至少 65。只差 1 就足以排除所有搭档。符合两条界的排列未必能实现。到十一个点数时，只有两重九轻或六重五轻可能违反这组界。[手算这个例子](notes/span/README.md) · [五重四轻的证明](notes/span/proof.md) · [不限点数的计数区间](notes/span/intervals.md)

The second inequality holds here, but the first requires at least 65. Missing by one rules out every partner. These are **necessary conditions**. Passing both tests does not establish existence. At eleven labels [two possible exceptions to the bounds remain](notes/span/lean/Counts112R.lean#L27), with heavy and light counts $(2,9)$ or $(6,5)$.

<a name="paper"></a>

## 从哪里读起 · Reading routes

- **论文 · Paper**　[Uniform sums of independent dice](papers/two-four/paper.pdf) · [中文导读](papers/two-four/paper.pdf#page=25) · [LaTeX](papers/two-four/src/). 第五稿收录两种对四种定理和 R103 反射定理。Draft 5 covers the two-by-four and reflection theorems. [R104–R112 follow-up](notes/span/).
- **三次比值 · Cubic ratios**　[从两种排列到反射定理 · How cases I and II were closed](notes/) → [三轻位排除 · Three light labels](notes/span/ratio.md) → [十点跨度 · Ten-label bound](notes/span/lean/SpanTen112R.lean#L7).
- **反例的必要条件 · Constraints on a counterexample**　若第一枚只有一个点数的概率低于最大值，另一枚至少有 11 种正概率，和至少有 26 个。[One light label forces at least 11 probability levels on the partner and 26 sums.](RESULTS.md#algebra)
- **与前作比较 · Related work**　[早期方法、适用范围与文献 · Earlier arguments, scope and references](RESULTS.md#weights).

<a name="sums"></a>
<a name="algebra"></a>
<a name="blocks"></a>
<a name="degree"></a>

[和的数量 · Sum counts](RESULTS.md#sums)　[代数限制 · Algebraic constraints](RESULTS.md#algebra)　[五层双区块 · Two blocks](RESULTS.md#blocks)　[次数与证书 · Degrees](RESULTS.md#degree)

<a name="verify"></a>

## 复核 · Verification

在仓库根目录运行，核对 R101–R112 的记录并重放精确计算。Use Python 3.11+ at the repository root to check the records and replay the arithmetic. This command does not rebuild Lean.

```sh
python -I -S -B -X utf8 notes/span/replay.py
```

[验证范围及独立重编 · Verification and kernel build](notes/span/VERIFY.md) · [早期结果 · Earlier checks](VERIFY.md) · [纠错 · Issues](https://github.com/mh436/Green28-Research/issues) · [许可与署名 · License](LICENSE.md)

本项目由人协调，AI 系统承担了主要研究和证明工作。结果经项目内部复核，尚未经过独立同行评审，不主张原创优先权。

Human-coordinated, AI-assisted research. AI systems developed most of the arguments and proofs. Verification was internal. The results have not undergone independent peer review. No priority claim is made.
