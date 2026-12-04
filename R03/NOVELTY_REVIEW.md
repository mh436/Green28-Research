# R03 文献与优先权复核

核查截至 2026-12-04（UTC+8）。R03 研究 $F=V+x^LW$ 的所有首一、系数非负的实多项式分解，$V,W$ 二值，常数项均为 1。记 $v=\deg V,\ w=\deg W,\ n=L+w$。本轮检索到的最接近结论是 Hasanbegović 的不等次间距定理、Cairn C-64 的等次边界，以及本项目的 R01/R02。可列为候选贡献的内容是 $d=2k-1,\ L=3k-2$ 时保留原来两个局部窗口的证明（P0），以及不等次时双端窗口的精确提取和等号修正（P2）。Green 第 28 题的一般情形仍列为开放。[Green 原题，第 16 页](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=16) · [Formal Conjectures 题面](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/GreensOpenProblems/%C2%AB28%C2%BB/)

## 直接相关的前作

| 来源 | 原结果和与 R03 的关系 |
| --- | --- |
| Hasanbegović，arXiv v1，2026-11-10 | §4 定理 4 在低块公平时给出 $L\ge\max(2v,w)$。反读推论允许任一块公平，要求 $L\ge v+\max(v,w)$。文中已明确提出迭代加入更多区块。§2 的定理 1 还能直接处理下述稀疏实例。其 §2 证明使用单位首尾系数，比较采用 Green 问题的首一规范。[原文 §§2–4](https://arxiv.org/html/2611.14596v1) |
| Cairn C-64，2026-11-28 | 精确 Lean 题面要求 $v=w=d\ge2,\ V(0)=W(0)=1,\ V$ 公平，$L\ge2d-1$。页面记录机器核验。P0 的原切口为 $L=3k-2<4k-3=2d-1$。[命题和验证记录](https://cairn-commons.com/claims/C-64) |
| 项目 R01/R02 | 低块封闭分支、严格时同时读出两端、公平性的反读、$\mathcal F(K)$ 的转移逻辑均有前稿。R02 处理 $2k=d$，P0 处理 $2k=d+1$。固定 $K\ge2$ 并允许旧定理使用每个 $k\le K$ 时，新添参数只有 $(d,L)=(2K-1,3K-2)$。例如 $K=10$ 时乘积为 47 次，落入 Zhang 报告的 66 次内。[R01](../proofs/two-blocks.md) · [R02](../R02/proofs/critical-and-transfer.md) · [公开快照核验](evidence/github-r02.json) |
| Baravelli，Hexagon v2，2026-11-20。Hare，2025 | Baravelli 已处理一个实际因子恰有三个非零项、另一因子次数任意的情形。Hare 枚举一个实际因子的系数类型，次数至 6 全排除，至 15 有 975 个未决。两个区块的假设允许更多项及更高次数的两个因子。[Hexagon 版本和登记](https://hexagonmath.org/2611.00674v2) · [固定 Lean 题面](https://raw.githubusercontent.com/esonde/unfair-polynomials-conjecture/7241a53bed334df9cf8ef635d51e32ae29706a9e/lean/v2/Challenge.lean) · [Hare，表 5.1](https://arxiv.org/html/2307.07363#S5) |
| 区间、回文与有理不可约性 | 1937 年 Krasner–Ranulac 的几何和结果及其回文推广覆盖了一些算例。2016 年离散均匀反卷积分解的和支持为连续区间。Sawin–Shusterman–Stoll 的大空档不可约性在 $\mathbb Q[x]$ 中研究给定块，实系数非负分解还允许无理系数。[Ghidelli §1 的原始书目及回文论述](https://arxiv.org/html/2209.09843) · [2016 年反卷积原文](https://doi.org/10.1016/j.spl.2016.06.006) · [有理不可约性原文](https://arxiv.org/abs/1803.10811) |
| Zhang，MathOverflow，2026-06-16 | 作者报告总次数至 66 的 10,501,314 个叶系统均有精确有理证书。仓库 README 给出 45，帖子中的 70 是当时的目标。本项目以独立证书重放到 32。把 66 代入结构推论仍使用外部输入。[作者报告](https://mathoverflow.net/questions/339137/why-do-polynomials-with-coefficients-0-1-like-to-have-only-factors-with-0-1) · [作者仓库](https://github.com/dzhang314/ZeroOnePolynomials) · [R02 证书](../R02/proofs/finite-certification.md) |

P2 的严格版本在 $2v<n,\ w<L,\ 3v<2L,\ 2v+w<2L$ 时直接分离两端子积。闭边界版本要求 $v<L$，将这四个比较全改为 $\le$，并保留低块和原两窗公平。等号处同次因子会发生单位碰撞，两个窗口则可能多出配对。新证明把它们归到单位碰撞、低段为常数或高段为单项式三种情形。$v=w$ 的临界窗已有 R02 的四配对证明，闭版给出两个区块次数可独立变化时的等号分类。[严格公式](lean/Unequal.lean) · [闭版证明及形式命题](proofs/unequal-closed.md) · [闭版公理审计](evidence/unequal-closed-axioms.txt)

P2 低块公平的有限输入推论给出 $v>0,\ 2K\le v,\ K\le w,\ L\ge T=v+\max(v,w)-K$。严格版本使用 $2K<v,\ K<w$。与 Hasanbegović 同一低块假设的 $H=\max(2v,w)$ 比，$K>0$ 时，$w\le v$ 节省 $K$，$v<w<v+K$ 节省 $v+K-w$，$w=v+K$ 时两界相等，$w>v+K$ 时 $H<T$。P2 同时使用局部公平或有限公平输入。$w=K$ 的边界已有另一来源，$\mathcal F(K)$ 给出 $W^*$ 公平，反向移位 $L+w-v\ge v=\max(v,2w)$，可用旧定理。对多块的贡献是改用新的逐步间距条件。[闭版有限转移](lean/UnequalClosed.lean) · [Hasanbegović 的定理、反读和迭代说明](https://arxiv.org/html/2611.14596v1#S4)

## 所有切口和已知系数法给出的结果

对相邻支持点 $u<j$ 计算 $\delta=j-\max(2u,n-j)$。低块为 $u$ 次、首个高项为 $j$ 时，$\delta\ge0$ 是 Hasanbegović 定理 4 的间距测试。若拟用的高块前端有零，把移位推到 $j$ 只会增大余量。对反向支持重做此测试也覆盖了从另一个方向使用定理的情形。C-64 另须 $u=n-j\ge2,\ j\ge2u-1$。即使等宽切口允许端点系数为零，R01/R02 的几何仍要求半宽 $D\le\lfloor2n/5\rfloor$，因为 $2(2D-(n-D))\le D$。[C-64](https://cairn-commons.com/claims/C-64) · [R02](../R02/proofs/critical-and-transfer.md)

P0 的六项混窗构造 $(1+x^d+x^{2d})(1+x^{k-1})$ 在 R02 已有一般参数形式。这里两个因子和乘积都是回文多项式，第一个因子还是三项式。该构造在 R03 中的作用是给出两个原端窗内部的真实额外配对。[R02 的构造](../R02/proofs/critical-and-transfer.md) · [R03 的具体配对](proofs/adversarial.md)

**143 次稀疏例及全族。** 143 次例的 28 个指数和互异。在正向 27 个切口中，最大 $\delta=-25$，取于 $(45,65)$。反向 27 个切口的最大值为 $-12$，取于 $(45,78)$。两向均无等次切口，旧等宽几何最大 $D=57$，中间仍有正项 65 或反向的 78。两个展示因子分别有七项和四项，各自非回文。局部顶窗剥去 $x^3$ 只有 9 次，故这个实例对 R03 的检验只需项目已证的 $\mathcal F(10)$。[支持及逐切口数据](evidence/unequal-witness.json) · [具体多项式的形式陈述](lean/Witness143.lean)

**该例的公平性也能从已有系数法很快推出，且同一论证处理每个 $143r$。** 设 $S=\operatorname{supp}F$。若有非二值分解，第一个出现分数系数的正指数 $t$ 必在两因子中同时出现。因为更低次的卷积贡献都是整数，$a_t+b_t$ 必为整数，而单个严格分数加上 0 或 1 不能是整数。因此 $t,2t\in S$。又若 $e\in S$ 不能写成 $S$ 中两个正指数之和，$f_e=a_e+b_e=1$，所以必须有 $e+t\in S$。这是 Hasanbegović §2 定理 1 的直接用法。[原文 §2](https://arxiv.org/html/2611.14596v1#S2)

在所给 $143r$ 族中唯一同现的 $t,2t$ 是 $1,2$。三个低簇位于 $[36r,45r]$，其两倍落在 $(65r,98r)$。$2(65r)=130r$ 落在 $(110r-2,134r)$，较高簇的两倍超过总次数。取 $e=65r$，它没有正指数拆分，$65r+1$ 又缺项，矛盾。这些实例明确区分了各个间距条件，其公平性已有上述短证。[全族的精确支持](proofs/unequal-witness.md)

另一次检验取 P0 的 $k=23$，两个单位系数因子的支持为 $\{0,1,2,45,67,68,69,70,71,72\}$ 与 $\{0,28,34,40\}$。40 个配对和互异，乘积 112 次、非回文。此例亦落在同一短证内。四个候选 $t=1,34,35,36$ 可分别取无正指数拆分的 $e=45,28,28,1$，相应 $e+t=46,62,63,37$ 均缺项。两个具体分解的项数超过三，足以区分规定单个因子支持基数的题面。[三项式的精确量词](https://hexagonmath.org/2611.00674v2)

## 这条短证不能直接处理的对照

以下 $[a,b]$ 表示整数闭区间，各多项式均在所列支持取单位系数。

| 局部定理 | 支持 $S$ | 低块与端窗 | 正、反两个跨中点切口 |
| --- | --- | --- | --- |
| P0，$k=23,\ n=112$ | $[0,45]\cup([67,112]\setminus\{68\})$ | 低块为 $1+\cdots+x^{45}$，两窗均为 $1+\cdots+x^{23}$ | $(45,67)$、$(45,67)$ |
| P2，$v=65,\ w=45,\ L=98,\ n=143$ | $[0,65]\cup([98,143]\setminus\{99\})$ | 低块为 $1+\cdots+x^{65}$，两窗为 $1+\cdots+x^{32}$、$1+\cdots+x^{12}$ | $(65,98)$、$(45,78)$ |
| P2 闭边界，$v=64,\ w=45,\ L=96,\ n=141$ | $[0,64]\cup([96,141]\setminus\{97\})$ | 低块为 $1+\cdots+x^{64}$，两窗为 $1+\cdots+x^{32}$、$1+\cdots+x^{13}$ | $(64,96)$、$(45,77)$ |

几何和公平，故三行分别满足相应局部定理。正反向所有非中央切口要么 $j<n/2$，要么 $u>n/2$，其余所列中央切口均有 $j<2u$。C-64 的等次及间距条件也均落空。最后一行正向 $3v=2L$，反向参数 $(45,64,77)$ 满足 $2v+w=2L$。严格 P2 所需的跨中点切口在每个方向都只有一个，扩大低端或提前高端只会使相应不等式更难成立。[P2 两版的几何条件](proofs/unequal-closed.md)

三行正向、反向都含 1、2，且 1 是唯一无正指数拆分的正指数。正向高块首项和缺项的后一项都有两个低指数之和的表示，例如第三行的 $96=48+48,\ 98=49+49$。反向低块的末项为 $45=2+43$，反向高块起点分别为 $67=33+34,\ 78=39+39,\ 77=38+39$，其余连续项可用 1 与前一项相加。因此 $t=1$ 通过了上节的必要条件。这只确定了该项测试的强度，其他系数推理仍可能给出这些多项式的独立证明。[几何和的公平性](https://doi.org/10.1016/j.spl.2016.06.006)

本次查阅了 arXiv 版本与全文、正式期刊、MathOverflow 作者报告、Cairn、Hexagon 和固定 Lean 题面，并以英文和法文检索两块间距、端窗、有限支持均匀卷积以及 12 月 1 至 4 日的新结果。Google Scholar 的直接检索页本次未返回结果，未据此推断引用数。已查原文中未定位到与 P0 或 P2 整体假设及结论相同的定理。其他术语下的推论、未索引工作和更一般的归约仍可能影响优先权。本报告是项目内的独立 AI 审查，专业人类同行尚未作出优先权判定。[问题跟踪页](https://cairn-commons.com/problems/green-28)
