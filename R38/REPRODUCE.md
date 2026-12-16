# R38 复核和恢复

## 默认检查，零 Lean 进程

进入解压后的 `Green28-R38` 或 Git 树的 `R38` 目录。以下使用 Python 3.11 以上的标准库。命令中的 `python` 指相应解释器。

```powershell
python -X utf8 -S -B scripts/archive.py --full
python -X utf8 -S -B scripts/tamper.py
```

第一条核对静态证明输入、摘要、依赖键、审计内容、资源限额、旧对象记录、负对照、两种单行枚举、较快的前缀检验与整系数内积实验。第二条在内存中逐项篡改数据，预期全部拒绝。它们不会重编 Lean，也不会声称重建了历史对象。若目录已经有同名审查 ZIP，还会核对每个条目。核对下载件时请先使用分发的 SHA-256 文件，避免先覆盖下载件。

```powershell
Get-FileHash -Algorithm SHA256 Green28-R38-review.zip
Get-FileHash -Algorithm SHA256 Green28-R38.bundle
Get-Content Green28-R38-review.zip.sha256
Get-Content Green28-R38.bundle.sha256
```

`scripts/rows.py`、`scripts/controls.py` 和 `scripts/inner_product.py` 可单独运行并输出数据。第二套较慢的前缀遍历在默认检查时只验证记录绑定。需要时用 `python -X utf8 -S -B scripts/replay_second.py 6 7 8` 复算指定组，省略数字可重放全部七组。`scripts/archive.py --pack --full` 会在本目录生成确定性审查包和校验文件。候选的 Git 恢复检验还会比较重打包字节。

## Git 增量

父提交固定为 `6be2d6ecfc73b4c2d934fa739a2df8fc007bf473`。增量包只含 `codex/r38` 一个新提交，需有该父对象及其已有历史。应在独立的、已有父提交的复核库中执行以下命令，把包路径换成实际值。不要切换有未保存改动的工作目录。

```powershell
git bundle verify ../Green28-R38.bundle
git fetch ../Green28-R38.bundle refs/heads/codex/r38:refs/heads/review-r38
git rev-list --parents -n 1 review-r38
git diff --check 6be2d6ecfc73b4c2d934fa739a2df8fc007bf473 review-r38
git diff --name-only 6be2d6ecfc73b4c2d934fa739a2df8fc007bf473 review-r38
```

送审生成入口为 `python -X utf8 -S -B scripts/candidate.py --parent-repo ../Green28-R37/.build/history.git`，依赖先生成的审查 ZIP。它在独立的 `.build/history.git` 中从父树创建候选，使用本地已有对象作只读来源。恢复时另建临时库，验证开始时不存在候选提交，验证包和单父关系，检出 `R38/`、逐文件比较、重新打包并运行负对照。顶层 `ARCHIVE.json` 写入提交、文件清单、包摘要和恢复结果。该文件与两个包及校验文件都在 Git 增量和 ZIP 之外，避免循环依赖。

## Lean 验证路径

惯例审核只做第一节。对象复用要求真实历史库、锁定 Lean 4.12.0 Windows 环境、[verification.json](logs/verification.json) 所列依赖及对象。包本身不含编译器、第三方库、项目对象、用户配置或工作目录。没有实测从零联网下载。

1. 用 `scripts/site.example.json` 创建仅本机使用的 `site.json`。相对路径相对于运行命令时的工作目录。`history` 指向能读取父树的库，`guard` 指向全机共享的 R17 自适应入口，`lean` 为锁定编译器，`packages` 为依赖检出目录。依赖的编译库如另有存放，通过 `library_overlay` 按顺序列出。随包的守护源码只用于摘要对照和依照项目规则部署同一入口。
2. `object_roots` 需能找到 13 个 R34 对象及 `Green28/CoefficientWindows.olean`、`Green28/Fairness.olean`、`Green28/RealWindows.olean`。锁定记录含实际源路径和对象哈希。若完全没有旧环境，先由项目维护方按原轮次的守护规则提供相同缓存。存在摘要冲突时应查明原因，不应静默绕过。
3. 仅有新证明或确切疑点时，在隔离副本中选最小模块，例如 `python -X utf8 -S -B scripts/check.py --config site.json Gram38`。检查器串行调用守护入口，验证源、锁文件、对象及审计，已有同摘要的成功输入会跳过。已记录失败的相同输入也不会盲目重试。全量复核本轮新增模块需显式运行下列命令，历史模块仍要求原摘要复用。

```powershell
python -X utf8 -S -B scripts/audit.py
python -X utf8 -S -B scripts/check.py --config site.json --rebuild General38
```

审计生成器在已有文件时只比较。成功后按顺序连接 `.build/run/AuditR38.txt`、`.build/run/Seal38.txt`、`.build/run/General38.txt` 的原始字节，与 `logs/audit.txt` 比较。`scripts/freeze.py` 用于研究侧保存同一次验证的原始记录，需具有该次私有工作目录中的原始诊断，不能用于从 ZIP 重建旧运行时长或内存数。`evidence/Rejected38.lean.txt` 是故意失败的独立输入，默认不编译。

## 入口选择

- 只看最强数学结论可读 [主证](proofs/main.md) 和 [Mixed38](lean/Mixed38.lean)。
- 固定目录的调用见 [All38](lean/All38.lean)，以及 [审计](logs/audit.txt) 中 `Green28R38.binary36` 与 `real_last_two`。
- 计数路线和双重枚举的边界见 [精确对照](proofs/controls.md)。
