# R38 形式化验收

## 本轮实际运行

Lean 4.12.0，Windows x86-64，提交短号 `dc2533473114`。Mathlib 固定为 `809c3fb3b5c8f5d7dace56e200b426187516535a`。本轮按新增模块逐个编译，既有成功输入按摘要复用。父提交 `6be2d6ecfc73b4c2d934fa739a2df8fc007bf473` 的 R37 验收记录锁定工具链，R34 验收记录锁定证明依赖。13 个 R34 依赖加 3 个初始项目模块共 16 个历史对象均核对源码与对象摘要，历史重编 0 个。没有从零联网安装或全库重建。

| 项目 | 观测值 |
|---|---:|
| 新验收模块 | 20 个证明模块，3 个增量审计入口 |
| 新声明查询 | 74，含辅助引理 |
| 旧接口抽查 | 10 |
| 未作为最终成功输入的记录 | 10，含一个刻意负对照 |
| 通过输入的编译时间合计 | 308.265 秒 |
| 含所有未通过输入 | 441.265 秒 |
| 守护入口作业树提交内存峰值 | 255,787,008 字节，约 243.94 MiB |
| 作业树上限 / 系统预留 | 12 GiB / 16 GiB |
| 并发 Lean 作业 / 工作线程 | 1 / 1 |

内存值为 Windows Job 的 PeakJobMemoryUsed，非整机物理内存占用，也不含单独的 Python 离线检验。每次作业的周边内存、限额、用时、源和对象摘要见 [verification.json](logs/verification.json) 及 [失败日志](logs/failures/)。所有 Lean 调用均经锁定守护入口，SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。

## 逐项对照

声明均在 `Green28R38`。实多项式 `Green28.Poly` 是 `Polynomial ℝ`。`Binary` 逐个自然数下标检查 0 或 1，`Nonneg` 逐个下标检查非负。下面是引用入口，精确类型、量词及公理均在 [audit.txt](logs/audit.txt)。

| 入口 | 数学范围 |
|---|---|
| [gram_nonneg](lean/Gram38.lean) | $DR=PQ$，四者为整多项式，仅 $P,Q$ 需二值，结论是 $D,R$ 系数内积非负 |
| [exclude_both](lean/Both38.lean) | R34 两表之一，常数项均为 1，左因子实际出现 $a$，二值积不可能。`exclude04` 特化至第 4 表 |
| [exclude05](lean/Fifth38.lean) | 使用交叉计数独立排除第 5 表 |
| [exclude36、binary36](lean/All38.lean) | `Listed i t` 是固定余表清单中的一个成员。前者排除归一化且左侧使用分数的 `Fits`，后者允许初始零和未使用的权重，要求首一非负 |
| [real_last_two](lean/All38.lean) | `extra=false` 读第 4 表，`true` 读第 5 表。每次选择固定一张表 |
| [exclude_wide](lean/Wide38.lean) | 归一化、左侧使用分数时的坐标排除。`Wide` 对整数 $w,q,r$ 显式要求 `digit q` 与 `admissible (w-q) r` |
| [wide_of_linear](lean/Round38.lean) | 从实数区间 $[0,1]$ 和线性坐标条件推出 `Wide` |
| [binary_linear、binary_mixed](lean/Mixed38.lean) | 首一、非负、实多项式、允许初始零。前者要求每个右系数有独立的整数表示 $w-aq+a^2r$，$q$ 为 0 或 1。后者明确列出六个可混用系数 |
| [forced04](lean/Fourth38.lean) 与 [mass04](lean/Mass38.lean) | 第 4 表的早期必要条件，前提最终由另一条路径排除 |

`binary_linear` 使用 R34 的整坐标卷积与三次独立性，以及既有平移、系数界和二值余因子引理。该证明通过 `mask_obstruction` 和 `binary_square`，没有使用 `Trace.next_joint` 的首次偏离结论。目录版本可直接通过 `trace_block` 与 R34 的首次偏离闭合。所有声明均无外部搜索、数值根、额外有限公平性猜想或预设卷积行数输入。

## 公理和日志

三个入口依次是 `AuditR38`、`Seal38`、`General38`。每个入口只追加未查询的本轮声明，后一个导入前一个，旧对象不重编。它们的原始输出依次为 30,772、6,042、6,032 字节，直接拼接成 `logs/audit.txt`，SHA-256 为 `a085bf3c70cf3c289514c74aaa27f02834929ae1dd5cb3354b30c60592cd2383`。每个公开定理都有 `#check` 和传递 `#print axioms`，定义另作 `#print`。84 项中，80 项只用 `propext, Classical.choice, Quot.sound`，2 项只用 `propext, Quot.sound`，1 项只用 `propext`，1 项无公理。所有主接口均只含上述三种标准公理。无占位证明、自设公理或原生判定公理。

## 失败和负对照

- `Cross38`、`Masks38`、`Demand38`、`Fifth38`、`Shift38`、`Gap38`、`Integral38` 的早期输入有类型、改写、依赖或算术证明问题。修正后只运行变更输入。
- `All38`、`Round38` 各有一次编译返回 0 但带简写警告，按本轮无警告验收规则未计成功。两次均修正了证明文本。
- [Rejected38](evidence/Rejected38.lean.txt) 故意移植错误的局部容量断言，编译未通过。其显式反例见 [精确对照](proofs/controls.md)，不能单凭自动化失败推断命题为假。该输入不导入成功链。
- `logs/diagnostics-index.json` 绑定原始诊断和去路径诊断摘要。包内只发放去路径文本及资源记录，不含机器路径、原始缓存或历史失败版本的完整源码。
