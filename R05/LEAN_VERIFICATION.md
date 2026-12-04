# Lean 验收与证据边界

## 环境和来源

使用 Lean 4.12.0，构建标识 `dc2533473114`，Mathlib 检出 `809c3fb3b5c8f5d7dace56e200b426187516535a`。从干净的 R04 公开提交 `de51ed1e6f27ccba2ecca66b8fd4416e82176f73` 读取项目源码。每个项目模块在本轮单独创建的空对象目录中重编，编译器的 `LEAN_PATH` 只包含该目录及固定依赖的库目录。Mathlib 等依赖复用本机编译缓存，Git 版本按清单核对。[构建脚本](scripts/rebuild.py) · [运行记录](logs/build.txt)

独立审查的 `ThirdLayerCheck.lean` 按字节导入，SHA-256 为 `537908fd6f3363d7b9c1786f7480e9ccc81a08f86391a18a09df7a7dc29e6836`。提供的审查报告 SHA-256 为 `e857a38440d08b0773481c4fa20a1c62dcfb6e5929a5f2e788d6372c2f6e08c2`。原研究仓库的本地分支与固定公开检出分别独立辨认，研究目录位于二者之外。[附录原件](review/ThirdLayerCheck.lean)

## 三组公理查询

| 来源 | 查询数 | 检查内容 |
| --- | ---: | --- |
| R01–R04 公开基线 | 88 | 35 个项目模块从固定源重建后执行 9 个历史审计文件。实际合并日志与归档逐字节比较。[基线日志](logs/baseline-axioms.txt) |
| 独立审查附录 | 3 | `cubic_factor`、`narrow_ends`、`large_deficit`。[附录日志](logs/review-axioms.txt) |
| R05 新增 | 21 | 8 个端带声明、2 个宽端声明、8 个主定理及相关声明、1 个转移推论、2 个标量不等式。按声明逐一核对名称和传递公理。[R05 日志](logs/r05-axioms.txt) · [Lean 打印的类型](logs/r05-types.txt) |

公理检查采用 `#print axioms`。R05 的 21 项和审查附录的 3 项各自都恰好依赖 `propext`、`Classical.choice`、`Quot.sound`。历史 88 项中，85 项依赖这三项，2 项依赖 `propext` 与 `Quot.sound`，闭计算 `Green28.SupportCheck.through_ten` 无公理依赖。脚本检查所有新增公开定理均被查询，并扫描项目证明源码中的占位证明、手写公理、原生计算信任入口及若干其他绕行方式。

基线合并日志的实际 SHA-256 为 `74d45b41dcf428ef5c1e3d6300a3260a8b68a19cbf46d2d050b7b1dbd36abab7`，与提供的独立重编日志一致。R05 查询日志的 SHA-256 为 `dc00a86ede5f50d62c8998ca35635caa3209310a5395fafd6b9da47d9da4f181`。完整重编和三组审计均以状态码 0 退出。

历史审计的输出还含 `#check` 打印的类型。试运行时复核脚本误将这些行视为多余输出，现按查询名核对并对历史日志整体做逐字节比较。该次诊断与数学命题无关。完整重跑结果取自本轮生成的日志。

## 纸面命题逐项对照

| 自然语言对象 | Lean 对象及检查 |
| --- | --- |
| 任意首一、逐项非负的实系数多项式分解 | `Green28.Poly` 是 `Polynomial ℝ`，`Fair F` 对所有 `A B : Poly`、二者的 `Monic` 与逐项 `Nonneg` 以及 `A*B=F` 量化。常数因子也在量词内。 |
| $k\ge4,\ d=2k-3,\ L=3k-6$ | `third_two_blocks_k` 使用 `4≤k`，两个 `natDegree` 各自等于 `2*k-3`，结论的移位恰为 `3*k-6`。`third_two_blocks` 给出等价的 $g>0$ 版本。 |
| 两个单位常数的二值区块 | 两个 `Binary` 条件及两个 `coeff 0=1` 单独出现。 |
| 任一整块公平 | 声明取 `Fair V ∨ Fair W`。若只有后块公平，反读全积并交换两个整块。 |
| 原低窗和高窗各有 $k+1$ 个位置 | 低窗为 `cut V (·≤k)`，高窗为 `down W (k-3)`。`original_window_identities` 给出和全积原窗的多项式等式。反读前缀时明取宽度 $k$，高窗允许低次系数消失。 |
| $p=g$ 的两个端宽 | `deficit_equal` 只接受前向 `BandGeometry`。反读另一端时直接反射同一包含式。使用反向实际几何参数的 `third_peripheral` 另取独立的 `qr`。 |
| $p=g+1$ 的余型 | `fractional_impossible` 只用 `BandFrame` 与 `4≤g`，在 `deficit_successor` 中对两个方向各调用一次。形式依赖来自 R04 宽二分类及附录的局部三次引理。 |
| 宽端带及有限输入的使用位置 | `wide_end` 使用 `4≤g`、`g≤q`。`third_peripheral` 完全无有限前提。`third_crossing` 在 $g\le3$ 或实际中央正项出现时使用 `FairThrough 21`。 |
| 有限度数转移 | `third_transfer` 保留 `FairThrough K`、`FairThrough 21`、严格分块 `d<L`、`0<d`、`2*K≤d+3`、`2*d≤L+K` 和任一块公平。 |

## 数学证明与形参

`Green28R02.FairThrough 21` 本身是一个命题，作为具有明确类型的输入出现在 R05 主定理中。它不会出现在 `#print axioms` 的清单里。Lean 得到了从这个有限命题到完整第三层判据的定理。`leaf_contraction` 及 `leaf_identification` 也在内核中得到证明。Python 检查器负责把实数潜在反例的类型空间穷尽到八个余型，并核对每个余型的代数证据。因此完整的自然语言结论应标为 **Lean 结构归约＋外部精确证据**。[有限部分](proofs/finite-and-boundaries.md)
