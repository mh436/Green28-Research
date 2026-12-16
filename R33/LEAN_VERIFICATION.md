# Lean 4.12.0 验收记录

## 结论和量词

[R33 主文件](lean/Nineteen33.lean) 中两个目标都已通过内核。以下直接摘取 [AuditR33](lean/AuditR33.lean) 的 [完整输出](logs/audit.txt)。

```text
Green28R33.fair_of_support_card_le_nineteen (F : Green28.Poly) (bits : Green28.Binary F)
  (size : (Polynomial.support F).card ≤ 19) : Green28.Fair F
'Green28R33.fair_of_support_card_le_nineteen' depends on axioms: [propext, Classical.choice, Quot.sound]
Green28R33.binary_factors (A B : Green28.Poly) (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (size : (Polynomial.support (A * B)).card ≤ 19) : Green28.Binary A ∧ Green28.Binary B
'Green28R33.binary_factors' depends on axioms: [propext, Classical.choice, Quot.sound]
Green28R33.nineteen_monomial {A B : Green28.Poly} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (size : (Polynomial.support (A * B)).card = 19) :
  A = Polynomial.X ^ Polynomial.natDegree A ∨ B = Polynomial.X ^ Polynomial.natDegree B
'Green28R33.nineteen_monomial' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`Green28.Poly` 展开为 `Polynomial ℝ`。`Binary` 对所有自然数位置断言系数为 0 或 1。`Nonneg` 对每个系数断言非负。`Fair` 量化所有首一、逐项非负的两个实系数因子，分解等式为 `A * B = F`。支撑基数只数非零项。源码中没有次数、常数项、间距、分数值个数或每和表示数等附加假设。`Mass` 只在中间网格命题中出现，由真实卷积推出；`CoverAt` 仅在审计输出中供对照。

## 构建和公理

- 唯一父提交为 `08bfd23b71c01549706d46e2b18de21951db9d5d`。 [历史接口核验](evidence/history.json) 核对了五轮已有审计输出和关键源码。所有实际用到的 571 个历史项目模块的源、对象摘要及依赖递归核对，历史重编数为 0。R32 是直接父提交，使用 R31 与更早的相关数学结果。
- 新增 35 个模块，其中 30 个由 [原始证书](evidence/traces/) 生成，另有 `Packed33`、`Integer33`、`Rules33`、`Nineteen33` 和 `AuditR33`。所有分片的源码摘要见 [generated.json](logs/generated.json)，运行键、对象摘要、诊断摘要、内存和耗时见 [verification.json](logs/verification.json)。交付时从证书重生了相同的 30 个文件。
- 52 条 `#print axioms` 检查覆盖 18 个组的空子句结论及五份非生成源中的 34 条具名数学定理。4 条无公理，1 条仅用 `propext`，4 条用 `propext` 和 `Quot.sound`，43 条用 `propext`、`Classical.choice`、`Quot.sound`。未新增公理，不以原生布尔计算结果替代内核证明。转录程序不在公理列表中，提交给内核的是普通证明项。
- 守护入口 SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。本轮实际使用 Windows 单作业单线程，整树提交量上限 8 GiB，物理和提交余量各预留 8 GiB。最高作业树提交量为 3,373,400,064 字节，约 3.14 GiB。共享同一守护时段的记录是该时段累计高水位，不是各模块独立峰值。
- 新模块成功编译耗时累计 2,421.701 秒，含实际传递公理审计 533.922 秒。另有开发诊断与主动负对照 48.812 秒。全部 Lean 尝试合计 2,470.513 秒。上述均为编译调用累计墙钟时间，未把脚本、编辑与编译的重叠时间相加冒充研究历时。求解器发现及首次重放在另一份 [记录](evidence/discovery.json) 中单列，18 组合计 207.591 秒。

## 逐组核对

以下为每组的证书规模与生成模块编译时间。五个共享模块另计。

| 支撑大小 | 基础子句 | 推导步 | 前提引用 | 分片 | 秒 |
|---|---:|---:|---:|---:|---:|
| (4, 7) | 2,695 | 8,917 | 232,822 | 1 | 44.06 |
| (4, 8) | 3,706 | 18,920 | 790,207 | 2 | 119.30 |
| (4, 9) | 4,159 | 18,374 | 852,633 | 2 | 118.17 |
| (4, 10) | 3,050 | 7,029 | 255,310 | 1 | 56.27 |
| (4, 11) | 2,186 | 2,493 | 74,585 | 1 | 43.22 |
| (4, 12) | 647 | 333 | 5,610 | 1 | 47.66 |
| (4, 13) | 95 | 31 | 225 | 1 | 17.84 |
| (5, 6) | 3,746 | 15,859 | 555,870 | 1 | 79.64 |
| (5, 7) | 5,904 | 42,867 | 2,186,718 | 4 | 245.25 |
| (5, 8) | 5,891 | 30,833 | 1,367,784 | 3 | 178.50 |
| (5, 9) | 4,645 | 12,055 | 456,828 | 1 | 78.88 |
| (5, 10) | 2,386 | 2,163 | 67,354 | 1 | 44.17 |
| (5, 11) | 886 | 577 | 11,550 | 1 | 62.03 |
| (6, 6) | 6,633 | 41,173 | 1,985,962 | 4 | 234.89 |
| (6, 7) | 6,333 | 32,741 | 1,399,532 | 3 | 180.91 |
| (6, 8) | 4,903 | 10,918 | 401,678 | 1 | 67.17 |
| (6, 9) | 2,235 | 1,951 | 65,651 | 1 | 148.12 |
| (7, 7) | 4,068 | 5,829 | 200,907 | 1 | 50.20 |
| 合计 | 64,168 | 253,063 | 10,911,226 | 30 | 1,816.28 |

## 反查、失败及限制

[证据重放](evidence/controls.json) 包括 18 组各 5 种损坏和 16 个单位标记错误，共 106 次拒绝。它还将全部 R31 余表按支撑序号复算，以放大尺度检验不依赖具体次数。另用 [边界例](evidence/boundaries.json) 检查初始零项、18 与 20 项的非平凡分解及去掉二值前件的错误推论。

[失败诊断目录](logs/failures/) 保留三份独立记录。`Packed33` 首次应用 `rankOf_strict` 时漏写显式集合参数，修正后通过。`Integer33` 的声明名 `seal` 被解析为保留字，改名 `sealProof` 后通过。最后一个 [故意错误的证明](evidence/Rejected33.lean.txt) 在 $(5,10)$ 的第 4666 条整数根中对调两条假设，内核拒绝将 `p94 G` 作为另一等式。负对照没有进入任何成功模块的依赖链。原始输出与脱敏记录的摘要见 [diagnostics-index.json](logs/diagnostics-index.json)。

已核实的是缓存历史对象与新增模块的组合。完整的全历史清洁重编、重新下载 Mathlib、外部文献证明以及 R31 的独立组合覆盖不属于本轮验收。
