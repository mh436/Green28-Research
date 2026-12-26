# 如何复核 · Checking the span theorems

[导读 · Guide](README.md) · [Lean 4.12.0](lean/) · [Build record](logs/build.json) · [SHA-256](SHA256SUMS)

## 从哪些声明开始 · Where to start

| 范围 · Scope | 主要声明 · Entry points | 新模块 · Modules | 不同声明 · Distinct | 公理查询 · Queries |
|---|---|---:|---:|---:|
| [R104–R106](index/R104-R106.md) | [necessary_conditions](lean/Actual106R.lean#L38) · [unequal_sums](lean/Sums106R.lean#L11) | 50 | 275 | 285 |
| [R107–R109](index/R107-R109.md) | [interval_bounds](lean/Dice109R.lean#L16) · [dichotomy](lean/Dice109R.lean) | 95 | 276 | 327 |
| [R110–R112](index/R110-R112.md) | [span_ten](lean/SpanTen112R.lean#L7) · [span_four_light](lean/Counts112R.lean#L9) · [eleven_boundary](lean/Counts112R.lean#L27) | 233 | 573 | 605 |
| **合计 · Total** | [106](logs/highlights-106.txt) · [109](logs/highlights-109.txt) · [112](logs/highlights-112.txt) | **378** | **1,124** | **1,217** |

点第一列按名称查找，每一行都能跳到声明源码和当时打印的类型，类型之后是公理输出。查询含重复，声明含定义及中间引理。前作 [69 个模块](../reflection/logs/build.json) 只保留一份，未计入新增数。

Use the first column for a name-sorted index. Each entry links to the source and to a printed type followed by its axiom dependencies. The counts include auxiliary lemmas and definitions. Some declarations were queried more than once. The earlier [69 reflection modules](../reflection/lean/) are shared and excluded from the new totals.

## 轻量检查 · Recorded evidence and arithmetic

在仓库根目录用 Python 3.11 或更新版本运行。使用标准库，开启断言。无需联网，无需 Lean。默认命令包含前作的轻量复核。

Run from the repository root with Python 3.11 or newer and assertions enabled. Only the standard library is needed. The default run includes the earlier [reflection check](../reflection/verify.py).

```sh
python -I -S -B -X utf8 notes/span/replay.py
```

| 选项 · Option | 实际检查 · Work performed |
|---|---|
| `--records-only` | 读取清单、源码、依赖、日志、声明索引和 66 段摘录。Checks records, including the source and output digests, dependency order, declaration links and 66 excerpts. |
| 默认 · Default | 另复算反射、三次恒等式、标记位置、八份区间证书及反向对照、生成源码、1,640 个系数比较、三项仿射检查和端点例子。Also replays exact arithmetic and compares generated sources. |
| `--full` | 再运行[早期有限枚举](finite.md)，核对规范化候选清单的数量和摘要。Also repeats the historical finite searches and compares candidate counts and digests. |

**有限枚举的范围**　第一轮检查 $D\le36$ 的 27,386 个筛后候选，未限定轻位个数。第二轮检查四轻且 $D\le48$ 的 26,360 个筛后候选。两轮有重叠，不能相加。它们均未作为任意跨度定理的假设。

**Scope of the searches**　The first search covers 27,386 filtered candidates at $D\le36$ across counts. The second covers 26,360 candidates with four light labels at $D\le48$. These sets overlap. Neither search is needed to prove the unbounded-span results.

## 构建与发布检查 · Kernel builds and publication checks

原有 Lean 4.12.0 构建依次检查新模块。每个作业使用一个线程，按摘要复用依赖。公开记录列出的传递公理均在 `propext`、`Classical.choice`、`Quot.sound` 三项之内。发布时核对三个阶段的归档和源码，重放 Python 检查，对照历史公理输出，未重复运行 Lean。精确类型中的 `S` 是第一枚骰子的支撑，文字说明的 $S$ 是轻位跨度。概率解释使用独立性给出的卷积公式。

The historical Lean 4.12.0 builds ran serially with one thread, reusing previously checked objects by digest. Every recorded axiom set is a subset of `propext`, `Classical.choice` and `Quot.sound`. Publication checks compare the three archives against the recorded sources and outputs and repeat the arithmetic. They do not run a fresh kernel. In theorem signatures `S` denotes the entire first support. In the exposition $S$ denotes the span of its light labels. The probability interpretation uses the [convolution formula](../../proofs/equivalence.md) for independent variables.

[build.json](logs/build.json) records the baseline commit, toolchain, packages, module order, imports and digests. The `+` groups include supplementary proofs for each stage. The optional `log` field stores a log filename stem, byte offset, length, first line and original newline convention. The replay reconstructs the original bytes before hashing. Empty outputs use the empty digest. The grouped text files keep the original diagnostic messages. The excerpt files omit unrelated lines.

The manifest detects changes relative to this snapshot. A successful replay cannot by itself establish a Lean theorem. An independent build can check the proofs directly.

## 独立重编 · Independent Lean build

1. Use the pinned [Lean version](../../lean/lean-toolchain) and [Mathlib dependency lock](../../lean/lake-manifest.json). The historical builds used cached dependencies. Prepare the locked packages and their Lean search paths.
2. Create a clean output directory outside the source tree. Prepend it to `LEAN_PATH` while retaining the dependency paths. The source files in each proof directory are flat modules.
3. First use [the earlier module order](../reflection/logs/build.json) with [the reflection sources](../reflection/lean/). Then use `build_order` in [the current record](logs/build.json) with [these sources](lean/). From the corresponding source directory, compile one module at a time using `lean -j1 -o <output>/<Module>.olean <Module>.lean`. Stop on a failing exit code and capture standard output and diagnostics for each module.
4. Compare the complete types and transitive axiom sets. Allow for line endings, diagnostic paths and platform-dependent object bytes. The archived object digests identify the original builds. No supplied object file or external enumeration result is needed to check the proofs.
