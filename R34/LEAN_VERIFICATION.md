# Lean 4 验收记录

## 构建边界

唯一父提交为 `2e17a96114e4a5dc460c5013649aa37e2fada34a`。使用 Windows x86_64 Lean 4.12.0，编译器提交 `dc2533473114`，Mathlib 锁定在 `809c3fb3b5c8f5d7dace56e200b426187516535a`。父提交的 `R33/logs/verification.json` 摘要为 `9163514f00661c6a742ca47beddaaaefb7f1c91fd52ae4507bf82149af5dc5b0`。核对历史源码和缓存对象字节后复用 `Green28.CoefficientWindows`、`Green28.RealWindows`、`Green28.Fairness` 三个对象，未重编前作。Mathlib 使用已有依赖缓存。未测试从零联网安装。

[验证总账](logs/verification.json)含 14 个最终模块的源码、对象、依赖键、输出摘要与资源记录。[完整类型及公理输出](logs/audit.txt)由 `AuditR34.lean` 在导入全部最终对象后生成。重新请求同样的审计时，入口确认摘要匹配，没有启动编译器。该次轻量检查不计作第二次重建。

|源码组|验收内容|
|---|---|
|`Prefix34`、`Letters34`、`Walk34`|整数多项式低位消去、预读、任意余数类的首次偏离和倍数归纳|
|`RealLetters34`、`Coordinates34`、`Bridge34`|实系数行容量、字母选择、完整乘积两坐标、保留原系数等式的 `Fits.trace`|
|`Cubic34`|有理根分母、整数根筛、二次关系排除。分母推导改写自 R18 的私有三次根引理|
|`Pilot34`、`Registry34`|第 33 张深例、第 4 和 5 张保留对照、其余 33 个肯定判定、编号查表|
|`Contact34`、`DoubleMass34`、`EarlyUnits34`|两张保留表的局部转移、质量下界、早期单位定位|
|`CubicTables34`、`AuditR34`|原多项式接口和传递公理审计|

## 主接口与信任边界

命名空间是 `Green28R34`，见 [CubicTables34.lean](lean/CubicTables34.lean)。完整量词以 [logs/audit.txt](logs/audit.txt) 为准。

* `exclude34` 接受 `Listed i t`、$i\ne4,5$、`Cubic t a` 和 `Fits t a A B`，推出 `False`。`Fits` 含常数项均为 1、逐项非负、二值积、两套取值约束、$0<a<1$ 和左侧使用 $a$。没有首一性或非零项数要求。
* `binary_of_catalogue` 取消常数项、实际使用 $a$ 的要求，在两个因子均首一的条件下给出 `Binary A ∧ Binary B`，使用 R01 对二值因子的商引理。
* `forced_positions` 只需 `Listed`、`Cubic`、`Fits`，推出编号只能为 4 或 5，并给出首分数、第二次接触、右侧双倍坐标及两个严格早于首分数的单位项。它不声称这两个候选存在。
* `impossible_of_screen` 是面向其他输入的通用接口，显式需要 `Independent3` 和判定成功。上述目录定理在内部建立所需事实。`screen t 4` 以 $p$ 已知为起点，4 是后续倍数转移数。

核内清单按原编号明列整数，`deep_check`、`two_controls`、`remainingChecks` 和 `local_laws` 通过内核规约。外部源文件的归属和与清单的字节比对、根隔离的区间值、层级统计、示例词的数值对照均由脚本负责。Lean 结论没有导入 Python 返回值或论文定理。`Listed` 是整数清单上的成员命题，并不包含表的可行性、穷尽性或排除结论。

## 公理与资源

对 44 项本轮定理逐项执行 `#check` 和 `#print axioms`，另对 6 个旧声明读取类型。3 项无公理，1 项仅 `propext`，1 项用 `propext` 和 `Quot.sound`，39 项用 `propext`、`Classical.choice`、`Quot.sound`。主接口均只出现这三个标准公理。没有占位证明、新增公理、外部计算公理或原生布尔判定捷径。

使用全机共享的自适应守护入口，SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。单作业、单工作线程。观察到的 Windows 整棵作业树上限和系统预留各 8 GiB，峰值提交量 468,697,088 字节，即 446.984375 MiB。该值不表示整机物理内存占用。14 个最终输入累计编译器实耗 245.390 秒。含中间稿、失败及负对照的全部 26 次尝试累计 449.936 秒，均为分次计时之和。

## 失败与修正

[诊断索引](logs/diagnostics-index.json)保存编译器原始及去路径版本的摘要，[失败目录](logs/failures)含各次资源、退出码和可移植诊断。共 9 项。7 项编译错误涉及列表拼接重写、布尔等式引理、局部定义展开和整数乘法坐标化简，1 项仅有未使用变量警告，仍按验收失败保留。先按 `coeff_C_mul` 处理三次常数项再展开一般乘法，解决坐标证明中误展开常数多项式的错误。修正后没有原样重复运行失败输入。

第 9 项为有意送入的[反向断言](evidence/Rejected34.lean.txt)。它要求第 4 张的判定为真，内核拒绝了该规约；此外 `two_controls` 正面证明第 4、5 张均为假。另有 [3 份中间成功记录](logs/pre-extension.json)，分别在加强系数追踪、低位不变量及最终定理的接口之前产生。最终公理记录只针对最终源码。
