# I 型间距证明归档 · Case I spacing archive, R55–R100

[项目首页 · Project](../../README.md) · [论文 · Paper](../../papers/two-four/) · [两种排列 · Two arrangements](../three-labels/) · [证明索引 · Index](INDEX.md) · [复算 · Reproduce](REPRODUCE.md)

**直接结论 · Direct result**　若第一枚有两种正概率且比值为三次代数数，[R106](../span/lean/Actual106R.lean#L38) 已证明至少需要四个轻位。以下间距档案中的三轻位假设因而无法实现。

The [formal exclusion of three light labels](../span/ratio.md) now starts at the degree-three hypothesis. For the geometry of larger light sets, see the [span theorems](../span/). [Research path](../)

**I 型已由 [R103 的反射定理](../reflection/)排除。** 本目录保留 R55–R100 的研究记录。在当时的假设下，第一段间距 $g$ 相对于三个轻标签的跨度足够大时，第二段至少是第一段的 **1.5 倍**。新证明对全部间距同时成立。

**[R103 excludes case I](../reflection/lean/TypeI103.lean) for every spacing.** This archive preserves the earlier proof that the second gap is at least 1.5 times the first, once the first gap is sufficiently large relative to the span of the three light labels. The reflection proof does not use this bound.

[新版附录 B · Current Appendix B](../../papers/two-four/paper.pdf#page=19) · [第四稿原间距附录 · Original spacing appendix](https://github.com/mh436/Green28-Research/blob/128ab73d781c569d868cc95de81dabe83ef5a672/papers/two-four/paper.pdf#page=19)

## 在什么条件下 · Hypotheses

两枚骰子独立，各有有限个整数点数，和在它实际能取到的值上均匀。第一枚有两种不同的正概率，较小者恰好出现三次，小与大之比 $a$ 的代数次数为三。第二枚的概率种数、点数间距和每个和的表示数均不限。

The dice are independent with finite integer supports. Their sum is uniform on its support. On the first die there are two positive probability values. Exactly three labels carry the smaller one, and the smaller-to-larger ratio $a$ has degree three over the rationals. There is no bound on the number of distinct probabilities on the second die or on the number of pairs representing any sum.

[三次比值归约](../cubic-ratio/)给出 $a^3+a=1$。[II 型已排除](../three-labels/proofs/README.md)。在 [I 型](Green28-R59/BASELINE.md)，第一枚的点数从 0 延伸至 $D$。选取离小概率点数较近的一端作为起点。三个小概率点数和前三个最大概率点数分别为

$$
p,\ p+e,\ p+S\qquad\text{and}\qquad 0,\ g,\ v.
$$

The two distances from the ends to the nearest lighter label are $p$ and $p+r$, with $r>0$. In this orientation the two internal gaps are $e=2r+d$ and $d$. Write $S=e+d$, $D=2p+r+S$ and $m=\min(2r,d)$. Here $r,d$ are distinct positive integers. The first die's maximum-probability positions are symmetric about $D/2$. No such symmetry is assumed for the second die.

## 能排除多大一段 · Bounds

- **整枚跨度 · Total span.** [R86](Green28-R86/R86_REPORT.md) 给出 $g>S,\ p\ge 6S+37$，因此 $D\ge13S+r+74$。The bound measures distance between extreme labels, irrespective of how many labels occur.
- **两段之差 · Gap difference.** 令 $\delta=(v-g)-g$。[R89](Green28-R89/R89_REPORT.md) 证明 $\delta>0$，[R92](Green28-R92/R92_REPORT.md) 增至 6，[R94](Green28-R94/R94_REPORT.md) 增至 7。Thus $v\ge2g+7$ for all surviving parameters.
- **随间距增长的界 · A bound that grows with $g$.** 取 $c=m$ 若 $g>2S+d$，其余情形取 $c=1$。Set $c=m$ if $g>2S+d$ and $c=1$ otherwise. Then

$$
\boxed{\delta\ge\max\left\{7,\ \min\left(g-2S-d+c,\left\lceil\frac{g+4e+1}{2}\right\rceil\right)\right\}.}
$$

In particular $g\ge 4S+2d-2m$ implies $v-g\ge\lceil 3g/2\rceil$. If $d\le2r$, it suffices that $g\ge4S$.

### 为什么取较小值 · Why the minimum?

若 $v\ge3g$，上式直接成立。若 $2g<v<3g$，第二枚在 $g-S$ 与 $g-2S$ 中恰有一处取最大概率。两条下界分别适用于互斥的排列，因此共同的保证只能取两者中较小的一条，再结合不分方向的下界 7。

For $v\ge3g$ the inequality follows directly. Otherwise the second die has a maximum-probability label at exactly one of $g-S$ and $g-2S$. Each row applies to just one alternative.

| 第二枚的标记 · Mark | 必要条件 · Necessary condition | 证明 · Argument |
|---|---|---|
| $g-S$ | $\delta\ge g-2S-d+c$ | [两次满行 · Saturation](Green28-R100/inputs/current/response.md) · [严格区间 · Interior](Green28-R100/inputs/current/extend.md) · [等号 · Endpoint](Green28-R100/inputs/current/edge.md) · [补论 · Extension](Green28-R100/inputs/current/band.md) |
| $g-2S$ | $2\delta\ge g+4e+1$ | [零窗口 · Empty windows](Green28-R96/proofs/second.md) · [计数 · Capacity](Green28-R97/proofs/late.md) · [首次失效 · First failure](Green28-R98/proofs/firstloss.md) · [断点 · Descent](Green28-R99/proofs/return.md) |

[R100 联合报告](Green28-R100/R100_REPORT.md)保留原界 $c=1$。本版合并了[区间补论](Green28-R100/inputs/current/band.md)。补论用[晚到项的唯一性](Green28-R100/proofs/transfer.md)排除 $0<\delta+2S+d-g<\min(2r,d)$ 且 $g>2S+d$ 的整段。数学条件和两种检查顺序都可逐项查阅。

The [combined report](Green28-R100/R100_REPORT.md) records the initial bound with $c=1$. To see the extra step, write $Z$ for the second die's maximum-weight indicator and $T=(1+X^e+X^S)Z$. At $i=2S+d$ the [late contribution argument](Green28-R100/proofs/transfer.md) gives a new constraint in the extra interval.

$$
T_i+Z_{g+d}\ \le\ 1+T_{g+i}+T_{i-\delta}.
$$

If it failed, the transfer lemma would force the three entries of $Z$ at $g+i,g+i-S,g+i-2S$ to vanish. The last is exactly $Z_{g+d}=1$. The [finite reduction](Green28-R100/inputs/current/band.md) combines this inequality with earlier constraints. The two exact searches rebuild the same 164 tables in different orders. They cover an unbounded parameter range through symbolic inequalities.

### 算一个例子 · An example

设 $r=2,d=3$，于是 $e=7,S=10,m=3$。下表只对必要条件做代入。No actual pair of dice is asserted.

| 第一段 $g$ | $g-S$ 方向的 $v$ 下界 | $g-2S$ 方向的 $v$ 下界 | 共同下界 · Common bound |
|---:|---:|---:|---:|
| 40 | 100 | 115 | **101** |
| 100 | 280 | 265 | **265** |

第一行还用到 [R95](Green28-R95/proofs/ends.md) 的禁位。For $g=40$, the value 100 would have $\delta=20=2S<g$, which R95 excludes. In the second row, $v\ge265$ means a first gap of 100 requires a second gap of at least 165.

## R100 的界限与后续证明 · From R100 to R103

R100 在特定条件下锁定唯一的补量，却不能保证每次补量都迫使更早的缺口出现，尤其难以处理 $v\ge3g$。见[递推中负值的下界](Green28-R100/inputs/current/depth.md)。[后续证明](../reflection/proof.md)让反射前后的读数共用同一枚骰子，直接从所有行的总分推出矛盾。

At R100 the first-failure lemma gave no indefinite descent, and large distances still required an argument. [The new proof](../reflection/) compares two readings of the same partner and uses a global quadratic identity. The R55–R100 bounds here retain their original written proofs and exact finite checks.

**阶段归档 · Checkpoint**　R55–R100. [逐轮索引 · All reports](INDEX.md) · [来源 · Provenance](SOURCES.json) · [检查清单 · Manifest](SHA256SUMS)
