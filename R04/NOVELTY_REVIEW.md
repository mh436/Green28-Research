# R04 文献及优先权复核

核查截至 2026-12-04（UTC+8）。本文以首一、非负实系数分解定义公平性。R04 的等次结果覆盖第二层重叠 $d=2k-2,\ L=3k-4$。不等次结果在 $g=L-v>0,\ |v-w|\le g,\ \min(v,w)\le g+2$ 时只需一块公平。一般重叠层有带显式参数的条件归约。核查中没有找到先前直接陈述这三项结果的文献。Google DeepMind 的 Formal Conjectures 仍将一般命题 `green_28` 标记为 `research open`，并给出离散卷积的正式题面。[公开 R03 固定快照](https://github.com/mh436/Green28-Research/tree/9aee23031798fe41c320afc7b35908802b436932) · [DeepMind 上游 Lean 源码](https://raw.githubusercontent.com/google-deepmind/formal-conjectures/main/FormalConjectures/GreensOpenProblems/28.lean)

## 文献所处理的对象

| 来源 | 可用结论及其量词 |
| --- | --- |
| Hasanbegović，arXiv 预印本，2026-11-10 | 定理 4 在低块 $V$ 公平时要求 $L\ge\max(2v,w)$，反向可对公平的 $W$ 使用同一定理。§2 给出首个分数位置必须在两个因子同时出现等限制，§3 定理 3 处理实际因子支持回文的情形。反读及把已证公平的乘积再当低块都已出现在原文中。[§§2–4](https://arxiv.org/html/2611.14596v1) |
| Cairn C-64，机器验证登记，2026-11-28 | 两块同次 $d\ge2$，低块公平，$L\ge2d-1$。页面固定的 Lean 命题和验证记录都可查。第二层的原切口有 $3k-4<4k-5=2d-1$。[C-64](https://cairn-commons.com/claims/C-64) |
| 项目公开 R03 | 等次第一层给出 $d=2k-1,\ L=3k-2$，两个原窗公平且任一整块公平。不等次闭版另有四个弱几何不等式及两个局部窗。R03 已使用固定宽度反读来处理顶窗开头的零项。[第一层](../R03/proofs/overlap.md) · [不等次闭版](../R03/proofs/unequal-closed.md) |
| Ghidelli，2022 年预印本 | 引言提及指定因子次数至 4，主定理排除 $1+ax^2+x^5$。本次查得 arXiv 与 Research Square 的版本，未核实该题目的同行评审期刊条目。[arXiv 全文](https://arxiv.org/html/2209.09843) · [Research Square 版本](https://doi.org/10.21203/rs.3.rs-2112506/v1) |
| Hare，同行评审期刊《Experimental Mathematics》，2025 | §6 明确说明一方次数至 6、另一方次数任意时无反例。表 5.1 中次数 8 也余零，次数 7 已有未决项，至 15 共余 975 种。R04 纯子积中的一方至多二次可直接援用此结论。项目另给出初等证法与 Lean 实现。[期刊文章](https://www.tandfonline.com/doi/full/10.1080/10586458.2025.2527786) · [期刊审稿说明](https://www.tandfonline.com/journals/uexm20) · [原文 §§5–6](https://arxiv.org/html/2307.07363#S5) |
| Dvorsky 的 arXiv 预印本与 Baravelli 的 Hexagon 预印本及形式化登记 | Dvorsky v2 定理 1.1 汇总 $1+ax^2+x^b$ 的 $b\ge7$ 全范围。定理 1.2 处理高次，奇数 $7\le b\le339$ 采用其另一手稿。Baravelli 的 Hexagon v2 直接处理有三个非零项的任一实际因子，另一因子的次数任意。给定一份三项式分解时它适用。欲断言一个乘积公平则须覆盖其所有非负首一分解。[Dvorsky](https://arxiv.org/html/2608.19173v2#S1) · [Baravelli 及形式化登记](https://hexagonmath.org/2611.00674v2) |
| Zhang 与项目有限证书 | Zhang 2026-06-16 的作者报告将**乘积总次数**推至 66，10,501,314 个叶系统均有精确证书。其 GitHub 项目说明记为 45。项目本地独立重放到 32 次。度数为 66 的结论在本文作外部输入。[MathOverflow 作者报告](https://mathoverflow.net/questions/339137/why-do-polynomials-with-coefficients-0-1-like-to-have-only-factors-with-0-1) · [作者仓库](https://github.com/dzhang314/ZeroOnePolynomials) · [R02 证书](../R02/proofs/finite-certification.md) |

## P0 及 P1

在第二层 $k\ge3$，块间距为 $g=k-2$，总次数 $5k-6$。R03 的等次第一层容许 $2g\ge d-1$，此处 $2g=d-2$。旧不等次闭版在这个切口要求 $2g\ge d$。两个原窗各有 $k+1$ 个位置，可有零系数。R04 处理只在原窗或靠近原窗处出现的额外配对，并在纯子积中调用已知的二次因子事实。反读给出的“任一块公平”机制已有先例。[第二层证明](proofs/second-layer.md)

可取支持 $[0,d]\cup([L,L+d]\setminus\{L+1\})$，$k\ge4$。低块及两个端窗都是完整几何和，已知公平。支持非回文。跨中点的相邻支持切口只有 $(d,L)$，反向仍为 $(d,L)$。若旧等次判据允许低高块内端补零，其共同半宽 $D$ 仍需 $5D\le2(5k-6)+1$，故 $D\le2k-3$，已有低块顶项 $d=2k-2$ 落在补零空档中。$k\ge15$ 时总次数超过 66。这个例族检验了重选切口和有限总次数两个具体问题。它的公平性仍可能有其他证明。[几何和及回文情形的文献脉络](https://arxiv.org/html/2209.09843) · [独立推导](proofs/referee.md)

P1 写 $g=k-h>0$。任意分解中的前后交叉位置给出两端和一个可能的中央带，统一推出以下条件归约。若所有含有至多 $2h+3$ 项实际因子的二值分解均公平，则一整块及两个原窗公平给出整式公平。固定 $h$ 仅限制项数，指数仍可任意大。只有实际中央项的分支另可按指数层压缩为有界总次数问题。这与 Hare 的固定因子次数、Zhang 的固定乘积次数以及 Baravelli 的三项界各有区别。取 $h=2$ 时，R04 的 P0 已用直接证法消除了七项输入。[一般带框架及稀疏转移](lean/BandSparse.lean) · [中央分支及碰撞范围](proofs/adversarial.md)

## P2 的双向旧界和新增区域

设 $D=\max(v,w)$，$m=\min(v,w)$，$g=L-v$。R03 四个闭条件等价于 $|v-w|\le g,\ D\le2g$，并另需 $g>0$。反读变 $(v,w,g)$ 为 $(w,v,g)$，两个窗口的跨度 $v-g,w-g$ 对换，固定宽度反读处理初始零项。若有 $\mathcal F(K)$，两个窗口直接由 $D-g\le K$ 判定。因而优化后的 R03 几何和窗口次数基线为

$$g\ge\max\bigl(1,|v-w|,\lceil D/2\rceil,D-K\bigr).$$

此式使用充分的次数界。给定的窗口自身公平时，还可以直接套用 R03。若某个窗实际比名义跨度短，亦可单独检验。Hasanbegović 定理 4 若以公平的 $V$ 为低块，要求 $g\ge\max(v,w-v)$。在反向以公平的 $W$ 为低块时，要求 $g\ge\max(w,v-w)$。两个方向仅能使用实际已知公平的一方。[R03 定理原型](../R03/lean/UnequalClosed.lean) · [Hasanbegović 定理 4](https://arxiv.org/html/2611.14596v1#S4)

R04 的条件为 $|v-w|\le g$ 和 $m\le g+2$，免去两个窗口和有限输入。在 $D\le2g$ 的重叠区，它减少了公平性假设。在 $D>2g$ 时，宽一端带只可能新添 $(m,D)=(g+1,2g+1)$。把宽一增至宽二后还可有 $(g+2,2g+1)$ 或 $(g+2,2g+2)$。宽一因子本身至多三项，已落入 Baravelli。宽二的非二值候选被系数递推缩成 $1+\beta x^2+x^b$ 或其反读，这一余型也有既有排除定理。R04 从整积分块推出端带，并在该几何中仅用一个短前缀和单位碰撞自行排除余型。一般四项因子的公平性未由此推出。[宽二纸面证明](proofs/width-two.md) · [分类与交叉形式化](lean/ThinTwo.lean)

取 $m=g+2,\ D=2g+2,\ v=D,\ w=m$，则 $n=2v$。让低块完整，高块只有首尾两项。原切口 $D>2g$，宽一也欠一个单位。除原切口以外，另一个与中点相接的相邻切口为 $(v-1,v)$，其间距为 1。其他切口不横跨中点，因而同样无法满足旧不等次几何。补零只会缩小可用空档。旧等次界也无法容下已占据的中点。$g=16$ 即给出 68 次示例。[全部切口及两方向的可复现计算](experiments/gap_comparison.py) · [记录](evidence/gap-comparison.json)

**这个高块只有两项的宽二例族已有短证。** 在反向，支持为 $S^*=\{0,w\}\cup[v,2v]$，$v=2w-2$。若 $w\ge6$，最早分数位置 $t$ 须有 $t,2t\in S^*$，故 $t=w$ 或 $v$。取 $c=v+w-1$，因 $2w<c<v+w<2v$，它没有两个正支持指数之和的表示。于是 $c+t$ 须在支持中。两候选分别给出 $2v+1$ 或更大，矛盾。也可比较同一参数的稠密高块，支持改为 $[0,v]\cup([v+g,n]\setminus\{v+g+1\})$。此时上述间距仍不够，但两个方向的唯一不可拆正点均为 1，且 $1,2$ 均在支持内，所述首分数必要条件允许 $t=1$。[已有系数法的推导](../R03/NOVELTY_REVIEW.md) · [两个方向的独立核算](proofs/referee.md)

## P3 的优化范围

在 $d>0,\ d<L$ 下，给定 $\mathcal F(K)$ 并固定行 $2K\le d+2$，与允许选取任意较小参数的旧界相比，只有 $(d,L)=(2K-2,3K-4)$ 是新增点，且须 $K\ge3$。若新旧**两边**都允许选所有 $t\le K$，全平面的差集为

$$\{(2t-2,3t-4): 3\le t\le K\},$$

共 $\max(K-2,0)$ 个点。证明可取实际所需最小窗宽 $t=\max(2d-L,0)$。新界要求 $2t\le d+2$，旧界要求 $2t\le d+1$。恰有 $2t=d+2$ 时形成上述差集。角点的总次数 $5t-6$ 若已在 $\mathcal F(K)$、本地已检验的 32 次、或另行采用的外部 66 次内，就应从对应的实例增量中扣除。比如 $K=10$ 的一行角点是 $(18,26)$、总次数 44。全平面八个角点中仅三个超过 32，全部在 66 以内。$K=32$ 有三十个角点，其中十八个超过 66。[形式转移](lean/LayerTransfer.lean) · [四行独立枚举](evidence/gap-comparison.json)

本次按英文术语核查 arXiv、MathOverflow、Cairn、Hexagon、公开代码及其所引原文，并检索到 12 月 4 日为止的相关记录。Google Scholar 的直接查询未返回可核查页面。以上是对命题量词和具体推论的项目内独立审查，优先权仍需领域研究者复核，尤其应留意其他概率论术语下的既有归约。[Green 的问题集](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=16) · [问题跟踪](https://cairn-commons.com/problems/green-28)
