# 从三个轻位到跨度界 · From three light labels to a span theorem

[项目首页 · Home](../README.md)　[全项目成果表 · All results](../RESULTS.md)　[论文与图解 · Papers](../papers/)　[复核 · Verification](span/VERIFY.md)

**读最新结论**　先读[十点跨度导读](span/)。如果只想知道为什么三个轻位不行，直接看[三次比值的证明](span/ratio.md)。想了解原先 I 型和 II 型是怎样解决的，再往前读。

**Start with the [current statements](span/)** or the [English proof guide](span/english.md). The earlier case analysis explains how the proof developed. The newer route starts directly from the two probabilities on the first die.

## 一条问题线索 · One question through the archive

假定所有可达的和等概率，第一枚独立整数骰子恰有两种正概率，小与大之比 $a$ 为三次代数数。两枚支撑都有限。称取得小概率的点数为轻位，其余为重位。这里一直允许另一枚骰子有任意多种正概率。

Assume a uniform sum of two independent dice on finite integer supports. The first die has two positive probabilities with a cubic smaller-to-larger ratio $a$. Labels with the smaller probability are light, the others heavy. No bound is placed on the number of probability levels of the partner.

| 读者的问题 · Question | 目前能回答什么 · Answer | 进入证明 · Proof |
|---|---|---|
| 比值可以任取吗？<br>Which ratio is possible? | 只能是 $a^3+a=1$ 在 $(0,1)$ 内的根。<br>Only the root in $(0,1)$ survives. | [Degree-three input](span/lean/Actual106R.lean#L38) |
| 恰好三个轻位呢？<br>Exactly three light labels? | 已排除，间距不限。更一般地，轻位集合不能关于自身中点对称。<br>Impossible at any spacing. A symmetric set of light labels is also impossible. | [Unequal sums](span/lean/Sums106R.lean#L11) |
| 重位对称时呢？<br>Symmetric heavy labels? | 重位包括两端且关于中点对称时，必有 $3m<4k$，其中 $m,k$ 分别为重、轻位个数。<br>With both endpoints heavy, symmetry forces $3m<4k$ for heavy and light counts $m,k$. | [Reflection](reflection/lean/Dice103.lean) |
| 四个轻位能挤多近？<br>How close can four light labels be? | 轻位跨度至少 12，第一枚总跨度至少 17。格距可放大这两个界。<br>Light span at least 12 and full span at least 17, scaled by any common grid step. | [Grid bounds](span/lean/Metric112R.lean#L12) |
| 十一个点数还缺什么？<br>What remains at eleven labels? | 只有两重九轻或六重五轻可能违反跨度界。<br>Only counts $(2,9)$ and $(6,5)$ could violate the bounds. | [Boundary](span/lean/Counts112R.lean#L27) |

**三个容易混淆的概念**　两种概率可以对应很多点数。点数个数与跨度不同。第一枚的跨度与和的跨度也不同。例如[图中的第一枚](span/scale.svg)用两种概率，九个点数，跨度 64。

A die can have many labels at one probability level. Counting labels differs from measuring their span, and a single die's span differs from the span of the sums. The [illustration](span/scale.svg) has two probability levels, nine labels and span 64.

## 原始路径与后续证明 · Earlier routes and later proofs

| 阶段 · Rounds | 这一阶段的作用 · Contribution | 后续 · Where it leads |
|---|---|---|
| [R43–R47](cubic-ratio/) | 三次根、轻位不对称及三轻位的两种排列。<br>Written classification into two arrangements. | [早期分类 · Classification](cubic-ratio/proofs/guide.md) |
| [R48–R54](three-labels/) | 由平移和反读独立排除 II 型。<br>A separate exclusion of case II. | [II 型终点 · Case II](three-labels/proofs/r52/close.md) |
| [R55–R100](type-i/INDEX.md) | 逐步限制 I 型各段间距。这条历史路线保留 46 轮原文。<br>Spacing restrictions on case I, with all 46 reports. | [R100 的界 · Earlier bounds](type-i/) |
| [R101–R103](reflection/) | 反射法给出独立定理，覆盖 I 型全部间距。<br>The reflection theorem handles all spacings in case I. | [Theorem B.1](../papers/two-four/paper.pdf#page=19) |
| [R104–R106](span/ratio.md) | 从三次条件直接证明至少四轻，不必把早期纸面分类当作输入。<br>Formal exclusion directly from degree three. | [声明 · Statements](span/logs/highlights-106.txt) |
| [R107–R109](span/intervals.md) | 由反射和计数约束给出跨度界。<br>Two count intervals give span bounds. | [声明 · Statements](span/logs/highlights-109.txt) |
| [R110–R112](span/proof.md) | 补上五重四轻违反跨度界的全部情形。<br>Close every possible violation at five heavy and four light labels. | [声明 · Statements](span/logs/highlights-112.txt) |

前作中“开放”“待验证”等措辞按原文保留。判断一个结论在今天的证据范围，请查[总览](../RESULTS.md)及对应定理的完整类型。

Archived reports preserve open questions as they stood at the time. For the scope of the evidence, use the [results guide](../RESULTS.md) and the linked theorem signatures.
