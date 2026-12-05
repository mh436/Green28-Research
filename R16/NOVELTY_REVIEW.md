# R16 与公开结果的比较

检索日期为 2026 年 12 月 5 日。核对的问题是乘积支撑至多有 16 个整数、次数任意时的公平性。原问题允许任意有限整数支撑。平移不影响概率意义的均匀性，两个生成多项式分别除以首项系数后即为此处的首一实系数形式。[Green 问题 28，第 16 页](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=16) · [MathOverflow 原讨论](https://mathoverflow.net/questions/339137/why-do-polynomials-with-coefficients-0-1-like-to-have-only-factors-with-0-1)

| 工作 | 控制的量或结构 | 与 R16 的关系 |
|---|---|---|
| 既有有限次数计算 | MathOverflow 报告了乘积次数 26、32、66 等范围，各项证据强度以原作者材料为准 | 固定 16 个幂可以有任意大的跨度。要从有限次数转移，仍须证明等和类和各项权重在压缩前后一致。R16 的最终两类直接读取真实卷积。[原作者讨论](https://mathoverflow.net/questions/339137/why-do-polynomials-with-coefficients-0-1-like-to-have-only-factors-with-0-1) |
| Ghidelli | 研究指定指数的三项候选因子，使用递推、消元及数值估计 | 对固定因子形状得出严格结论。R16 量化给定乘积的所有分解。[论文](https://arxiv.org/abs/2209.09843) |
| Hare | 按因子系数的零、单位、严格分数标记搜索，处理大量小因子次数情形 | R16 沿用这种价值分类。所枚举的索引是正支撑中的位置，真实幂次没有上界。[论文](https://arxiv.org/abs/2307.07363) · [期刊记录](https://doi.org/10.1080/10586458.2025.2527786) |
| Hasanbegović，预印本 | 有一个公平区块并满足次数间距界，以及支撑对称等结构 | 项数限制本身不给出其区块条件。个别实例可以同时满足多个定理。[原文](https://arxiv.org/pdf/2611.14596) |
| Hexagon Math，AI 辅助预印本 | 报告只要一个因子恰有三项即公平，任意指数均可 | 若采信该证明，它覆盖本项目所有三行分区。其假设不涵盖四行及以上的候选。R16 对三行也独立给出内核证明。[定理 1](https://hexagonmath.org/pdf/2611.00674v2) |
| Green28 R06、R07 和 R15 | 剥离最低幂、二值余因子、有限次数以及第五层拼块判据 | 本轮复用基本的实数卷积引理和旧对象。第五层不构成本轮的前提；R07 的次数 24 结果也不作为支撑分类的输入。[R15 固定版本](https://github.com/mh436/Green28-Research/releases/tag/r15) |

一族次数为 $15M+1$ 的本原 16 项多项式在正反两个方向都不满足 Hasanbegović 的单次切分数值界。它们的次数模 5 余 1，也超出 R15 第五层判据的直接适用范围。逐一切分的计算给出了这两处具体差异。[支撑及推导](proofs/comparison-family.md)

角点唯一表示引理属于小和集问题的语境。Lev 与 Smeliansky 研究过两个不同整数集的小和集结构。本轮给出允许任意跨度的初等路径证明，并对进入 Green–28 的分解核查其依赖。该组合引理的历史优先权未定。[Acta Arithmetica 原论文](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/70/1/108517/on-addition-of-two-distinct-sets-of-integers)

负责人交付的 R16 前沿枚举、两张可实现的几何表及其严格权重矛盾都先于本次研究执行。该结论的外部精确证据归属审核方。本次研究另行构造实系数到有序表的归约、按指数差和秩阈值的有限证明、路径计数及其内核装配。

查阅原问题、MathOverflow、上述论文与近期预印本，并用输出支撑项数、稀疏乘积及相关英文关键词交叉检索，没有在核对的主要来源中找到直接陈述或直接推出任意次数 16 项情形的一般定理。未完成对小和集逆定理、所有旧概率论论文或未索引手稿的穷尽排查。结构引理及主结论的公开优先权均待人类专业审查。一般 Green–28 猜想仍然开放。
