# R33 复现入口

在解压后的 `Green28-R33` 或检出的 `R33` 目录中运行。先在外层目录把收到的 ZIP、bundle 各自的 SHA-256 与随附校验文件比较。以下轻量检查在 Windows x86-64 和 CPython 3.12.14 上使用，无需网络、求解器或 Python 第三方包。保留断言，不使用 `-O`。

## 一条命令检查送审包

```powershell
python -X utf8 -S -B scripts/archive.py --full
```

这将逐组核对原始子句、整数线性见证、消解步骤与引用，重放 16 张旧表和 106 个脚本负对照，检查边界构造，重新生成 30 份 Lean 证明源码并与编译记录逐项比对。整套过程还检查主文件、历史依赖记录、类型及公理输出、峰值、失败记录和归档清单。在 `.build` 下逐组使用临时目录。末行预期为

```text
35 Lean inputs, 52 queries, 571 historical objects. Full controls=True, Lean processes=0.
```

去掉 `--full` 只做快速摘要检查。两条命令都不启动 Lean。它们不能代替首次内核检查。外层 ZIP 如果存在，也会与目录逐文件比较。自制的空目录解压后不一定有外层 ZIP，此时以先前核对的外层摘要为准。

## 可选分步核对

```powershell
python -X utf8 -S -B scripts/controls.py
python -X utf8 -S -B scripts/boundaries.py
python -X utf8 -S -B scripts/generate.py 04-13
```

最后一项写出最小组 `generated/Case04x13K19.lean`。省去 `04-13` 则写出全部源码并核对 [清单](logs/generated.json)。这需要约 221 MB 空间。生成用到的原始压缩证书已经入包。将父仓库路径替换成实际位置，可以另外核对 R31 的原始表格及 R16、R27、R28、R29、R31 的已有记录。

```powershell
python -X utf8 -S -B scripts/history.py D:/local/Green28-R32/.build/history.git
```

固定父对象为 `08bfd23b71c01549706d46e2b18de21951db9d5d`。所用历史源码由该 Git 树读取。对父树中的生成模块，根据轮次分别从 R27 和 R28 的生成目录读取，源与对象都按记录校验。若相应目录缺失，可在独立的父版本检出中，进入 R27 目录运行第一行，进入 R28 目录运行第二行。

```powershell
python -X utf8 -S -B scripts/combine.py 04-07 04-08 04-09 04-10 04-11 04-12
python -X utf8 -S -B scripts/generate.py
```

## 内核验证的条件与命令

本轮使用 Windows、Lean 4.12.0、锁定的 Mathlib 和项目对象缓存。ZIP 和增量 bundle 均不含工具链、编译对象或私人配置。从空机器联网下载全部工具链及重建历史没有在本轮试验。只检查既有成功输入时用上面的离线命令。

若要在另一处核验新增模块，准备已核对摘要的父历史对象，按 [示例](scripts/site.example.json) 设置私有 `.build/site.json`。`history` 指向含固定父提交的 Git 库，`object_roots` 指向历史对象根，`r27_generated`、`r28_generated` 指向上文的源码目录，`packages`、`library_overlay` 指向已有锁定包和构建库，`lean` 指向真实编译器。`guard` 使用全机共享的 R17 自适应入口，摘要为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。随包保留同摘要副本供核对。工具链和所有包版本见 [verification.json](logs/verification.json)。

在 R33 目录，只有新的核验环境需要完整建立本轮对象。第二行会从审计模块按依赖次序编译，按键跳过已有成功输入。

```powershell
python -X utf8 -S -B scripts/generate.py
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR33
```

只检查有变化的模块时用实际目标名替代 `AuditR33`，不加 `--rebuild`，例如 `Case04x13K19`。本机验证和审核共用一把全机锁，每次一个作业、一个工作线程。上限与预留由守护入口根据可用物理内存和可提交余量确定。如果有其他 Lean 进程、系统压力或超限，先保留记录并停止。不要绕过守护入口或自动重试。完整验证所需的对象缓存为数 GB。

审计成功后将 `.build/run/AuditR33.txt` 与 [日志](logs/audit.txt) 比对。`scripts/freeze.py` 是研究方归档本机原始输出、历史及诊断的入口，复核者无需用新时间覆盖原日志。已验收的内核负对照是 [Rejected33.lean.txt](evidence/Rejected33.lean.txt)。它只作为证据保存，不在正常模块依赖图里。脚本会拒绝再次提交相同的已失败输入。

## 可选求解器搜索

原始发现由同一进程依次生成 18 份输入，见 [discovery.json](evidence/discovery.json)。采用 Z3、PySAT 及 Lean 发行版附带的 CaDiCaL。`scripts/find.py` 仅作方法记录，可在具有 `Green28-Research/.tools` 和历史 R27 数据的同级布局上搜索，例如 `python -X utf8 -S -B scripts/find.py 4,13`，写入 `.build/discovery`。新的搜索可能得到不同的不可满足核心。验证本次结果不需要调用它。不要把外部求解器状态当成内核结论。

## 本地增量恢复

旧提交须已在独立的审查库中。把示例路径改成实际 bundle。此处只在审查副本导入对象。

```powershell
git bundle verify D:/review/Green28-R33.bundle
git bundle unbundle D:/review/Green28-R33.bundle
$candidate = ((git bundle list-heads D:/review/Green28-R33.bundle) -split ' ')[0]
git rev-list --parents -n 1 $candidate
git diff-tree --no-commit-id --name-only -r "$candidate^" $candidate
```

应只有上述一个父提交，全部变更位于 `R33/`。在恢复的 R33 目录执行 `python -X utf8 -S -B scripts/archive.py --pack --full` 可重建同字节审查 ZIP。候选提交号、包摘要、回读数量和重打包状态保存在外层 `ARCHIVE.json`。这些外层文件不参与自身散列。
