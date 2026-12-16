# R35 复核与复现

从审查 ZIP 解出的 `Green28-R35` 或增量提交的 `R35` 目录执行。常规复核使用现成记录，命令只用 Python 标准库，本机版本为 CPython 3.12.14。

## 轻量复核

```powershell
python -X utf8 -S -B scripts/archive.py --full
python -X utf8 -S -B scripts/tamper.py
```

第一条的预期输出为 `23 Lean inputs, 97 queries, 479 historical objects. Full controls=True, Lean processes=0.` 它核对父版本绑定、历史摘要清单、源码依赖键、审计源重生成、完整类型与公理日志、守护资源及诊断，并重做精确对照。若同目录带 ZIP 和校验文件也会逐项比对。第二条在内存里改动数据，要求 14 种篡改都被拒绝。结果可与 [tamper.json](evidence/tamper.json) 对照。以上均不编译 Lean。若只复算精确样例，`python -X utf8 -S -B scripts/controls.py` 会重写确定性的 `evidence/controls.json`。

## 校验、恢复

在附件目录中检查两个外层散列。`ARCHIVE.json` 由打包后生成，记录提交号、文件数及回读结果，和两个散列文件一样在 ZIP 外。

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath Green28-R35-review.zip,Green28-R35.bundle
Get-Content Green28-R35-review.zip.sha256,Green28-R35.bundle.sha256
```

Git 增量包需要提交 `889192c6b29604d85442a7200ea2fb1c3c22f341` 和它的历史。只在已有该父版本的独立审查库执行，保留原始父库只读。`$bundle` 在 PowerShell 中设置为附件的绝对路径。

```powershell
git cat-file -e '889192c6b29604d85442a7200ea2fb1c3c22f341^{commit}'
git bundle verify $bundle
git bundle list-heads $bundle
git bundle unbundle $bundle
```

用 `list-heads` 所列 `refs/heads/codex/r35` 的对象号核对 `ARCHIVE.json`。检查其父提交、变更路径和 `R35` 目录即可。审查 ZIP 自含 R35 材料，Git 增量用于恢复带历史的树。两者都不含编译器、缓存、个人设置或旧轮次全量快照。

## 有新输入或证据冲突时的最小 Lean 验证

使用 [site.example.json](scripts/site.example.json) 在本地建立 `.build/site.json`。将路径换成实际的只读 Git 历史、旧轮次对象根和依赖缓存。`history` 须能访问父提交中的 R32、R34 验收日志和历史源文件。`object_roots` 按模块相对路径查找已有 `.olean`。实际依赖的全部 479 个旧项目模块均可在父树中找到源码，包含 R16 的六个已入库生成文件。`library_overlay` 是当时使用的 Mathlib 等包的已编译库路径，`packages` 用于核对锁定的 Git 修订。编译器和包的固定摘要见 [verification.json](logs/verification.json)。

本机 `guard` 使用共享的 `%USERPROFILE%\Documents\Codex\Green28-tools\r17-adaptive\lean_guard.py`，核对 SHA-256 后才会运行。附带 [lean_guard.py](scripts/lean_guard.py) 为该版本副本。全机仅一个受控作业、一个工作线程。若已有 Lean 或系统压力触发停止，保留日志，先分析原因。仅有 Git 和 ZIP 时不能凭空恢复固定的历史编译缓存，此次未从公网重新获取或编译全部依赖。

若已有成功输入，先执行轻量复核。确需测试变更时将模块名换为最小受影响目标。例如首个独立模块为

```powershell
python -X utf8 -S -B scripts/check.py --config .build/site.json Ends35
```

只有需要在独立目录从空 R35 对象重新编译整轮时才显式运行

```powershell
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR35
```

该操作仍须有匹配的历史缓存。可用 `Get-FileHash -LiteralPath .build/run/AuditR35.txt,logs/audit.txt` 核对完整输出。运行耗时和内存随机器变化。原失败日志的本机绝对路径已脱敏，`freeze.py` 是研究机上封存实测记录的工具，不能用新一轮数据覆盖原始审计。故意错误的 `Rejected35` 已独立验证并归档，常规检查无需重复。

## 重新打包

在内容完全一致的 R35 目录执行 `python -X utf8 -S -B scripts/archive.py --pack --full` 可重建确定性 ZIP。本机的 `scripts/candidate.py --parent-repo <父库>` 工具使用独立对象库创建一次提交，并在临时库校验增量包、逐文件还原和重新打包。它只用于制作本地候选。已有提交应按上面的 `bundle` 方法恢复，重新创建提交会受 Git 时间戳影响。
