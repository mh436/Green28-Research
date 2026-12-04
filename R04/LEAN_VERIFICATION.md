# R04 Lean 验收

四轮使用 Lean 4.12.0（编译器提交前缀 dc2533473114），Mathlib 固定于 809c3fb3b5c8f5d7dace56e200b426187516535a，并逐项核对 Lake 清单中的八个依赖。数学对象为 Polynomial ℝ。Binary 逐项要求等于 0 或 1。Nonneg 逐项要求非负。Fair 对每个首一、非负实因子分解量化，允许常数因子。[原始定义](../lean/Green28/RealWindows.lean) · [整个运行入口](repro/check_lean.py)

## 对应自然语言的假设

| 数学命题 | 已核查的声明与边界 |
|---|---|
| 第二层原窗 | second_layer_two_blocks_either 的 $k\ge3$、$d=2k-2$、位移 $3k-4$、两块精确次数和单位常数、二值及任一块公平全部显式出现。对下块的 cut 到 $k$ 是整式首窗，对上块的 down 从 $k-2=d-k$ 是整式末窗。down 保留从该位置起的全部系数，无最低非零项假设。内在形式还允许名义区块在部分端点缺项。[定理](lean/LayerTwo.lean) |
| 二次短因子 | small_factor_binary_any 允许对方次数任意以及乘积初始零项。二次工具仅应用于已隔离的完整二值子积。截掉一段后首一性由首项乘积为 1 和各系数上界推出。[源码](lean/SmallFactor.lean) |
| 有限次数转移 | second_layer_transfer_either 的输入是全称的 FairThrough K、$d>0,d<L,2K\le d+2,2d\le L+K$ 及原始区块假设。eighteen_ten 把 K=10 的有限定理实际代入。K=26、32 的独立精确证书没有导入 Lean 环境。K=66 同样不在环境中。[转移](lean/LayerTransfer.lean) |
| 任意层及两端 | band_sparse_two_blocks_either 以 $h<k$、两块及原窗条件为假设，SparseFactorThrough (2*h+3) 同时限定一次分解的项数而不限制指数。low_extra_pairs、high_extra_pairs 是对实际非零有序配对的 iff，明确区分原矩形与反读后重选的矩形。[稀疏性与一整块](lean/EndApplications.lean) · [混合项](lean/MixedPairs.lean) |
| 中央分支 | band_central_finite_seven 接受实际分解的 BandFrame、正反向 BandGeometry、$h>0$ 和短因子中同一个正系数 $b_j$，满足 $q<j,\ \bar q<b-j$，再输入 FairThrough (7*h)，结论为该分解两因子均二值。交叉几何由 bands 和 reflected_crossing 给出。该定理保留实权重，不要求因子本来二值。central_finite 另给出一份使用有间隔矩形行的较宽 $12h+5$ 界。[几何来源](lean/BandFrame.lean) · [紧界](lean/BandPacking.lean) · [较宽的独立编码](lean/CentralGrid.lean) |
| 不等次免窗口 | unequal_width_two 显式要求 $g>0,\ v\le w+g,\ w\le v+g,\ \min(v,w)\le g+2$，两块单位常数、精确次数、二值、至少一块公平。结论是整个积在所有允许实分解中公平。中间的 thin_two_dichotomy 是分类，width_two_oriented 在已给的实际分块几何中排除三项余型。通用传递另允许输入外部稀疏引理，宽二定理的内核不依赖任何外部三项式证明。[分类](lean/ThinTwo.lean) · [最终结论](lean/EndApplications.lean) |

## 并行推导与独立重建

2026-12-04 的本地全量重建退出码为 0。公理查询共 88 项，R01、R02、R03、R04 分别为 7、7、31、43 项，均包含辅助引理。R04 的 43 个声明互不重复，其中 42 项传递依赖仅为 `propext`、`Classical.choice`、`Quot.sound`。另一项 `band_full_margin` 仅用 `propext` 与 `Quot.sound`。全记录为 41,384 字节，SHA-256 为 `74d45b41dcf428ef5c1e3d6300a3260a8b68a19cbf46d2d050b7b1dbd36abab7`。两份独立审计的 24 行公理报告逐行匹配此记录。

P0 的 12 项声明和 P1 的 12 项声明另由各自独立进程重新导入核查，两个日志分别列出类型及传递公理。整体验证另从空的临时项目编译目录开始，移除已有项目产物搜索路径，只复用固定的第三方依赖，重建四轮全部数学模块。验证程序拒绝未完成证明、额外公理、未经核准的编译诊断和原生求值证明捷径，并要求每个受审声明都返回自己的传递公理清单。[第二层独立记录](evidence/second-layer-axioms.txt) · [任意层独立记录](evidence/band-axioms.txt) · [完整声明与逐项公理](evidence/all-axioms.txt)

## 独立于 Lean 的证据

总次数 32 的历史证书由 Python 检查整数、分数、代数恒等式及命题证明。中央项在 $h=2,3$ 的消失还使用带两个实际区块端点的代表归约和有限整数枚举，该组合结论没有作为 Lean 声明。$h=4$ 的 12 个互异和给出可直接手验的中央项。文献原创性、外部 66 次计算及外部人类审稿都不属于 Lean 审计范围。[精确证书的含义](../R02/proofs/finite-certification.md) · [支撑枚举](experiments/overlap_geometry.py)
