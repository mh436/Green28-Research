# Lean 4.12.0 验证记录

## 输入与范围

唯一父提交为 `7a37c0aec37da4523547a7b81a4b0d3d77538961`。初核绑定了 R35 的 23 份源码与成功对象，见[输入摘要](evidence/first-read.json)。最终导入闭包实际使用其中 17 份，连同更早各轮共 496 个历史项目对象。`freeze.py` 从父 Git 树重取源码，对照之前审定的源码及对象摘要，逐一核对本机对象字节。历史编译次数为零。该数字不含 Mathlib 等库模块。

本轮实际通过 21 个证明模块和两个审计模块。主审计读取 72 项新证明及 12 项指定历史接口，补充审计只读取 `readCut` 和 `twoCuts`。`audit.py` 从源码抽取全部具名定理并对照两个入口。合计 86 项 `#check` 和 86 项 `#print axioms`，其中新增定理含辅助引理共 74 项，不将它们计作 74 个独立研究成果。全部传递依赖输出均为 `[propext, Classical.choice, Quot.sound]`。没有未证占位、自设公理或原生布尔断言。源文本扫描也会检查禁用标记。

| 文件 | 内容 | SHA-256 |
|---|---|---|
| [audit.txt](logs/audit.txt) | 定义、原始类型及 84 项公理 | `2127e5a807bc8c3640946a2c06ed7f8975210e2a64aeb28c5458f93bc36e4028` |
| [prefix-audit.txt](logs/prefix-audit.txt) | 局部前缀条件及 2 项公理 | `995b074d546aaa6958bc3ddd02388c75de2511ede187f3034f73ea0cb81fca27` |
| [verification.json](logs/verification.json) | 摘要、依赖边、版本和资源 | 由审查 ZIP 与 Git 树一并绑定 |

## 定理与自然语言对照

| 入口或模块 | 数学对象与结论 |
|---|---|
| [Main36](lean/Main36.lean) `realStructure` | 对任意首一非负实多项式且积二值，左系数的有理张成维数为 2。存在剥幂后的两因子、坐标数据及余量。原始输入可以有前置零项。 |
| `realDegree` | `Boundary A r t` 只指定真实首末严格分数位置。`p = r − A.natTrailingDegree`，`E = B.natDegree − B.natTrailingDegree`。结论为 $E\ge h(p+t)+\min(4,h)$，并含小余量结构及两端不等或无有理因子时的加强式。 |
| [Split36](lean/Split36.lean) 与 [Recover36](lean/Recover36.lean) | 规范化数据给 $g,P,S$ 和所有 $R_k$ 的恒等式。`Split.factorB` 给 $S\mid B$，三角坐标恢复直接在实系数多项式上成立。 |
| [Both36](lean/Both36.lean) `defectStructure` | `FactorData` 封装整性、首一性、$P$ 在中心以外的整性、同值两端、两方向之一的 `Jump` 与 $d\ge4$。 |
| [Oriented36](lean/Oriented36.lean) `Obstruction` 与 [Mass36](lean/Mass36.lean) | `Obstruction` 单独含较弱的 $d\ge3$，另含 $S$ 为常数项 1 的非二值首一整系数因子及 $\sum|S_i|\ge h+2$。四次下界另经 [Cubic36](lean/Cubic36.lean) 和 `bothWays` 接入原定理。 |
| [Mirror36](lean/Mirror36.lean) | 共用同一最高坐标，转向后所得 $S$ 恰为原来的反读。 |
| [Endpoint36](lean/Endpoint36.lean) 与 [Eight36](lean/Eight36.lean) | 给定实际分解的 `FactorData`、$t<p$、$d=8<h$，`noEight` 排除 `Envelope`，`residuals` 明列排除三张末表。 |
| [Prefix36](lean/Prefix36.lean) `twoCuts` | 对两个分别截至非二值项的前缀给出 $p,t$ 的上界和两个系数检验。无需中间系数都小。 |

`RationalPoly` 是实系数多项式逐项有理，`IntegerPoly` 是逐项为整数的实数嵌入。`NoRationalPart` 只排除常数项 1 的非常数有理因子，允许最低幂。`width` 等于最大支撑指数减最小支撑指数。没有把 $S$ 的次数与 $B$ 的支撑数或严格分数值数互换。

根环带、质量上界、幂和界、整表覆盖和最终 $\min(9,h)$ 未在 Lean 中串接。两个表上排除证明的适用前提均可在类型输出中看到。Python 没有向 Lean 提供任何假设。

## 资源与失败输入

- 实测工具链为 Lean 4.12.0，Windows x86-64，提交 `dc2533473114`，Mathlib `809c3fb3b5c8f5d7dace56e200b426187516535a`。其余包见锁定记录。
- 使用项目共享入口，SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。全机共享锁、单作业、`LEAN_NUM_THREADS=1`。实测作业树上限为 8 或 12 GiB，系统预留分别为 8 或 16 GiB。最大作业树提交量 369,553,408 字节，约 352.43 MiB。它是 Windows Job 的提交量高水位，不是系统总内存或逐进程常驻集。
- 成功输入累计编译 493.016 秒。计入 11 份未采纳输入后共 718.143 秒。时长为入口记录的调用时间之和，不含写作、独立计算与人工复核。既有成功输入未重跑。
- [诊断索引](logs/diagnostics-index.json) 保留原始输出和路径归一化输出两份摘要。[诊断目录](logs/failures) 有 7 份开发期编译错误、3 份编译成功但因警告修改的输入记录，以及 1 份刻意构造的反例输入记录。失败版按输入摘要及诊断留档，不重复存整版源码。未发生内存越限。
- `Cancel36`、`Descent36`、`Split36`、`Endpoint36`、`Mass36` 和 `Main36` 的旧输入遇到参数形式、改写目标、显式量词或算术归一问题。`Half36`、`Jump36`、`Positive36` 消除了过时接口、未用参数及战术警告。
- `Cubic36` 初版试图仅用三条实线性不等式证明内部系数严格大于 $-2$。取 $x=-11/5,y=1/2$ 即知此推理不成立。改为严格大于 $-3$ 足够，无需附加整性。该例针对中间推理。
- [独立负对照](evidence/Rejected36.lean.txt) 故意否认 $-8\le1-9$ 对 `Large 9` 的触发。内核未接受，终点为 `⊢ False`。没有将该文件导入证明。归档另有 [内存篡改测试](scripts/tamper.py)，不涉及编译器。16 组修改均被拒绝，见[逐项记录](logs/negative-archive.json)。
