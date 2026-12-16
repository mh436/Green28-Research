# 复现 R31

以下命令在解压后的 `Green28-R31` 或检出的 `R31` 目录执行。实测为 Windows x86-64、CPython 3.12.14，检查程序只需标准库。保持断言开启，不要加 `-O`。除可选的重新枚举、重新编译和本地打包外，下面的检查不写项目输入，不联网。

## 一条命令复核已存证据

```powershell
python -X utf8 -S -B scripts/archive.py --full
```

预期输出为 `12 Lean inputs, 61 queries, 560 historical objects. Full controls=True, Lean processes=0.` 这一步核对项目依赖摘要链、类型与公理日志、失败记录、两套搜索的已存输出、实际支撑行及所有权重见证，并在内存重生成六个模块和行组索引进行逐字节比较。若目录中有外层 ZIP，还比对其校验文件和每项内容。**不启动 Lean，不重新遍历搜索树。** 对首次收到的包应先与发送方的 SHA-256 文件比对。

可分步检查。

```powershell
python -X utf8 -S -B evidence/reviewer/support_replay.py 19 20 21 22 23
python -X utf8 -S -B scripts/coverage.py
python -X utf8 -S -B scripts/proofdata.py
python -X utf8 -S -B scripts/tamper.py
```

第一项重放审核侧表格、代数证书和负对照。第二项逐组比对完整秩矩阵、两套单位标记及计数。第三项从实际单元格展开所有证书并列出 25 种行组。第四项只在内存破坏副本并检查十种拒绝原因。若更换 Python 次版本造成输出差异，先在实测版本核对，不要覆盖原证据。

审核侧输入目录保留交接时的字节，JSON 文件按原换行入库。`support_replay.py` 是该组数据的统一重放入口。不要直接用 `cone_audit.py` 的旧版命令行生成组清单，旧入口的默认范围更窄。`weighted_rows.py` 保留了历史搜索函数，其中发现新乘子用到的早期探索材料不在包内。复核已交付乘子、生成本轮全部行组及重新搜索本轮几何覆盖不依赖这些探索文件。不要在审查目录运行写入原始证书的选项。

## 可选的独立全覆盖重算

在新解压目录执行。下列第一条使用系统 Clang 或 GCC，也可用环境变量 `CC` 指定编译器。需要 32 位 int、64 位 long long 及编译器的 ctz 内建函数。

```powershell
python -X utf8 -S -B scripts/build.py
python -X utf8 -S -B scripts/coverage.py --run
```

本机采用锁定工具链附带的 Windows Clang 15.0.1 与 LLD。若使用同类离线目录，将上一组的第一条替换为下方命令，将示例路径改成含 bin 与 lib 的实际目录。这只编译 C。

```powershell
python -X utf8 -S -B scripts/build.py --windows-clang-home D:/local/Green28-Research/.tools/lean-4.12.0-windows
```

C 程序每次只接收 r、c、23，单线程按对串行。Python 驱动按输入和二进制摘要复用同目录 `.build/scan` 中的完整组记录。真正从零重算需使用没有该缓存的新解压目录。它核对 81 个大小对的全部 322 组，同预存表逐一比较，并要求所有确定性工作计数相同。时间和二进制哈希可随环境变化。不加 `--record`，保留原始实测。个别组可用 `.build/ranks.exe 4 8 23` 查看明文。T 行为项数、自由坐标数、左右单位位图及按行展开的秩矩阵，S 行为汇总，字段顺序见 [coverage.py](scripts/coverage.py)。失败、除法不整、超出坐标界或换基步数限额都会中止。

## Lean 的增量复核

日常复核使用首条命令。审计原始记录与范围见 [LEAN_VERIFICATION.md](LEAN_VERIFICATION.md)。以下用于确有新输入或证据冲突时，依赖已验收的 Windows 缓存。

1. 使本地 Git 可以读取父提交 `f02f56058e874ea177677ee5b08c7b0b42477468`。锁定 Lean 4.12.0、Mathlib 和配套依赖，版本见 [verification.json](logs/verification.json)。
2. 参照 [site.example.json](scripts/site.example.json) 在 `.build/site.json` 写入本机位置。`history` 是可读取父对象的仓库，`guard` 指向共享 R17 守护入口，`lean` 指向真实编译器。`packages` 下各包要能读取锁定 Git 修订。`library_overlay` 为已有依赖的构建目录，`object_roots` 依次指向历史项目对象根目录。`r27_generated`、`r28_generated` 给出相应轮次已核过摘要的生成源。
3. 仅用下面的受控入口。对单个更改模块可将最后一个参数替换成模块名并去掉 `--rebuild`。下例仅用于 R31 对象全空而确有需要的场合。已有成功输入按键复用，旧轮次不编译。

```powershell
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR31
```

守护入口使用全机同一把锁、一个工作线程和动态作业树上限。遇忙、余量不足、缺少旧对象、旧摘要冲突或相同失败输入时应停止查因。新审计输出在 `.build/run/AuditR31.txt`，可与 `logs/audit.txt` 比较。审查包不含历史二进制、编译器或依赖缓存。本轮验证使用已有缓存，没有测试从公网下载全部依赖。

## 本地 Git 与封包

增量 bundle 只有 `refs/heads/codex/r31`，要求已具备父提交和历史。在拥有该父对象的独立审查仓库中执行以下命令，第一条检查先决条件，第二条仅导入对象，其余两条读取并验证父关系。用实际文件路径替换示例。

```powershell
git bundle verify D:/review/Green28-R31.bundle
git bundle unbundle D:/review/Green28-R31.bundle
$candidate = ((git bundle list-heads D:/review/Green28-R31.bundle) -split ' ')[0]
git rev-list --parents -n 1 $candidate
```

在解压目录使用 `python -X utf8 -S -B scripts/archive.py --pack --full` 可按固定文件顺序和 ZIP 元数据生成审查包。原始交付在相同 Python 和压缩库环境中从增量恢复后逐字节再打包比对。不同压缩库应逐条比对文件内容。[candidate.py](scripts/candidate.py) 仅为维护者建立本地候选及临时恢复检验，不是复核所需命令。
