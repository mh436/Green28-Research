# R14 内核验收

使用 Windows 上的 Lean 4.12.0，工具链提交 dc2533473114，Mathlib 提交 809c3fb3b5c8f5d7dace56e200b426187516535a。主定理及专项命题在同一实系数环境中编译。完整记录含八个依赖包版本、工具与共享入口摘要、每个项目源文件与编译对象摘要、每项声明的类型及传递公理。[构建记录](logs/verification.json) · [原始查询输出](logs/audit.txt)

## 两类接触的可调用类型

以下为 Lean 实际打印的类型。Layout 来自双向几何归约，固定两因子的首一性、非负性、单位常数、乘积二值、空档、两端覆盖和支撑界。第一个声明固定 p=5,r=0。后两个声明固定 q=5,p+r=g，并保留短因子内边缘 v 的取值条件。

```lean
Green28R14.long_contact {A B : Green28.Poly} {g q s t v : ℕ} (e : Green28R14.Layout A B g 5 q 0 s t v) :
  Green28.Binary A ∧ Green28.Binary B

Green28R14.short_occupied_contact {A B : Green28.Poly} {g p r s t v : ℕ} (e : Green28R14.Layout A B g p 5 r s t v)
  (edge : p + r = g) (occupied : Polynomial.coeff B v ≠ 0) :
  Polynomial.coeff A t = 1 ∧ Green28.Binary A ∧ Green28.Binary B

Green28R14.short_empty_contact {A B : Green28.Poly} {g p r s t v : ℕ} (e : Green28R14.Layout A B g p 5 r s t v)
  (edge : p + r = g) (empty : Polynomial.coeff B v = 0)
  (front : Green28.Fair (Green28.cut (A * B) fun x => x ≤ g + 5)) : Green28.Binary (Green28R14.pref B 5)
```

## 窄端、实际交叉与原区块的可调用类型

```lean
Green28R14.fifth_narrow {A B : Green28.Poly} {g p q r s sr : ℕ} (c : Green28R04.BandFrame A B g 5 p)
  (f : Green28R04.BandGeometry A B g 5 p s q)
  (b : Green28R04.BandGeometry (Polynomial.reverse A) (Polynomial.reverse B) g 5 p sr r) (hg : 6 ≤ g) (pg : p < g)
  (qg : q < g) (rg : r < g) (ends : ∀ (j : ℕ), Polynomial.coeff B j ≠ 0 → j ≤ q ∨ Polynomial.natDegree B - j ≤ r)
  (front : Green28.Fair (Green28.cut (A * B) fun x => x ≤ g + 5))
  (back : Green28.Fair (Green28.down (A * B) (4 * g + 5))) : Green28.Binary A ∧ Green28.Binary B

Green28R14.fifth_crossing {A B : Green28.Poly} {g p : ℕ} (c : Green28R04.BandFrame A B g 5 p)
  (cross : Green28R04.BandCrossing A B g 5) (hg : 6 ≤ g) (front : Green28.Fair (Green28.cut (A * B) fun x => x ≤ g + 5))
  (back : Green28.Fair (Green28.down (A * B) (4 * g + 5))) : Green28.Binary A ∧ Green28.Binary B

Green28R14.fifth_two_blocks_k (V W : Green28.Poly) (k : ℕ) (hk : 11 ≤ k) (dv : Polynomial.natDegree V = 2 * k - 5)
  (dw : Polynomial.natDegree W = 2 * k - 5) (bv : Green28.Binary V) (bw : Green28.Binary W)
  (v0 : Polynomial.coeff V 0 = 1) (w0 : Polynomial.coeff W 0 = 1) (one : Green28.Fair V ∨ Green28.Fair W)
  (front : Green28.Fair (Green28.cut V fun x => x ≤ k)) (back : Green28.Fair (Green28.down W (k - 5))) :
  Green28.Fair (V + Polynomial.X ^ (3 * k - 10) * W)
```

| 条件 | 形式化解释 |
|---|---|
| 系数域及公平性 | Green28.Poly 为 Polynomial ℝ；Fair 对所有首一、逐项非负的实系数分解量化。Binary 对所有自然数系数位置量化。 |
| 实际交叉 | BandCrossing 给出实占的长因子位置；BandFrame 规定两个因子次数、常数项及乘积空档。 |
| 原始窗口 | cut 保留第 0 至 k 位，down W (k-5) 的第 i 位为 W 的第 i+k-5 位，包括该窗口首位为零的情形。反读使用固定反射宽 k。 |
| 整块公平与结论 | 原区块定理只要求 Fair V 或 Fair W；其中的实际交叉结论仅用两原窗公平。主定理直接返回 Fair。 |
| 有限输入 | 主定理的类型和证明都不需要 FairThrough 参数或外部计算证书。R12 既有几何引理内部已经内核验证的有限证明仍属于历史依赖。 |

## 实际构建与传递公理

12 个数学模块和 1 个审计模块均以退出码 0 通过。按投影、构造器以外的源码具名声明计数，共 58 个定理（其中 4 个私有辅助）、9 个 def、6 个 abbrev、2 个 structure。全部 75 个都具有 #check 和 #print axioms 记录。64 项依赖 propext、Classical.choice、Quot.sound，7 项依赖 propext、Quot.sound，4 项不依赖公理。上列六个专项与主声明均在第一组。审计核对了实际传递输出，新增源码检查排除了未证占位、自设公理及基于原生执行的断言。[审计入口](lean/AuditR14.lean)

63 个历史对象中有 37 个来自截至 R10 的基线、1 个来自 R11、12 个来自 R12、13 个来自 R13。源码与 R13 父基线提交中的 Git 文件逐字节核对，编译对象比对 R13 已审核的散列。旧模块编译 0 次。新源码开发中的诊断按模块修正；随包的 13 份记录对应最终成功输入。核验使用同一台机器共享的一项作业、一个 Lean 工作线程，整作业树上限 8,589,934,592 字节，并预留至少 8 GiB 物理内存及可提交余量。最高成功内存高水位在 ContactSamples 所在作业中，为 491,065,344 字节。

## 可重放的证据

相同证明输入优先对照已有成功记录。常规复核重建审计源码、核对所有类型和传递输出，重放原始窗口实验及独立边界计算，全程启动 0 个 Lean 进程。若有新的源码或具体疑点，可通过共享入口选定最小的新增模块重验。R14 尚待负责人独立复核，随附的独立审核文件对应 R13。[复现入口](REPRODUCE.md)
