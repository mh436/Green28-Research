# R31 内核验收记录

## 结论边界

[原始输出](logs/audit.txt)依次打印定义、完整类型及传递公理。项目的 `Poly` 就是 `Polynomial ℝ`。定义 `Fair F` 对任意两个首一逐系数非负的实多项式量化，以乘积等于 F 为条件。二值性逐个自然数指数判定。计数取 `support.card`，不限制次数、初始零项或间距。

| 入口（均在 Green28R31） | 核内结论 | 外部输入 |
|---|---|---|
| [cells_sum、unit_iff_single、realize](lean/Fibers31.lean) | 完整正配对之和等于实际系数，只有单位对独占，匹配的矛盾行排除真实分解 | 无 |
| [catalog_closed](lean/Catalog31.lean) | 对任意严格介于 0 和 1 的实权重，目录中每一组方程都不可能同时成立 | 无 |
| [extract_candidate](lean/Sizes31.lean) | 归一化、两侧非二值且项数已排序时得到精确几何约束 | 无 |
| [uncovered_of_nonbinary](lean/Reduction31.lean) | 若原乘积至多 23 项而有非二值分解，则在原项数处有满足 Sizes、未命中目录的带单位标记支撑 | 无 |
| [factors_outside_sizes](lean/Reduction31.lean) | 至多 23 项且排序后大小不满足 Sizes，则两因子均二值 | 无 |
| [prime_of_fair](lean/Prime31.lean) | 任意已公平的二值积若项数为素数，则至少一个首一因子为单项式 | 无覆盖要求，须有公平性 |
| [fair_through_23](lean/Reduction31.lean) | 至多 23 项的二值多项式公平 | Cover |
| [nineteen_or_twenty_three](lean/Prime31.lean) | 恰有 19 或 23 项时有一因子为 X 的幂 | 仅该项数的 CoverAt |
| [unique_sums_through_23](lean/Prime31.lean) | 支撑中任意两个同和配对逐坐标相同 | Cover |

三个主要声明如下，省略命名空间限定。

```lean
uncovered_of_nonbinary {A B : Poly} (ma : A.Monic) (mb : B.Monic)
  (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
  (hi : (A*B).support.card ≤ 23) (bad : ¬(Binary A ∧ Binary B)) :
  Miss (min A.support.card B.support.card) (max A.support.card B.support.card)
    (A*B).support.card

fair_through_23 (cover : Cover) (F : Poly) (bits : Binary F)
  (hi : F.support.card ≤ 23) : Fair F

nineteen_or_twenty_three {A B : Poly} (ma : A.Monic) (mb : B.Monic)
  (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
  (size : (A*B).support.card = 19 ∨ (A*B).support.card = 23)
  (cover : CoverAt (A*B).support.card) :
  A = X^A.natDegree ∨ B = X^B.natDegree
```

`CoverAt s` 量化四个自然数有限集 X、Y、U、V。对满足 Candidate 且和集大小为 s 的每一组，须找到目录中的行组和 `Occurs` 见证。后者只要求给字母指定一侧及指数，并在若干实际和位置逐行匹配整个多重集。这里没有实系数变量或公平性输入。`Cover` 合并 19 至 23 的五项要求。自然数指数无界，从有限秩表回到任意支撑的步骤见[几何证明](proofs/geometry.md)。

C 遍历与 Python 见证匹配均在 Lean 外。没有将程序返回值或覆盖陈述声明为公理。成功的公理清单无法消除定理参数。**不带覆盖参数的支撑项数通界仍为 R28 的 18 项。**

## 本机实测

- 父提交为 `f02f56058e874ea177677ee5b08c7b0b42477468`。Lean 4.12.0，Windows x86-64，Mathlib `809c3fb3b5c8f5d7dace56e200b426187516535a`。其余锁定版本、依赖名、源和对象摘要见[构建记录](logs/verification.json)。
- 新增 11 个证明模块和一个审计模块。6 个生成模块含 25 种行组及总目录。实际导入 560 个历史项目对象，按 R30 和 R28 的既有记录逐个比对源码与对象。旧模块重编 0 个。项目闭包从 AuditR31 递归追溯，外部 Mathlib 等依赖按版本锁定，未对整个工具链重新自举。
- [AuditR31](lean/AuditR31.lean)打印 51 个定义或缩写。61 次类型与公理查询中有 51 个新增声明及 10 个历史入口。60 项为 `[propext, Classical.choice, Quot.sound]`，仅 `mem_cells` 为 `[propext, Quot.sound]`。最终 12 份输入均无警告或错误，通过受限声明扫描。
- 实际入口为共享 R17 自适应守护程序，SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。全机互斥、单作业、一个工作线程。各次 Windows 作业树限额 8 GiB，物理与可提交余量各预留 8 GiB。作业对象记录的最高提交量 344,514,560 字节，约 328.55 MiB。这个读数不代表整机驻留内存或历史构建内存。
- 成功的调用累计 616.969 秒，含审计 441.906 秒。连同两次失败共 654.531 秒。各模块记录的峰值是各自所处作业的高水位，不能相加。

## 失败与修正

[诊断索引](logs/diagnostics-index.json)保留原始摘要和脱敏文本摘要。[第一次诊断](logs/failures/Fibers31-1797434363886586100.txt)显示有序对等式不能直接用代换战术处理，嵌套列表与多重集的类型也不匹配。改为重写有序对，明确给每个单项式做多重集转换。该次编译错误恢复时还输出了占位证明警告，失败对象未采信。[第二次诊断](logs/failures/Fibers31-1797434393609303100.txt)显示两次列表映射尚未化为复合映射，加入 `List.map_map` 后通过。两份失败记录的输入摘要均区别于成功输入，未重试原样失败输入。只有最终成功的源码进入证明目录。

归档校验另有[内存篡改测试](scripts/tamper.py)，不调用 Lean。复核方法见[复现说明](REPRODUCE.md)。
