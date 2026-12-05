# R13 复现入口

解开审查 ZIP，进入含 R13_REPORT.md 的目录。使用带标准库的 Python 3.12 运行

```powershell
python -X utf8 -B scripts/archive.py
```

该命令校验逐文件 SHA-256、14 个模块的成功记录、100 个声明的完整类型和传递公理。它重新生成三份卷积行源码与审计源码，按字节复算审核方的整数检查，并重放两个接触边界的独立检验。以上检查启动 0 个 Lean 进程。若要重建审查 ZIP，在同一目录运行 `python -X utf8 -B scripts/archive.py --pack`。ZIP 及其外层校验文件位于该目录。实际内核检查使用已有依赖缓存。[内核记录](LEAN_VERIFICATION.md)

## 从父提交恢复一次本地增量

在含 r11-r12 父提交的任意本地检出中，可执行以下命令。示例假定增量包在相邻 archives 目录。将分支检出到供审核使用的工作区。

```powershell
git rev-parse --verify '7a850d39eafe8217bc00bc6464f77d5b65de7800^{commit}'
git bundle verify ../archives/Green28-R13.bundle
git fetch --no-tags ../archives/Green28-R13.bundle refs/heads/codex/r13
git switch --detach FETCH_HEAD
git rev-parse HEAD^
python -X utf8 -B R13/scripts/archive.py
```

HEAD^ 应当等于上述 40 位父提交。ZIP、Git 文件对象及启用 Windows 自动换行后的实际检出均可与清单逐字节核对。源码按 MIT 授权，项目自有文稿和证据按 CC BY 4.0 授权。[许可与归属](LICENSE.md)

## 对新证明或具体疑点做最小内核检查

以下从含 R10 至 R13 源码与正式验证记录的本地 Git 检出根目录运行。准备固定的 Windows Lean 4.12.0、带已构建库的八个固定 Mathlib 依赖，以及和 R12 记录一致的历史项目对象。R10 对象目录含 Green28 子目录与 WideEnd.olean；R11 对象目录含 FifthWide.olean；R12 对象目录含 FifthCentral.olean、TouchingWindow.olean 及其依赖。将示例的工具和缓存变量替换为机器上的实际位置。共享入口必须使用项目规定的正式版本。

```powershell
$r13Guard = Join-Path $env:USERPROFILE 'Documents/Codex/Green28-tools/r10-8d817d4/lean_guard.py'
$r13Lean = '../toolkit/lean-4.12.0-windows/bin/lean.exe'
$r13Pkgs = '../toolkit/packages'
$r13Old = '../cache/r10/objects'
$r13Wide = '../cache/r11'
$r13Central = '../cache/r12/objects'
$r13Build = '../cache/r13'
python -X utf8 -B R13/scripts/check.py --r10 . --r11 R11 --r12 R12 --objects $r13Old --r11-objects $r13Wide --r12-objects $r13Central --lean $r13Lean --packages $r13Pkgs --guard $r13Guard --out $r13Build AuditR13
```

将最后的 AuditR13 换成 TwoDigits、OffsetOne、FifthLarge 或某个具体模块即可缩小检查。驱动只处理所请求的 R13 依赖闭包，有一致的源码、依赖、对象和成功日志时直接复用。旧项目对象始终只读。遇到名额占用、其他 Lean 作业或系统内存余量不足，遵从共享入口给出的停止信息。归档未带工具链、历史对象或编译缓存。从公网安装所有依赖不在本轮验证范围内。

若审核者需要根据自己的成功内核记录另行汇总测量值，可在独立副本中执行 `python -X utf8 -B R13/scripts/freeze.py --base-git . --build ../cache/r13`。它将重建该副本 logs 下的研究记录；新机器上的耗时和峰值会随运行环境变化。常规完整性复核使用本页第一条命令。
