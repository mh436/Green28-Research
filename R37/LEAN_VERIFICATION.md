# Lean 验收记录

## 实际结论

[完整打印](logs/audit.txt) 保存了定义、全部模式正文、定理类型和传递公理。[机器记录](logs/verification.json) 包括父版本、模块输入、对象摘要、依赖边、限额和耗时。命名空间为 `Green28R37`。`Poly` 是 `Polynomial ℝ`，`Nonneg` 和 `Binary` 均对所有自然数位置量化，`Fair` 对全部首一、逐项非负的实分解量化。

| 层级 | 声明 | 适用条件及范围 |
|---|---|---|
| 无外部证据 | [arranged, actual, caps](lean/Sizes37.lean) | 剥初始幂，交换，保住三个支撑大小。24–25 项真实失败必满足新图形和尺寸 |
| 无外部证据 | [closed, missed, outside](lean/Bridge37.lean) | 58 个通用模式不可实现。原始反例会给出漏过全部模式的图形。尺寸窗外两因子二值 |
| 无外部证据 | [no_balanced](lean/Tight37.lean)、[strict_square, strict_support, twelve_at_25](lean/Strict37.lean) | 双侧各至少两个分数位置的归一化分解，任意项数均有严格平方界。原始失败分解至多 25 项也有此界。25 项且输入项数和至多 12 时两因子二值 |
| 带离散前提 | `fair_at` 和 [classify](lean/Pairs37.lean) | 24 或 25 项，须该项数的 `Covers`。得到公平、可能的项数对及每个和的配对唯一性 |
| 带离散前提 | [through25](lean/Main37.lean) | ≤19 直接用 R33，20–23 需要 R31 旧覆盖，24–25 需要 R37 新覆盖 |

根接口如下，省略导入与命名空间打开语句。

```lean
def Prior : Prop := ∀ s : ℕ, 20≤s → s≤23 → Green28R31.CoverAt s
def Extension : Prop := Covers 24 ∧ Covers 25
theorem through25 (old : Prior) (new : Extension) (F : Poly) (bits : Binary F)
    (cap : F.support.card≤25) : Fair F
```

实际 `Covers s` 量化四个自然数有限集。只要 `Diagram` 和和集大小为 $s$，就必须有 `family` 内某个模式发生。`Occurs` 比较完整行的多重集。它不要求提供实权重解。`Prior` 没有 19 项前提。两项属性都显式保留在类型里，公理清单再短也不能省略它们。

```lean
theorem strict_support {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card≤25) (bad : ¬(Binary A ∧ Binary B)) :
    4*((A*B).support.card:ℝ)<((A.support.card:ℝ)+B.support.card-2)^2
```

## 证明来源与机器记录

- Lean 4.12.0，Windows x86_64，`dc2533473114`。Mathlib `809c3fb3b5c8f5d7dace56e200b426187516535a`。固定的 R17 守护入口 SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。
- 复用 R33 和 R32 依赖闭包，对照 R36 父树和 R31、R32、R33、R36 记录。访问 628 个历史项目对象，按源码和对象的原始摘要检查，历史编译数为零。其中 509 份源码可直接从父 Git 树读取，另 119 份为 R27、R28、R33 的历史生成输入，按原记录读取本地生成目录。历史记录和完整 Mathlib 仍是复用的信任边界。
- 本轮成功的 17 个新模块包含 9 个模式证明模块、`Catalog37`、`Sizes37`、`Bridge37`、`Pairs37`、`Main37`、`Tight37`、`Strict37` 和 `AuditR37`。其中 33 个新模式有各自的排除定理，旧 25 个用 `catalog_closed`。`linear_combination` 的证明确由内核检查，不需要信任生成器算出的等式。
- [审计源码](lean/AuditR37.lean) 对 51 个新证明和 11 个历史接口执行 62 次公理查询。全部为 `[propext, Classical.choice, Quot.sound]`。无跳过证明、项目新公理或以原生决策代替内核证明。查询计入辅助引理，不代表 62 个独立研究结论。
- 审计日志 SHA-256 为 `3d808f4ea9fe0d260ccca26408f631e13e8fa650eafc2386ce7e1d81cbd368c6`。`scripts/replay.py` 从 `#print` 文本重读 58 张模式，确认目录和逐格匹配。此文本解析属于外部核验。
- 实际全机共享单作业，编译器单工作线程。作业树上限 12 GiB，物理与提交余量各预留 16 GiB。观测到的最大作业树提交高水位 463,323,136 字节，约 441.86 MiB。该指标不是整机内存也不包括独立的 Python 搜索。成功编译器调用累计 463.860 秒，含被舍弃输入和负对照共 517.204 秒。
- [诊断索引](logs/diagnostics-index.json) 绑定三个独立记录的原输出和脱敏副本。`Bridge37` 在 `min_le_max` 后多写两个显式参数，改为隐式推断。`Strict37` 初次有两个未使用的变量警告，已修正。两者均只验证了变更的输入。刻意提交的 `¬ Window 4 8 24` 归约到未解决的 `False`，编译器拒绝，见 [负对照](evidence/Rejected37.lean.txt)。这是窗口筛选与真实可实现性之别。未把该文件当作成功模块。
