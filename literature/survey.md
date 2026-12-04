# 文献与查重记录

检索截止日为 2026 年 12 月 4 日（香港）。查到了对多个无限子族的证明和有严格证书的有限计算。所检索的原始问题集、论文、正式登记和公开讨论中，一般情形仍为开放问题。下列“作者报告”均区分于本项目亲自重跑的计算。

## 命题、历史与形式化的含义

- Green 的 *100 Open Problems* 第 16 页第 28 题明确写的是整数值、有限支持、相互独立，以及和在其实际值域上均匀。这里的值域按分布的正支持理解。Green 追述了 Stack Exchange 提问和 MathOverflow 讨论。Ghidelli 和 Hare 将一般问题追溯到约 1969 年的 G. Letac，此处保留这一历史归属的间接性质。[Green 原稿](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf) · [Amiot 的原提问](https://math.stackexchange.com/questions/3325163/the-coefficients-of-a-product-of-monic-polynomials-are-0-and-1-if-the-polyn) · [Ghidelli，§1](https://arxiv.org/html/2209.09843)
- DeepMind 的 `green_28` 以两个整数上的 PMF 表示边缘分布，`indepSum` 先后独立抽样再返回两值之和。两支持有限，均匀性用等于某一非空有限集上的均匀 PMF 表达，允许中间有空档。文件标为 `research open`，包含占位证明。R01 已逐项对照自然语言。[DeepMind 形式化命题](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/GreensOpenProblems/%C2%AB28%C2%BB/)
- MathOverflow 的原串提供了端点系数界、有限次数计算、回文情形和无穷幂级数讨论。无穷幂级数中的构造不能给出此有限支持问题的反例，其中有限乘积才有的最高次项约束很重要。[MathOverflow 339137](https://mathoverflow.net/questions/339137/why-do-polynomials-with-coefficients-0-1-like-to-have-only-factors-with-0-1)

## 已有的特殊情形与证明手段

| 来源与载体 | 可核对的结论、假设与方法 |
| --- | --- |
| Krasner 与 Ranulac，1937 年，科学院刊物 | *C. R. Acad. Sci. Paris* 204，397–399，处理 $1+x+\cdots+x^{N-1}$。Ghidelli 说明其论法可推广到回文 0–1 乘积。通过指数平移及按步长分组也能覆盖支持为等差数列的情形。原期刊书目信息本轮据后续作者的明确引用核对。[Ghidelli 的历史和书目](https://arxiv.org/html/2209.09843) · [MathOverflow 的区间讨论](https://mathoverflow.net/questions/345884/if-the-sum-of-two-independent-random-variables-is-discrete-uniform-on-a-dot) |
| Luca Ghidelli，arXiv 2022 | 排除 $1+a x^2+x^5,\ 0<a<1$ 作为非负分解的一个因子，另一因子次数任意。系数递推给出必须满足的等式，用结式和根的定量估计处理参数。本文献按核实的预印本归档。[摘要与版本](https://arxiv.org/abs/2209.09843) · [全文](https://arxiv.org/html/2209.09843) |
| Kevin G. Hare，同行评审期刊 *Experimental Mathematics*，2025 年 7 月 15 日在线，预印本 2023 | 将因子系数标为零、一、严格介于两者之间。递推及不可能和首先剪枝，剩余情况使用符号消元、Gröbner 基与实量词消去。次数统计见下节。[出版社与 DOI](https://doi.org/10.1080/10586458.2025.2527786) · [预印本全文](https://arxiv.org/html/2307.07363) |
| Alexander Dvorsky，arXiv 2608.19173v2，2026 年 9 月 1 日 | 对 $1+a x^2+x^m$，高次定理处理奇数 $m\ge341$，偶指数有短递推。中间奇数 $7\le m\le339$ 的依据是作者在该文中引用的 8 月 4 日 companion v4 手稿。高次论证结合首次出现零的约束、特征根近似和尾项估计。R01 未取得 companion 的独立证书。[论文版本](https://arxiv.org/abs/2608.19173v2) · [定理 1.1、1.2 及依赖说明](https://arxiv.org/html/2608.19173v2) |
| O. U. Kenjaev，2026 年 10 月 12 日作者手稿 | 定理 1.2 处理 $1+a x^3+x^m,\ 0<a<1,\ m\ge4,\ 3\nmid m$，采用首次零项和区间证书。此为作者网站上的稿件，R01 未复跑其证书。[作者 PDF](https://otakhonkenjaev.com/papers/zero-one-trinomials-b3/Kenjaev_trinomials_b3.pdf) |
| Emina Hasanbegović，arXiv 2611.14596v1，2026 年 11 月 10 日 | 定理 4 给出 $F=V+x^{n-\deg W}W$、$V$ 公平且 $n\ge\max(\deg W+2\deg V,2\deg W)$ 时的充分条件。文中还讨论两个因子同次位置的非整系数、无正指数与其倍数 2 同时出现的情形，以及因子支持的反射对称。摘要省略首一这一规范，本项目始终明确写入，若允许常数重标度，结论会立即失效。[论文](https://arxiv.org/abs/2611.14596) · [定理与证明](https://arxiv.org/html/2611.14596v1) |
| Alessandro Baravelli，Hexagon 预印本 v2，2026 年 11 月 20 日，另有 Palomar 登记 | 任一因子恰含三个非零项，间距任意，另一因子次数任意。作者标明由 AI 生成证明及形式化。利用二维排列中的连续系数、代数共轭下的增长和 Fourier 估计。原入口 v1 已有 v2。应将其计为有外部形式化验证记录的子定理。[v1 历史](https://hexagonmath.org/2611.00674v1) · [v2](https://hexagonmath.org/2611.00674v2) |
| Cairn C-64，2026 年 11 月 28 日，机器核验的公开引理 | 两块均为 $d\ge2$ 次、常数项 1，低块公平，将等次情形的位移下界从 $2d$ 改为 $2d-1$。截取低块之后，原证明直接处理临界次数配对。网页列出精确 Lean 陈述、修正 C-63 的原因及机器状态。R01 未重跑该工程。[C-64 及其审查记录](https://cairn-commons.com/claims/C-64) |
| Tho Nguyen Xuan、Duc Hiep Pham、Huong Pham Lan，arXiv 2609.09215，邻近问题 | 作者证明对每个 $\epsilon>0$，允许系数落在 $[-\epsilon,1+\epsilon]$ 后存在非平凡分解，其构造的余因子有负系数。它解释了容差搜索会出现的“几乎反例”。[预印本](https://arxiv.org/abs/2609.09215) · [定理与系数符号](https://arxiv.org/html/2609.09215v1) |

就三项式登记而言，已核查固定版本 Palomar JSON 和 GitHub 的 `Challenge.lean`。多项式目标明确量化 $\mathbb R[X]$、首一、逐系数非负、支持基数 3 和乘积二值。另一个目标使用独立随机变量的有限原子质量支持。挑战文件固定题面，验证记录另指向 `Solution.lean`。登记状态为 registered，固定 Git 提交为 `7241a53bed334df9cf8ef635d51e32ae29706a9e`，列出的检查器包括 nanoda、con-ron，允许的逻辑公理为 propext、Classical.choice、Quot.sound。这是第三方登记和语义核对，本轮没有重编其工程。[Palomar 登记](https://palomar-registry.org/entry?id=PALOMAR-2026-11-20-000022&version=1) · [版本化 JSON](https://data.palomar-registry.org/entries/PALOMAR-2026-11-20-000022-v1.json) · [固定版本题面](https://github.com/esonde/unfair-polynomials-conjecture/blob/7241a53bed334df9cf8ef635d51e32ae29706a9e/lean/v2/Challenge.lean)

## 计算覆盖的三种口径

| 对象 | 公开范围 | 证据性质 |
| --- | --- | --- |
| 固定乘积次数 $\deg C$ | 原帖整理了 Alekseyev 到 26、Peter Mueller 到 32 的进展。David Zhang 的仓库 README 写到 45，本人在同一讨论中报告到 66。 | 45 的计算用不可行性证书，66 的报告称覆盖 10,501,314 个不同叶系统，用浮点 LP 定位后再求精确有理证书。帖子提及的 70 是预期目标。R01 只引用已查见的记录，未重放大型计算。[原讨论与 Zhang 答案](https://mathoverflow.net/questions/339137/why-do-polynomials-with-coefficients-0-1-like-to-have-only-factors-with-0-1) · [作者仓库](https://github.com/dzhang314/ZeroOnePolynomials) |
| 固定一个因子的次数和系数模式 | Hare 的表 5.1 枚举 $\deg A\le15$ 的 7,141,686 个含非整系数模式，留下 975 个未决，$\deg A\le6$ 全部排除。 | 对已排除的模式，结论约束任意有限余因子，程序另设递归深度和计算时间上限，未决只表示未完成排除。表中度量是候选模式数量。[Hare，§4–5、表 5.1](https://arxiv.org/html/2307.07363) |
| R01 固定乘积次数 | 正式证书覆盖 $\deg C\le10$，系数定义域是全体非负实数。 | 本轮的乘积次数上限低于公开覆盖范围，研究用途是独立复现和为双区块判据提供小多项式输入。[实验与证书](../proofs/finite-certificates.md) |

## 查重与选题

检索使用了论文题名、编号、作者与主题组合，覆盖 arXiv 版本与参考文献、期刊 DOI、MathOverflow、Math Stack Exchange、Hexagon 版本历史、Palomar 固定记录、Cairn 问题页和代码仓库。专门检索了 `unfair polynomial two blocks 2d-2`、`Green 28 equal-degree blocks gap`、`prefix suffix fairness polynomial two blocks`、`three halves gap` 及相近写法。另核查了截至当日涉及“已解”“四项式”和 December 2026 的搜索结果。未定位到与本轮两端截断判据同文或等价的已验证陈述。公开检索对未索引稿件、其他语言和更一般的因子分解定理覆盖有限。[Green 28 的跟踪页面](https://cairn-commons.com/problems/green-28) · [最接近的结构性前作](https://cairn-commons.com/claims/C-64)

三项式已存在一般性登记结果，因此本轮只用它的极小次数例子测试代数程序。乘积次数 10 的复现不构成新纪录。原创探索集中于等次、常数项 1 的两个区块，研究 $L<2d-1$ 后低阶乘积越过间距时能否继续推出公平。一般四项式和任意支持的一般猜想留待以后。[本轮推导](../proofs/two-blocks.md)
