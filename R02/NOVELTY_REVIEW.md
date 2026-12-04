# 原创性、优先权与计算前作

**检索截止为 2026 年 12 月 4 日，UTC+8。** 已找到直接的双区块前作两项。两者都给出较宽间距。没有检索到在相同系数域、块假设及更小间距下普遍推出 R01 的定理。证据支持将双端截断及 R02 临界分类作为**待人类查重的研究贡献**。本地 Git 时间只说明项目内部先后。

## 比较已公开的定理

下表用 $v=\deg V,\ w=\deg W,\ n=L+w$。第一公开时间给出能定位的版本，早期刊物按刊年给出，未经核实的更早时间不作推断。

| 来源、载体、最早定位时间 | 假设与范围 | 间距或核心方法 | 能否直接推出 R01 的全部结论 |
|---|---|---|---|
| Krasner–Ranulac，1937 年科学院刊物。Zhigljavsky、Golyandina、Gryaznov，2016 年期刊 | 和的正支持为整个整数区间。另有回文二值乘积的公平性论证 | 连续几何和、单位根或反读。2016 年研究分解的完整形式 | 区间及回文只是部分支持形状。R01 允许两块内任意缺项。[后续文献和原始书目](https://arxiv.org/html/2209.09843) · [2016 年原文](https://doi.org/10.1016/j.spl.2016.06.006) · [回文情形讨论](https://mathoverflow.net/questions/339137) |
| Filaseta–Matthews，作者稿 2003-07-28，期刊 2004。Sawin–Shusterman–Stoll，预印本 2018，期刊 2020 | 整数多项式的稀疏和，研究有理数域的不可约性及非互反部分 | 对固定块及相应假设控制大位移后的有理因子 | 这些结论不控制非负实因子。首一整数多项式的实因子完全可以有无理系数。[作者原稿](https://people.math.sc.edu/filaseta/research/ZeroOnePolyPap.pdf) · [2018 年预印本](https://arxiv.org/abs/1803.10811) · [期刊记录](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/192/2/113301/irreducibility-of-polynomials-with-a-large-gap) |
| Ghidelli，2022-09-20 预印本。Hare，2023 年预印本、2025-07-15 同行评审期刊在线 | 前者固定因子 $1+ax^2+x^5$。后者按单个因子的零、一、分数模式检验，次数至 15 仍有未决模式，至 6 全排除 | 递推和结式，符号排除、Gröbner 基及实量词消去 | 两块多项式的所有分解没有这种预设的因子形状或次数上界。[Ghidelli](https://arxiv.org/abs/2209.09843) · [Hare 期刊](https://doi.org/10.1080/10586458.2025.2527786) · [Hare 表 5.1](https://arxiv.org/html/2307.07363) |
| Hasanbegović，arXiv v1 于 2026-11-10 提交，PDF 题头为 11 月 13 日 | 定理 4 的低块公平。等价条件为 $L\ge\max(2v,w)$。本文按原猜想的首一标准比较 | 以支持空档排除两因子在同一位置的分数项。另有反读推论及无正指数与两倍同时出现的判据 | 等次化给 $L\ge2d$，与 R01 在较宽区间重合。其反读推论在等次时保留同一下界。[定理 4 与问题](https://arxiv.org/html/2611.14596v1#S4) · [固定版及日期](https://arxiv.org/abs/2611.14596v1) |
| Baravelli，Hexagon v1 页面记 2026-11-19，v2 与 Palomar 登记 11 月 20 日 | 一个实际因子恰有三个非零项，指数与另一因子次数任意 | 差分递推、代数共轭与 Fourier 估计。公开第三方形式化记录 | 不能凭乘积有两块就给每种分解指定三项式因子。下方五项乘四项实例可直接检查。[版本和定理](https://hexagonmath.org/2611.00674v2) · [Palomar 记录](https://palomar-registry.org/entry?id=PALOMAR-2026-11-20-000022&version=1) |
| Cairn C-64，2026-11-28 06:00 UTC 张贴，06:05 通过机器验证。该页说明 C-63 先前有题面排版错误 | 同次 $d\ge2$、两常数项为 1、低块公平、非负实首一分解，写作 $2d\le L+1$ | 截低块，在 $L=2d-1$ 对可能的次数对及饱和系数作个案判断 | 对 $L\ge2d-1$ 直接给出。R01 允许 $2d-2$ 及更小位移。C-64 的机器记录和两份平台审查意见不是期刊同行评审。[精确题面、论证、运行时间](https://cairn-commons.com/claims/C-64) |
| Green 原题与 DeepMind 形式化，原公开问题集 2024 | 两个独立整数随机变量，各自有限支持。和在实际支持上均匀 | 形式化定义陈述一般命题，状态为开放 | 没有可调用的一般证明。[Green，第 16 页](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf) · [DeepMind 题面](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/GreensOpenProblems/%C2%AB28%C2%BB/) |

Hasanbegović v1 的摘要和第一节用非负因子描述猜想，第二节直接使用首尾为 1 的归一化。若字面上允许任意正比例缩放，把两个单位首项因子分别乘以 2 与除以 2 即可改变其系数。对上述间距比较，我们使用其推导中的归一化以及 Green 问题对应的首一实分解。[v1 的因子系数约定](https://arxiv.org/html/2611.14596v1#S2)

2026 年的高次三项式工作、作者主页上的另一三项式特例、关于允许极小负系数的工作及一个卷积不等式讨论也经复查。最后一项的反例使用循环卷积，不能移作整数上普通卷积的反例。滑铁卢 2025 年的研讨会公告描述的是现有方法与后续方向，公告中没有更强间距定理。[Dvorsky](https://arxiv.org/abs/2608.19173) · [Kenjaev 作者手稿](https://otakhonkenjaev.com/papers/zero-one-trinomials-b3/Kenjaev_trinomials_b3.pdf) · [允许负系数的邻近命题](https://arxiv.org/abs/2609.09215) · [MathOverflow 不等式讨论](https://mathoverflow.net/questions/512339) · [滑铁卢研讨会](https://uwaterloo.ca/pure-mathematics/events/student-number-theory-seminar-87)

## 专门排查直接蕴含与替代分块

在乘积次数 80 取 $(d,L)=(30,50)$，两因子分别在 $\{0,29,30,52,53\}$ 和 $\{0,21,25,27\}$ 取单位系数。20 个和各不相同。低块的正指数为 $21,25,27,29,30$，任何两个正次数因子都至少各有 21 次，故它公平。两因子分别有五项、四项，并且两个支持都不反射对称。正向支持包含 25、50，反向包含 1、2。乘积不回文。[整数卷积与分块检查](evidence/geometry.json)

还需排除通过另选分块直接应用旧间距结果。对正向和反向支持的一切相邻占用位置 $(v,j)$，以 $v$ 为末个低项、$j$ 为首个高项。Hasanbegović 需要 $j\ge\max(2v,80-j)$。C-64 需要 $v=80-j,\ v\ge2,\ j\ge2v-1$。实例在两个方向均没有一个合格切口。若某块在分解表达式前端有多余零，平移到首个占用位置只会改善前一不等式。两项前作均在其各自的适用区域有效，这一检查排除了实例上直接换切口的解释。一般有理不可约性、三项式结论和有限搜索也没有上述对所有实分解的统一量词。其他更深层的蕴含仍可能存在。

## 26、32、66 三个外部上界

| 上界与首次定位的公开记录 | 原计算及可得材料 | R02 如何使用 |
|---|---|---|
| 26，Alekseyev，2019-09-04 | 原评论只给范围。没有在该评论找到算法、精度或逐例证书。2019 原帖和 Zhang 后续答案均有引述 | R02 自行复核 169 对次数拆分，92 个候选类型词对全部排除。$\mathcal F(26)$ 可以独立用于转移。[原评论](https://mathoverflow.net/questions/339137#comment850582_339137) · [本轮数据](evidence/finite26-audit.json) |
| 32，Mueller，2019-09-08 | 作者明确称为严格 Gröbner 基运算。该评论未提供可逐条回放的证书 | R02 采用布尔推理及有理恒等式独立复核 256 对次数拆分，无需假定原计算无误。[原评论](https://mathoverflow.net/questions/339137#comment851510_339137) · [本轮数据](evidence/finite32-audit.json) |
| 66，David K. Zhang，2026-06-16 的 MathOverflow 答案 | 作者报告 10,501,314 个叶系统，以浮点 LP 定位后用有理运算恢复并重新检查证书。报告耗时约 18 小时，使用四台计算机。他把 70 写作目标。本轮固定仓库版本的 README 写到 45 | 方法和命题范围适合作为外部输入。此次没有取得并核验覆盖 66 的完整分支及全部叶证书，因此 66 的应用显式保留外部前提。[作者说明](https://mathoverflow.net/questions/339137) · [固定仓库](https://github.com/dzhang314/ZeroOnePolynomials/tree/6bf4b497db2ed0c2aa9fd5e5e6ff809e823f7507) |

固定 Zhang 版本清单包括生成器、Julia 代数验证代码、形式化定义和一个 SHA-512 文件。后者列出方程文件名直至总次数 78，并含空文件摘要。方程文件名、哈希以及未来归档计划均不能证明相应次数的每一叶不可行。该版本的 GitHub 发布列表为空。以精确仓库名查询 Zenodo 公开记录命中数为零，这一窄检索不排除其他题名下的存档。本轮的 32 次验证器和数据并不以这些文件为输入。正项恒等式以及优先在变量较少的一侧选取乘子的想法出自 Zhang 的公开说明。本轮交付对该思想的独立实现和逐次数的逻辑覆盖证书。[固定哈希表](https://github.com/dzhang314/ZeroOnePolynomials/blob/6bf4b497db2ed0c2aa9fd5e5e6ff809e823f7507/solver/data.sha512) · [GitHub 发布](https://github.com/dzhang314/ZeroOnePolynomials/releases) · [Zenodo 检索](https://zenodo.org/search?q=%22ZeroOnePolynomials%22)

## 检索范围与判断限度

检索包括 arXiv 的题名、版本、引用和全文，MathOverflow 原帖及原始评论，Cairn 题目页和固定命题，Hexagon 的版本历史与外部登记，DeepMind 题面，作者页面、期刊，以及概率分解与有理不可约的相邻文献。使用了英语和法语检索，关键词涵盖 unfair polynomial、equal/unequal blocks、two-ended truncation、$2d-2$、$3d/2$、critical gap、uniform convolution with disconnected support 和 décomposition de loi uniforme。又检查了本月 1 至 4 日是否出现全解或更强的结构定理。[Cairn 题目](https://cairn-commons.com/problems/green-28) · [结构性前作](https://arxiv.org/abs/2611.14596)

Google Scholar 的美国和英国公开入口已分别发起检索。网页读取服务未能取得结果页，直接连接也超时，因此无法报告 Scholar 命中数或宣称覆盖。OpenAlex 能取得上述 arXiv 论文的记录，查阅时其引用计数为零，而 Hexagon 已有明确引用，这也说明新稿件存在索引时滞。[Google Scholar 查询](https://scholar.google.com/scholar?q=unfair+0-1+polynomial+conjecture+large+gaps) · [OpenAlex 记录](https://openalex.org/W7226030236) · [Hexagon 引用表](https://hexagonmath.org/2611.00674v2)

**审稿判断。** R01 的双端截断及 R02 对 $2k=d$ 的四种额外配对分类，有公开前作、逐项比较和区分实例支持，适合列为候选原创引理。任意 $K$ 的严格转移已经包含在 R01 纸面推论中。把已知有限上界代入、反读交换公平块、重新验证到 32 的度数都应按其各自来源表述。论文初稿已明确这些边界。未发表的手稿、未索引的工作与不同术语下的一般定理仍需人类专家查重。
