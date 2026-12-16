# 复核 R36

## 不启动 Lean 的复现

在解压后的 `Green28-R36` 或 Git 检出的 `R36` 内运行。已实测 Windows、Python 3.12.14，标准库即可，无需联网。

```powershell
python -X utf8 -S -B scripts/archive.py --full
```

该命令检查锁定摘要、依赖边、编译记录、类型与公理输出、两份审计源码、负对照，重新生成 7,218,665 对组合的筛选结果，并核对矩阵迹和双端检查。它只读取资料，不会改写证据。预期 `23 Lean inputs, 86 queries, 496 historical objects. Full controls=True, Lean processes=0.` 去掉 `--full` 即只做轻量检查。`python -X utf8 -S -B scripts/tamper.py` 在内存改动载荷，所有改动均应被拒。单独运行 `newton.py` 或 `controls.py` 会重写各自的结果文件，日常复核用上面的只读命令。

如有原始 ZIP，先从外部以 `Get-FileHash -Algorithm SHA256 -LiteralPath .\Green28-R36-review.zip` 对照同名 `.sha256`，再展开到空目录。ZIP 不含自身、Git 历史、Lean 工具链和编译对象。用同一 Python 与 zlib 运行 `scripts/archive.py --pack --full` 可从干净载荷生成按路径排序和固定时间的复核 ZIP。不同压缩库可能给出不同压缩字节，请同时核对解压后文件。

## Git 增量

增量包需要父提交 `7a37c0aec37da4523547a7b81a4b0d3d77538961` 和它的历史。以下操作在包所在目录用新的临时仓库完成，把示例 `D:\local\R35.git` 替换为已有父提交的本地仓库。不会改动原库或连接远端。

```powershell
$bundle = (Resolve-Path -LiteralPath .\Green28-R36.bundle).Path
Get-FileHash -Algorithm SHA256 -LiteralPath $bundle
git clone --no-checkout --no-local D:\local\R35.git restored-r36
git -C restored-r36 cat-file -e '7a37c0aec37da4523547a7b81a4b0d3d77538961^{commit}'
git -C restored-r36 bundle verify $bundle
git -C restored-r36 fetch $bundle refs/heads/codex/r36:refs/heads/codex/r36
git -C restored-r36 rev-list --parents -1 codex/r36
git -C restored-r36 sparse-checkout set R36
git -C restored-r36 checkout --detach codex/r36
python -X utf8 -S -B restored-r36/R36/scripts/archive.py --full
```

恢复时以 `ARCHIVE.json` 和两个外部 SHA-256 文件对照父子提交、条目与包摘要。打包侧用 `scripts/candidate.py` 在隔离对象库中创建单父提交。随后用仅有父版本历史的临时库执行 `bundle verify` 和 `unbundle`，核查提交序列、变更路径、带自动换行的稀疏检出、工作区状态与逐字节重打包。此恢复测试不包含此前未发布的祖先包。

## 已审定对象与新增 Lean 输入

本轮以旧对象为只读缓存。`logs/verification.json` 列出了 496 个历史模块的来源、源码与对象 SHA-256，另有 Mathlib 和各依赖版本、Lean 二进制摘要。仅有 ZIP 时可以完整重放外部数学证据及归档检查。真正的 Lean 增量编译还需要锁定的 Windows 工具链和匹配的历史对象，未声称纯净公网安装测试。

本机使用 `%USERPROFILE%\Documents\Codex\Green28-tools\r17-adaptive\lean_guard.py` 全局守护入口。`scripts/lean_guard.py` 保存同摘要实现供检查。`scripts/check.py` 导入配置指向的守护文件并核对摘要，全机一个作业、一个工作线程。已通过的输入按摘要复用。出现占用或资源压力即停止。

需要检查变更新证明时，在**独立复核副本**的 `.build/site.json` 中按 [模板](scripts/site.example.json) 配置 `guard`、`lean`、`history`、`packages`、`library_overlay`、`object_roots`。模板中路径仅为示例，`history` 必须能读父提交，`object_roots` 按模块名定位相同摘要的 `.olean`。历史 R16 生成文件由父 Git 读取，源文件路径均在清单中。下面的第一条验证审计入口与源码中所列定理一致，第二条只在确需从空的本轮对象目录构建时使用。

```powershell
python -X utf8 -S -B scripts/audit.py
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditPrefix36
```

`AuditPrefix36` 经 `AuditR36`、`Prefix36` 导入本轮全部模块。`--rebuild` 不强制重编已有成功输入。对单个变更模块可省去该选项并指定模块名。复核副本的 `.build/run/AuditR36.txt`、`.build/run/AuditPrefix36.txt` 应分别与 [主输出](logs/audit.txt)、[追加输出](logs/prefix-audit.txt) 对照。编译耗时和内存取决于当时环境。原始冻结操作由 `freeze.py` 完成，依赖本轮保留的本机未脱敏失败输出。复核时不必重造失败记录，也不要在审定副本中覆盖日志。
