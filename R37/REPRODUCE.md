# R37 复核与恢复

## 1. 独立检查

以下命令在解压后的 `Green28-R37` 中运行。用 Git 恢复时对应仓库的 `R37`。使用 Python 3.12 标准库，无需联网，勿用 `-O` 关闭审核脚本中的断言。

```powershell
python -X utf8 -S -B scripts/archive.py --full
python -X utf8 -S -B scripts/tamper.py
python -X utf8 -S -B scripts/replay.py
python -X utf8 -S -B scripts/review.py
```

第一条是常规入口。校验摘要、依赖、作业记录、负对照、公理与全部离散证据，重建掩码、比较两组几何输出，重算全部权重证书，重新生成 10 个 Lean 文件及匹配索引到内存，并独立搜索 $4\times16$。它不启动 Lean，不重做两次长 C 搜索。去掉 `--full` 可只核归档和已经打印的模式匹配。第二条做变异测试。第三条给出 236 张旧表和 642 张新表的完整行核对统计。第四条在临时副本重放审核端验证器并比较 JSON。不要在 `external` 原件中运行会覆盖数据的脚本。

`evidence/inputs.json` 绑定证据、审计记录及外部文件。`logs/verification.json` 绑定 Lean 源码和对象。`evidence/first-read.json` 是收到材料后保留的首查。`--pack` 在当前目录重建 ZIP，固定成员名、时间及压缩设置。用相同 Python 与 zlib 可复核 ZIP 字节，不同压缩实现请比较成员内容。外部 SHA-256 文件是对应压缩包和 bundle 的校验值，不嵌入其自身。

## 2. 可选的独立计算

```powershell
python -X utf8 -S -B scripts/probe.py
python -X utf8 -S -B scripts/samples.py --windows-clang-home D:/local/lean-4.12.0-windows
```

第一条全量重做四行递归并与 `evidence/probe.json` 比较，会花数分钟以上。第二条在 `.build` 编译两个 C 源码并核对各四组，记录保存至 `.build/samples-replayed.json`。Windows 参数指带 Clang、MinGW 库和 LLD 的工具链目录。其他系统可省略该参数使用 PATH 中的 Clang。此处只用 C 编译器。

下面这条是单进程顺序驱动的两套完整 C 重算，约 81 亿次节点访问，常规审核不需要。程序在临时副本排除旧的两组搜索输出后编译重算，比较所有输出行及最终表。在不同平台会忽略换行、时间、可执行文件摘要等机器差异。Windows 同样指定 Clang 目录，其他系统可省略。保留 `short25`，重验给出的恒等式，无需求解新乘子。

```powershell
python -X utf8 -S -B scripts/review.py --enumerate --windows-clang-home D:/local/lean-4.12.0-windows
```

旧 20–23 项的复核读取 `evidence/R31-scan.json`，与 `prior20.json` 至 `prior23.json` 和 R31 的模式编号逐项对接。其完整重算入口见父提交的 `R31/REPRODUCE.md`。本包中 `external/ranks31.c` 用于绑定旧源文件。19 项以下及 19 项直接依赖 R33。

## 3. 复核 Git 增量

在含父提交 `e6c4f3cca4904572daebb98c7c8508a3453ab79f` 的独立审查库中运行，`$bundle` 取交付件的绝对路径。`unbundle` 只导入对象，不修改分支。`bundle list-heads` 给出候选号和 `refs/heads/codex/r37`，应与 `ARCHIVE.json` 一致。

```powershell
git bundle verify $bundle
git bundle list-heads $bundle
git bundle unbundle $bundle
$head = ((git bundle list-heads $bundle) -split ' ')[0]
git rev-list --parents -n 1 $head
git diff-tree --no-commit-id --name-only -r "$head^" $head
```

唯一增量为 `R37/`。可在独立空检出中按该提交恢复后运行第 1 节。制作端 `scripts/candidate.py` 从审查包内容构造单父提交、增量包，并从只含父历史的临时库验证恢复，核对全部文件和重新打包结果。审核不必重新生成提交。原始外部记录按 `.gitattributes` 保留字节，其他文本按 LF。

## 4. 仅在需要验证新输入时使用 Lean

本机既有记录优先，勿并行或强制重验成功输入。本地归档中没有工具链、缓存、机器配置或凭证。需要独立复编时先准备父库、[固定依赖](logs/verification.json)、历史生成输入和对应的成功对象，依据 `scripts/site.example.json` 在 `.build/site.json` 配置路径。`history` 能读取父树，`packages` 含锁定的 Mathlib 与包检出，`library_overlay` 是同一锁定版本的库目录。`object_roots` 包含历史 `.olean`。R27、R28、R33 的生成目录按各轮记录恢复。`guard` 指向全机共用的 R17 自适应入口。Windows 共享锁和守护摘要必须一致。没有旧对象时先按历史交付说明准备它们，不能将仅解压本包说成完整依赖环境。

```powershell
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR37
```

这条命令仅供需要从空 R37 对象目录重建的独立环境。仍逐模块检查缓存。复编后将 `.build/run/AuditR37.txt` 和 `logs/audit.txt` 按字节比对。开发单个变更时去掉 `--rebuild` 并选最小目标。守护器拒绝启动或触发资源保护时停止，不循环重试。不要在审计原件中执行 `freeze.py`，它用于生成新构建日志，会改变冻结记录。本轮只在已有锁定依赖及缓存上验证，没有测试从零联网获取所有历史工具。
