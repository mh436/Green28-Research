# Lean 内核验收

**固定环境。** Lean 4.12.0，Windows x64，构建 `dc2533473114`。固定项目基线为 R05、R06 双提交候选的顶端 `2d2b2e5cbd53312a44c588608fc52abb88e67502`。Mathlib 及另外七个包的实际 Git 修订已和基线中的 Lake 清单逐项相符。[全部输入源与摘要](logs/rebuild.json)

**审查附录。** 收到的 `FourthLayerSeed.lean` 原始 SHA-256 为 `ca085e959ddb2fcd630e7fcecd3c8d9e3ed21e07d775c4b8ac3728fae81a85e3`。逐字节保留并由固定工具链重编。`Green28ReviewR07.second_end_bit` 和 `Green28ReviewR07.fourth_balanced_ends` 的来源为 R07 之后的独立审查，后者保留原假设 \(g\ge3\) 与双端各宽二的支撑覆盖。[附录原件](review/FourthLayerSeed.lean)

**验收范围。** 从空项目对象目录依序重编 36 个传递导入模块，29 个来自固定基线，1 个来自审核附录，5 个为 R08 数学模块，1 个为最终审计入口。只复用标准库及 Lake 上游对象。项目实际的 `Poly` 展开为 \(\mathbb R[X]\)，`Nonneg` 和 `Binary` 均对所有自然数系数位置量化。`Fair` 对全部首一、逐项非负的实分解量化。最终日志同时打印了 `Normalized`、`BandFrame` 与 `BandCrossing` 的定义。[实际类型与传递公理输出](logs/audit.txt)

| 模块与来源 | 审计公开声明数 | 核查内容 |
| --- | ---: | --- |
| FourthLayerSeed，审查方 | 2 | 二阶反读系数及 \(2+2\) |
| FourthLocal，R08 | 4 | 归一化反读、任意宽对面端带的一次端引理、已知四次因子、完整子积 |
| FourthEqual，R08 | 6 | 反读覆盖、拼接两端、长因子首段、\(p=g\) |
| FourthSuccessor，R08 | 4 | 二次前缀、分数系数迫使的缺项、三次非连续截取、\(p=g+1\) |
| FourthPeripheral，R08 | 4 | 三项余型、\(p=g+2\)、全部支撑覆盖与实际交叉 |
| FourthBlocks，R08 | 2 | 原始两块的交叉结论、任一整块公平的短因子推论 |

22 次 `#print axioms` 的逐项输出均为 `[propext, Classical.choice, Quot.sound]`。该列表含每个声明的全部传递依赖，模块内的私有引理包含在相关定理的传递审计中。R08 侧没有导入 R06 或 R07 的有限公平性定理。附录导入 `LeafCases` 以使用已有的实系数定义，但不需要载入 110 组或其后新增的证书。R07 全量构建在此轮按研究方记录引用。[审计入口](lean/Audit.lean) · [复现命令](REPRODUCE.md)

## 核心输出摘录

在另一目录只复制 R08 源码与构建、支撑检验脚本，显式传入依赖位置，第二次从空项目对象目录重编。两次使用同一台 Windows 机器和同一批上游缓存。最终审计 8,563 字节，SHA-256 为 `cb8465a0598c19f53ba23bd0f1f8a5a8277311177e91ba916cc2d5c8ccb77293`。审计、模块及输入摘要、整数支撑检验三份输出均逐字节相同。另从空 Git 仓库恢复固定 R04 加 R05、R06 增量包，恢复出的 29 份实际输入源码均与构建时的字节相同。该恢复测试和两次重建分别记录。[重放字节比较](logs/replay-check.json)

以下为实际日志中的两项类型。`B` 是选定的一方，交换律允许把相同的次数条件加在另一方。

```lean
Green28R08.fourth_large_deficit {A B : Poly} {g p : ℕ} (c : BandFrame A B g 4 p) (cross : BandCrossing A B g 4)
  (hg : 5 ≤ g) (large : g ≤ p) : Binary A ∧ Binary B

Green28R08.fourth_short_factor {A B V W : Poly} {g : ℕ} (hg : 5 ≤ g) (dv : natDegree V = 2 * g + 4)
  (dw : natDegree W = 2 * g + 4) (bv : Binary V) (bw : Binary W) (v0 : coeff V 0 = 1) (w0 : coeff W 0 = 1)
  (one : Fair V ∨ Fair W) (ma : Monic A) (mb : Monic B) (ha : Nonneg A) (hb : Nonneg B)
  (eq : A * B = V + X ^ (3 * g + 4) * W) (short : natDegree B ≤ g + 4) : Binary A ∧ Binary B
```

```text
'Green28R08.fourth_large_deficit' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R08.fourth_short_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`fourth_short_factor` 的结论量化满足指定次数条件的一个分解。`fourth_crossing_blocks` 去掉整块公平的前提，改为实际交叉。两者均没有原窗或稀疏性输入。[原始区块源码](lean/FourthBlocks.lean)
