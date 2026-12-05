# R15 Lean 核验记录

所有结果均来自固定的 Lean 4.12.0 Windows 工具链。每个新模块的源码、对象、编译退出码、原始输出摘要、运行时间和作业树峰值保存在机器可读记录中。本轮使用的 Python 是 3.12.14，Git 是 2.56.0.windows.4。[逐模块记录](logs/verification.json)

| 项目 | 本次结果 |
| --- | --- |
| 正式父提交 | `68b68a48c70b54d1b1c5a90c988917f8f93bca27` |
| Mathlib | `809c3fb3b5c8f5d7dace56e200b426187516535a` |
| 共享守卫 SHA-256 | `c605ee14778bb84fa2d91585bf1ff53170b5a5d2a027f3e4e13c4e2521bd478f` |
| 固定 Lean 可执行文件 SHA-256 | `6c452451091de622ead57bcb9e8677dcd20170716c58bee54092d268ee8bc945` |
| 输入证书 ZIP SHA-256 | `30e7fe83b79bbb1571c6922578836e07e95d3088c0a038d288a61d301766d6b3` |
| 成功的新模块 | 37，含 27 个生成模块 |
| 历史项目对象 | 188 个，全部源码逐项对照父提交的 Git blob |
| 历史对象比对 | 71 个匹配 R14 记录，另 117 个匹配另一份成功构建的独立缓存及历史成功日志 |
| 新公开声明 / 历史查询 | 160 / 2，每项均输出类型及传递公理 |
| 已测成功作业树最高提交量 | 1,600,462,848 字节，约 1.49 GiB |
| 资源约束 | 全机一个验证作业、一个 Lean 工作线程、8 GiB 整树上限，保留至少 8 GiB 系统余量 |

峰值按每次持有共享名额期间 Windows Job 的累计最高提交量记录，表中汇总成功模块所观察到的最高值。首次大等式因递归栈失败的进程未保存单独峰值。核验复用了锁定的外部包缓存，历史项目模块本轮重编数为 0。[原始失败诊断](logs/first-11x24-diagnostic.txt)

## 定理与证书的连接

- `forbidden_model` 从非负实卷积和指定零位得出每个追加子句。由 `normalized_model` 提供原子句的赋值，`factors_of_certificate` 将反证导向同一赋值上的空子句。[实数归约](lean/GapSemantics.lean)
- 每个次数对都有 `unsat`、`decoded`、`covered` 和 `solves`。首个 (6,19) 病例直接验证整式相等。其余 26 例按行验证同一有序公式的等式。全部 27 例都读入原始跳号子句，保留的 9,157 条添加均被 Lean 核查。[按行拼接](lean/GapRows.lean) · [次数、摘要与步数](logs/pairs.json)
- `short_quartic`、`short_avoids_holes` 与 `fair_of_ordered` 处理常数和至多四次的短因子、最高次落入禁位以及两种因子次序。`reflected_gap` 使用常数项为 1 的反读。[归约与反读](lean/GapOrientation.lean)
- 三个确切次数的入口是 `fair_degree_twenty_five`、`fair_degree_thirty`、`fair_degree_thirty_five`。它们直接使用二值、单位常数、确切次数和指定零位这四类数学假设。[25 次](lean/Degree25Gap.lean) · [30 次](lean/Degree30Gap.lean) · [35 次](lean/Degree35Gap.lean)
- `small_positive_blocks` 和 `fifth_two_blocks_k` 在实系数多项式上量化任意输入。后者只保留原区块、两原窗和 $k\ge6$ 的条件。相接下界与第一个正间距实例另有独立声明。[原区块](lean/FifthPositive.lean) · [边界](lean/FifthThreshold.lean)

## 公理审计

- 无公理依赖（33 项）
- `propext`（29 项）
- `propext, Classical.choice, Quot.sound`（100 项）

每一条列出的依赖都是传递依赖。生成模块的 `data` 等定义和辅助入口也纳入统计，这些计数用于完整性核查。公开声明的完整类型可在审计输出的前半部找到，后半部是相同次序的 `#print axioms` 输出。本轮正向构建使用普通内核证明，负对照显式拒绝将已占用的禁位子句判为真。[原始审计输出](logs/audit.txt) · [查询源码](lean/AuditR15.lean)
