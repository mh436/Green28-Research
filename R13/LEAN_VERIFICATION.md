# R13 内核验收

实际运行环境为 Windows 上的 Lean 4.12.0，工具链提交 dc2533473114。mathlib 固定在 809c3fb3b5c8f5d7dace56e200b426187516535a，八个依赖包的完整固定版本、编译器文件摘要、共享入口摘要及逐模块对象摘要均见机器记录。[验证记录](logs/verification.json)

## 最终声明与数学假设

```lean
Green28R13.fifth_large_deficit {A B : Green28.Poly} {g p : ℕ}
  (c : Green28R04.BandFrame A B g 5 p)
  (cross : Green28R04.BandCrossing A B g 5)
  (hg : 6 ≤ g) (large : g ≤ p) : Green28.Binary A ∧ Green28.Binary B

Green28R13.fifth_remaining {A B : Green28.Poly} {g p : ℕ}
  (c : Green28R04.BandFrame A B g 5 p)
  (cross : Green28R04.BandCrossing A B g 5) (hg : 6 ≤ g)
  (fail : ¬(Green28.Binary A ∧ Green28.Binary B)) :
  p < g ∧
  Green28R09.actualWidth A (2*g+5) < g ∧
  Green28R09.actualWidth A.reverse (2*g+5) < g ∧
  ∀ j, B.coeff j ≠ 0 →
    j ≤ Green28R09.actualWidth A (2*g+5) ∨
    B.natDegree-j ≤ Green28R09.actualWidth A.reverse (2*g+5)
```

上段用点记法简写多项式的系数、反读与次数。内核打印的完整类型和每一项实际公理输出均随包保存。[完整原始输出](logs/audit.txt)

| 纸面条件 | Lean 中的含义 |
|---|---|
| 实系数，首一，非负，常数 1 | Green28.Poly 是 Polynomial ℝ。BandFrame 的 ma、mb、ha、hb、a0、b0 给出两因子的这些性质。 |
| 二值乘积及几何 | bf 量化所有自然数位置。da、db 固定次数，gap 只约束乘积非零的位置。 |
| 实际交叉 | BandCrossing 要求存在非零 A 系数跨越区块，允许两内端取等。 |
| 有序端宽及反读 | Ends 的 band 是支持上界。flip 反读两个完整多项式；fifth_remaining 中正反两个 actualWidth 是分别计算的。 |
| 结论 | Binary 在所有位置量化实系数等于 0 或 1。主定理不带公平性、有限计算或有理性假设。 |

## 新模块与历史对象

13 个数学模块和 1 个审计模块实际通过。RowsTwo、RowsOne、RowsZero 的 Python 生成器提出 15 条稀疏卷积行及其需要的矩形或混合表达式，共 31 个恒等式。Lean 证明所列配对悉数落在指定反对角线上，又证明每个非零配对都在名单内，再对有限和求值。计算脚本的正确性没有被加入定理假设。CrossingFamily 的参数化实例与证明使用相同的实系数定义。[精确卷积生成器](scripts/diagonals.py) · [验证入口](scripts/check.py)

历史复用共 50 个项目对象，其中 R10 基线对象 37 个、R11 对象 1 个、R12 对象 12 个。每一份历史源码都与固定父提交中的 Git 文件对象核对，编译对象与 R12 验收记录中的 SHA-256 相同。研究机使用已成功构建的依赖缓存，本轮历史编译次数为 0。对新增源码进行过诊断和修正，记录统计的是最终成功输入；最终的 14 份记录都以退出码 0 完成。

全程使用同时一项作业、一个 Lean 工作线程的共享入口。每次作业树提交上限为 8,589,934,592 字节，系统预留量至少为同一数值。记录的最高成功峰值 317,976,576 字节出现在 RowsZero 所在的作业。该指标是名额持有期间整棵作业树的提交内存高水位，多个依次编译的模块可共享同一高水位。[逐模块测量](logs/verification.json)

## 声明清点与公理

100 项 #check 及 100 项 #print axioms 对应项目手写或生成源码中的全部具名声明。91 个定理中 7 个为私有辅助，另有 5 个 def、3 个 abbrev、1 个 structure。Lean 自动生成的结构投影没有计作独立结果。97 项依赖 propext、Classical.choice、Quot.sound，3 项只依赖 propext、Quot.sound。主定理、剩余条件、两位端部引理、统一交叉族和 g=6 边界实例均属于前一组。源码及传递输出均经检查，没有未证占位、自设公理或原生计算公理。[审计源码](lean/AuditR13.lean) · [逐项原始输出](logs/audit.txt)
