# Lean 4 的命题与核验范围

本轮使用原生 Lean 4.12.0（Windows x86_64，提交 dc2533473114）和 Mathlib 提交 `809c3fb3b5c8f5d7dace56e200b426187516535a`。`lake build` 从源码构建，`lake env lean Audit.lean` 显示被核查声明的类型及传递公理依赖。[固定依赖](lake-manifest.json) · [实际输出](../results/lean-audit.txt)

| 自然语言的对象或断言 | Lean 中的实际对象 |
| --- | --- |
| 任意实多项式、非负、0–1、公平 | `Poly = Polynomial ℝ`。`Nonneg` 和 `Binary` 量化每一个自然数指数。`Fair F` 量化每对首一、逐系数非负的实因子，结论为两者逐项取 0 或 1，调用处另给乘积的二值性或从两块推出。定义与实卷积见[RealWindows](Green28/RealWindows.lean)。 |
| 越过间距时两端逐项相等 | `isolate_windows` 先在自然数上证明每个指数对进入窗口的充要条件。`real_windows` 用非负性和反对角线求和证明实多项式等式。`cut` 保留指定指数，`down F t` 的第 $i$ 项取 $F$ 的第 $i+t$ 项。[整数位置证明](Green28/CoefficientWindows.lean) · [实多项式证明](Green28/RealWindows.lean) |
| 由两份短分解回到完整分解 | `binary_cofactor` 用整系数提升和首一长除法，`fair_of_windows` 处理两种次数方向及低块是否越界。[Fairness](Green28/Fairness.lean) |
| 两端公平推出两块之和公平 | `fair_two_blocks` 明确假设 $V,W$ 的次数均为 $d$、均二值且常数项为 1，另假设 $V$ 及两个截断公平。形式化还包含 $L>2d$ 的宽间距分支。`fair_two_blocks_small_deficit` 用一个单独的二次基例核查 $k\le2,\ 2k<d$ 的推论。[TwoBlocks](Green28/TwoBlocks.lean) |
| 所有次数至多 10 的二值乘积均公平 | `through_ten` 对次数三角形内所有首一支持作布尔判断，使用 `decide` 的内核归约。`fair_degree_ten` 证明这个判断对实卷积正确。Lean 自己生成支持，允许常数项为零，也包括常数因子。它没有读取 Python 的数据文件。[有限枚举](Green28/FiniteSupports.lean) · [实权重与枚举的连接](Green28/SmallDegree.lean) |
| 两个无次数上界的推论 | `fair_equal_blocks_ten` 直接量化 $21\le d,\ 2d\le L+10$。`fair_equal_blocks_two` 直接量化 $3\le d,\ 2d\le L+2$。两者的公平性假设只有低块 $V$ 公平，均未假设两端截断或 $W$ 公平。[Corollaries](Green28/Corollaries.lean) |

在有限枚举中，固定次数 $m$ 的首一支持有 $2^m$ 个。Lean 对 $m+n\le10$ 核对 $\sum_{t=0}^{10}(t+1)2^t=20\,481$ 对，包括常数项为空的支持。每个非零因子至少有一个支持元素。若一方所有正系数被单点和迫为 1，首一整系数除法给出另一方的二值性。否则，枚举找到被迫为 1 的两项落入一个多重表示，非负卷积产生矛盾。Python 采取剥去最低次幂后检查 4,097 对正次数支持的口径。这两个覆盖数可以独立推导。[Python 计数与证书](../proofs/finite-certificates.md)

最终审计中，布尔穷举定理没有公理依赖。实多项式定理的传递依赖为 `propext`、`Classical.choice`、`Quot.sound`。这些是 Lean/Mathlib 的标准逻辑基础。项目证明源不含 `sorry`、`admit`、新增公理或 `native_decide`。Lean 证明针对多项式版本，整数随机变量版本通过[手写双向等价证明](../proofs/equivalence.md)得到相应推论。

早期尝试的 WASM 分发包在 Windows 的路径映射和公理审计命令上遇到问题。正式记录来自后来取得的官方原生发行版。Python 与 Lean 各自在本地完成。
