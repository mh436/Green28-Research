# R11 复核入口

本轮使用 Python 3.12.14 和标准库。将审查 ZIP 解出，在其中的 Green28-R11 目录运行下列命令。默认检查源码与归档哈希、七项公理记录，并复算整数支撑和有理数实例，不启动 Lean。

```powershell
python -X utf8 -B scripts/archive.py
```

原 ZIP 的外部校验值在同名 .sha256 文件中。收到 ZIP 时可先用 Get-FileHash 计算完整文件的 SHA-256。ZIP 内的 SHA256SUMS 覆盖 14 项源文件、文稿、日志和许可。只想查看实例的具体系数时，可运行 `python -X utf8 -B scripts/examples.py`。重新封装使用 `python -X utf8 -B scripts/archive.py --pack`。[书面证明](proofs/fifth-wide.md) · [冻结的系数输出](logs/examples.json)

## 复用成功的构建记录

使用正式 r10 的完整源码检出，固定提交为 `8d817d49cc4ad10cba36a865d75c02235e2c10f8`。已有实际检出和成功记录即可。以下从其根目录执行归档核对，程序默认不启动编译器。

```powershell
python -X utf8 -B R10/scripts/replay.py
```

R11 需要的项目对象是已成功构建的 WideEnd.olean 及其传递依赖，共 34 个。在此前成功的 R10 检出中，选择 `R10/.build/clean-*/objects` 下对应的那个目录。源文件和已有对象的逐项摘要见本轮记录。工具链为 Lean 4.12.0，Mathlib 和其余上游包使用 R10 的固定版本和已有对象。[依赖清单](logs/verification.json) · [官方基线](https://github.com/mh436/Green28-Research/releases/tag/r10)

只有新增源码或存在具体证据疑点时，才需要对这个模块重新做内核检查。在以下示例中，当前目录为 R11，`../r10-base` 指上述正式检出，`../r10-objects` 是上述已有项目对象目录。将两个依赖路径和工具链路径替换为对应的实际目录。本机共享入口由数学猜想项目根目录 AGENTS.md 指定。

```powershell
$r11Guard = Join-Path $env:USERPROFILE 'Documents/Codex/Green28-tools/r10-8d817d4/lean_guard.py'
python -X utf8 -B scripts/check_lean.py --r10 ../r10-base --objects ../r10-objects --packages ../r10-base/lean/.lake/packages --guard $r11Guard --lean ../lean-4.12.0-windows/bin/lean.exe
```

程序先校验正式历史构建记录、34 个项目依赖的源文件与已有对象、上游 Git 版本及共享入口哈希，然后只将 FifthWide.lean 交给共享入口。产物写入本目录的 .build/check。访问同一 Windows 主机的研究与审核共用一个名额，单个工作线程，整棵验证进程树最多 8 GiB。若发现已有 Lean、锁被占或内存余量不足，程序结束本次尝试并保留诊断。缺少固定依赖或旧项目对象时，请使用已有成功构建的缓存。本轮实际验证基于上述缓存。[实际内核输出](logs/audit.txt) · [验证方法](LEAN_VERIFICATION.md)
