# R32 复核与复现

命令从审查 ZIP 解压后的 `Green28-R32` 或增量检出的 `R32` 目录执行。本机使用 Windows x86-64 与 CPython 3.12.14。轻量检查只依赖 Python 标准库，无需联网。

## 一条命令检查交付件

```powershell
python -X utf8 -S -B scripts/archive.py --full
```

预期输出为 `13 Lean inputs, 66 queries, 473 historical objects. Full controls=True, Lean processes=0.` 这会检查 R31 父版本、R30 与 R21 的依赖记录绑定、新模块内容和依赖键、审计源重生成、日志及守护限额，重做整数对照。若目录下还有 ZIP 和对应 SHA-256 文件，将一起核对。日志复核不启动 Lean，不等于新编译。

```powershell
python -X utf8 -S -B scripts/controls.py
python -X utf8 -S -B scripts/tamper.py
```

第一条输出可与 [controls.json](evidence/controls.json) 按 JSON 对象比较。第二条破坏内存中的副本，要求十项篡改均被拒绝。包括更换父提交、维数、历史对象、限额、传递公理、算术结果、初检记录、测试源、第三掩码指数和把不同取值数换成位置数。两条都不修改原件。

## 需要核对新输入时的 Lean 入口

本机成功对象优先按摘要复用。若只做独立审查，先对照 [verification.json](logs/verification.json) 及 [audit.txt](logs/audit.txt)。本项目既有约定要求单作业、单线程、共享自适应守护，不允许另起直接 Lean 进程。出现内存压力、已有 Lean 或旧摘要不匹配时停止查因。

1. 配置包含唯一父提交 `88eb168e25b0fdfc7b2ce36dac4ff04649bbb645` 的只读历史 Git 仓库，以及成功记录对应的 Lean 4.12.0 编译器、Mathlib、依赖缓存和历史项目对象。旧版本可使用父提交所在仓库中的源文件。
2. 参考 [site.example.json](scripts/site.example.json)，在 `.build/site.json` 填入实际位置。`history` 指向父仓库，`guard` 指向全机共享的 R17 守护程序，`lean` 指向工具链实际二进制。`packages` 中各依赖须有锁定 Git 修订，`library_overlay` 指定附加库目录，`object_roots` 列出历史项目对象根目录。`r27_generated` 与 `r28_generated` 是兼容配置，实际闭包中这两轮不需要另备生成源。本轮六份历史生成源均来自父提交中的 R16/generated。每个历史项目对象及对应源码都要符合原始摘要。
3. 针对更改运行最小目标，例如 `python -X utf8 -S -B scripts/check.py --config .build/site.json Rigidity32`。确需从空 R32 对象目录核对完整新输入时，显式执行以下命令。

```powershell
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR32
```

该命令保留有效的历史对象，成功的同输入按键复用。新审计文本写到 `.build/run/AuditR32.txt`。对照归档时保留原日志，查看编译器规范化文本及其 SHA-256。包中不含编译器、全量依赖、私有路径或历史对象。没有测试从公网冷安装依赖。审计入口重建不需要外部作者的仓库或任何云端服务。

## 增量与恢复

审查 ZIP 可单独做轻量核对。Git bundle 需要父提交及其历史。在具备父对象的独立审查仓库使用实际路径替换下方示例。

```powershell
$bundle = 'D:/review/Green28-R32.bundle'
git bundle verify $bundle
git bundle unbundle $bundle
$candidate = ((git bundle list-heads $bundle) -split ' ')[0]
git rev-list --parents -n 1 $candidate
git diff --name-only 88eb168e25b0fdfc7b2ce36dac4ff04649bbb645 $candidate
```

恢复只需导入一个新提交，全部新增文件在 `R32/`。外层文件可用 `Get-FileHash -Algorithm SHA256 -LiteralPath $bundle` 等命令对照随附的摘要。维护者在干净恢复副本执行 `python -X utf8 -S -B scripts/archive.py --pack --full` 可生成固定元数据的审查 ZIP。相同 Python 和压缩库环境下应逐字节一致，其他压缩库可逐个比对条目。建立提交所用的 [candidate.py](scripts/candidate.py) 不是轻量复核步骤。
