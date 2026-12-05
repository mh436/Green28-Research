# R10 的形式化验收

最终类型由 Lean 在 Windows x64 的固定 4.12.0 环境下打印。`Poly` 为 \(\mathbb R[X]\)。`Fair F` 对任意首一、逐项非负且乘积为 \(F\) 的 \(A,B\) 给出 `Binary A ∧ Binary B`。

```lean
Green28R10.fourth_two_blocks_k (V W : Poly) (k : ℕ) (hk : 5 ≤ k) (dv : natDegree V = 2 * k - 4)
  (dw : natDegree W = 2 * k - 4) (bv : Binary V) (bw : Binary W) (v0 : coeff V 0 = 1) (w0 : coeff W 0 = 1)
  (one : Fair V ∨ Fair W) (front : Fair (cut V fun x => x ≤ k)) (back : Fair (down W (k - 4))) :
  Fair (V + X ^ (3 * k - 8) * W)
```

```text
'Green28R10.fourth_two_blocks_k' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`front` 保存原低块从 0 到 \(k\) 的位置，`back` 把原高块从 \(k-4\) 到 \(2k-4\) 的位置平移至原点。两者各有 \(k+1\) 个原始位置。最终类型没有对高窗常数项作正性要求，也没有 `FairThrough` 参数。[实际审计流水](logs/audit.txt) · [零首位实例及公理](logs/high-window.txt)

## 构建与查询范围

从空项目对象目录编译 **82 个项目模块**。其中有 48 个固定基线模块、审核附录 1 个、R10 手写模块连同审计入口 5 个、从证书生成的模块 28 个。版本为 Lean `dc2533473114`，Mathlib `809c3fb3b5c8f5d7dace56e200b426187516535a`。研究过程共享锁定的依赖对象，项目模块全部从源码重建。[版本、模块与摘要](logs/verification.json) · [完整构建输出](logs/build.txt)

主审计有 **81 项传递公理查询**。审核附录 3 项，R10 一般声明 8 项，每个次数对 5 项，共 70 项。每组的五项分别是数字子句不可满足、数字与抽象公式的解码等式、抽象公式不可满足、见证表通过检查及实数分解结论。81 项中有 14 项没有公理依赖，14 项只列 `propext`、`Quot.sound`，其余 53 项列 `propext`、`Classical.choice`、`Quot.sound`。额外边界调用例另行审计。源文件扫描和传递审计均由复现入口实施。[81 项完整公理表](logs/axioms.txt) · [精确查询列表](lean/AuditR10.lean)

| 声明 | 使用条件与用途 |
| --- | --- |
| `gap23_factors` | 归一化，总次数 23，短次数至多 10，积的第 11 位为零 |
| `gap28_factors` | 归一化，总次数 28，短次数至多 12，积的第 13 和 14 位为零 |
| `fourth_gap_repack` | 从真实中央系数得到一个归一化分解，精确次数为 \(16+p\)、\(12-p\)，禁位 13、14、15 得到保留，两个因子各自的二值性双向传递 |
| `fourth_crossing` | 实际交叉与公平原窗推出两因子二值 |
| `fourth_two_blocks`、`fourth_two_blocks_k` | 分别按 \(g>0\) 和 \(k\ge5\) 表述整个第四层的公平性 |

`Batteries.Tactic.OpenPrivate` 用来按名称引用固定基线中的行、角点和原窗辅助证明，其结论仍由 Lean 内核检查。R10 直接引用 R06 已公开的六个小次数证明。构建日志中的命名空间 `Green28ReviewR07` 来自已经公开的 R08 审核附录，单独归档的 R07 目录没有进入依赖链。审核范围限于本轮第四层判据及其禁位子问题，R10 的独立复核仍由负责人执行。[公开 R08 附录](https://github.com/mh436/Green28-Research/blob/9f37875d6e275b5a5dd970e5be64353942170b23/R08/review/FourthLayerSeed.lean) · [有限覆盖](DEGREE_COVERAGE.md) · [重建方法](REPRODUCE.md)
