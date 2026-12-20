# 次数至多 24 的二值乘积 · Binary products through degree 24

[项目首页 · Project](../README.md) · [证明 · Proof](PROOFS.md) · [次数表 · Degree pairs](DEGREE_COVERAGE.md) · [最终类型与公理 · Types and axioms](logs/final-theorems.txt)

若一个二值多项式的总次数至多为 24，其任意首一、逐项非负实系数分解的两个因子均二值。常数项可以是零。由此，若两个常数项为 1 的 45 次二值块 $V,W$ 至少一个公平，则 $V+X^{66}W$ 公平，次数为 111。

For a binary polynomial of degree at most 24, both factors in any monic nonnegative real factorization are binary. The constant term may vanish. The [assembled statements](lean/Through24.lean) also apply this bound to a degree-111 pair of blocks, conditional on the fairness of one block. The [degree-23 step](lean/Through23.lean) is available separately.

## 历史构建与本次核对 · Evidence

R07 的历史记录为 Lean 4.12.0，承接 [R06](../R06/lean/Final.lean) 的 21 次证明。新增 34 个次数对、12,914 步 RUP 和 34 个代数余型。本版用原生成器和源文件摘要替代 45 份可重建文件。发布时重生成了全部 45 份，与历史源码逐字节相同，另核对了每组公理日志的摘要。未重新运行 Lean。

The [historical build record](logs/verification.json) covers 49 new compiled modules and the [155 audited public declarations](logs/r07-public-axioms.txt). The four final results list only `propext`, `Classical.choice` and `Quot.sound`. The publication check regenerates the proof sources, compares the [45 digests](generated.sha256) and checks the recorded statements and evidence. Kernel acceptance is from the historical run. The optional rebuild wrapper now uses one job, checks the old digests and keeps fresh logs inside the build directory.

## 复现 · Reproduction

在仓库根目录使用 Python 3.12 运行以下命令。临时目录中的生成文件会自动清除。

From the repository root, run the following standard-library command for a source and evidence check.

```text
python -I -B -S R07/replay.py
```

The generator reads the fixed [R02 certificate package](../R02/evidence/finite32-certificates.zip) and the public R06 scripts. For an optional clean kernel build on Windows x64, prepare the pinned Lean and Mathlib dependencies described in [the R06 instructions](../REPRODUCE_R06.md). Use a full local checkout of the original [R05/R06 revision](https://github.com/mh436/Green28-Research/tree/2d2b2e5cbd53312a44c588608fc52abb88e67502) as the input. The following commands create a separate checkout beside a full repository clone and start a full rebuild. Existing R07 checks do not require it.

```text
git clone --local --no-hardlinks . ../green28-r06-base
git -C ../green28-r06-base checkout --detach 2d2b2e5cbd53312a44c588608fc52abb88e67502
python -B R07/scripts/verify.py --release ../green28-r06-base --jobs 1
```

重编需要固定的 Windows 工具链和依赖。上面最后一条为可选的完整重建，耗时与资源需求远高于源码核对。公开版保留了 [RUP 对照表](logs/trace-inventory.json)和[每组核查摘要](logs/verification.json)。历史构建保留的细分日志在本版以摘要引用。

Original R07 archive SHA-256 `7fd6d25841cacb5562cdccb4ea96e12763e3ccfc6f1674e74ddfbd6f0d8388dd`. The [public manifest](SHA256SUMS) refers to this edited edition.
