# R32 Lean 验收

## 直接接口

[Affine32.lean](lean/Affine32.lean) 中的主入口属于 `Green28R32`。下列签名沿用该文件的命名空间简写。完整展开的参数类型、定义和公理原文见 [audit.txt](logs/audit.txt)。

```lean
theorem affine_spectrum {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (dim : finrank ℚ (coeffSpan A)=2) :
    FiniteDimensional ℚ (coeffField A) ∧ coeffField A=coeffField B ∧
    coeffSpan B=asSpace (coeffField A) ∧
    3≤finrank ℚ (coeffField A) ∧ finrank ℚ (coeffField A)≤(strictValues B).card

theorem degree_le_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (dim : finrank ℚ (coeffSpan A)=2) :
    finrank ℚ (coeffField A)≤(strictValues B).card
```

最短调用为 `Green28R32.degree_le_values ma mb ha hb bits dim`。两定理都没有外部枚举、数域、归一化、假设某个具体权重无理或指数范围参数。数域有限性在复合结论内给出，避免把无限维对象的 finrank 默认值当成下界。

| 纸面含义 | 实际编码和检查 |
|---|---|
| 任意首一非负实分解 | `Green28.Poly` 展开为 `Polynomial ℝ`。两个 `Monic` 和两个 `Nonneg` 显式保留。二值条件作用于乘积的全部系数 |
| 任意初始零项 | R17 的 `split_lowest` 分别提出两端最低幂，R32 的 `span_shift` 和 R17 的 `weightValues_shift` 保持两项计数依据 |
| 有理维数与共同域次数 | R30 的 `coeffSpan` 对所有系数的值域取有理张成，`coeffField` 对同一集合取中间域生成。通过 R30 的 `power_eq_field` 在指数 1 处得到右系数空间 |
| 不同严格分数值 | R29 的 `strictValues` 对严格位的有限集取系数像，重复值自动合并，排除 0 与 1。通过 `strict_eq` 连接归一化的值集 |
| 两个位置 | [Pairs32](lean/Pairs32.lean) 的 `equal_pair_sharp` 显式要求 p < r。`affine_pair` 允许任意有理斜率和截距，其集合条件还兼容 p = r。`one_value` 只固定不同值数为 1 |

## 证明依赖

| 模块 | 内容 |
|---|---|
| [Rows32](lean/Rows32.lean) · [Square32](lean/Square32.lean) · [Rigidity32](lean/Rigidity32.lean) | 有限卷积、首个差异的两行矛盾、三掩码刚性 |
| [Line32](lean/Line32.lean) · [Projection32](lean/Projection32.lean) | 有理坐标泛函及逐系数投影。没有把泛函当成乘法同态 |
| [Chain32](lean/Chain32.lean) · [LastThree32](lean/LastThree32.lean) | 首次出现的前驱、整除性、末三类分解和不交性 |
| [Terminal32](lean/Terminal32.lean) | 两个分量消元、去掉单项式、最高单位行饱和矛盾 |
| [SmallField32](lean/SmallField32.lean) | 复共轭嵌入计数及 R21 全实域定理的应用 |
| [Affine32](lean/Affine32.lean) · [Pairs32](lean/Pairs32.lean) | 原多项式主定理、同值与有理仿射相关的特例 |
| [Boundary32](lean/Boundary32.lean) | 对每个正 p 证明第三掩码允许 2 时的局部反例。独立于主定理 |
| [AuditR32](lean/AuditR32.lean) | 合并上述依赖，打印定义、声明类型及传递公理 |

## 实际运行

- 唯一 Git 父提交为 `88eb168e25b0fdfc7b2ce36dac4ff04649bbb645`。沿用 Lean 4.12.0，Windows x86-64，编译器提交 `dc2533473114`，Mathlib `809c3fb3b5c8f5d7dace56e200b426187516535a`。其余锁、源码摘要、对象摘要和每次成功调用见 [verification.json](logs/verification.json)。
- 针对 R32 新建 12 个证明模块和 1 个审计模块。历史源从父提交及已锁定生成源比对，473 个历史项目对象按 R30、R21 两个成功记录的摘要复用，旧模块重编 0 次。依赖闭包不含 R31 项目模块，也没有使用外部 Lean 仓库。库依赖按已有修订与工具链校对，没有全量重建 Mathlib。
- 共打印 22 项定义、缩写或结构。66 次类型及传递公理查询中，新增 57 项，复查历史入口 9 项。65 项依赖 `[propext, Classical.choice, Quot.sound]`，仅 `consecutive` 依赖 `[propext, Quot.sound]`。13 个成功输入均无警告或错误，未采用原生计算背书、占位证明或新增公理。
- 使用共享 R17 守护入口，SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`，单作业、单工作线程。各次 Windows 作业树限额均为 8 GiB，两类系统余量各预留 8 GiB。成功调用总计 298.686 秒，计入六次失败共 415.295 秒。成功高水位 327,184,384 字节，全部尝试高水位 333,680,640 字节，约 318.22 MiB。读数是 Windows 作业提交量峰值，不等于整机驻留内存。
- [第三掩码反例](lean/Boundary32.lean)的参数化版本通过内核。[附加位置结论](proofs/positions.md)仅有书面证明。独立 Python 对照和外部比较材料均未进入证明假设。

## 失败日志

[六次诊断](logs/diagnostics-index.json)逐次记录原始输出摘要和去路径文本摘要，详细内容保存在 [failures](logs/failures/)。

| 模块 | 次数 | 原因及处理 |
|---|---:|---|
| Square32 | 1 | 改写目标时未保留非零假设的矛盾，另有不匹配的序关系名称。改为显式改写与不等式引理 |
| Rigidity32 | 2 | 当前环境无所用的乘积常数项名称，改用已证的首行公式。局部 let 展开改用 dsimp |
| Projection32 | 1 | 局部变量名与语法标记冲突，改名 |
| Chain32 | 1 | 自然数整除差的引理需要先传顺序条件，补齐已知不等式 |
| Affine32 | 1 | 端点引理只取首次出现谓词的非零分量，显式传入该分量 |

这些失败的输入均与成功源码摘要不同。没有原样重试，也没有把失败对象用于最终定理。
