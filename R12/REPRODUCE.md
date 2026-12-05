# R12 复现入口

本轮实际使用 Python 3.12.14 标准库和 Windows 上固定的 Lean 4.12.0。解开审查 ZIP 后，在 Green28-R12 目录运行

```powershell
python -X utf8 -B scripts/archive.py
```

此命令校验逐文件摘要、最终 Lean 源码与成功记录、106 项公理输出，再重新生成八份有限证明和审计源码。随后重放审核方的原始步长 6、11 检查及研究方的独立行坐标枚举，比较全部 90 行和 16 个成功支撑。整个入口启动 0 个 Lean 进程。ZIP 自身的摘要在同名 .sha256 文件中。需要重新打包时，使用 `python -X utf8 -B scripts/archive.py --pack`。[主报告](R12_REPORT.md) · [实际输出](logs/audit.txt)

## 本地 Git 历史

本轮直接父提交是 R11 的 `0e05986a92662cea601f53745d5dc094d9b57972`。以下命令在一个供审核的本地检出根目录运行。在该检出已含 R11 时，直接执行第二组。若只含正式 r10 的 `8d817d49cc4ad10cba36a865d75c02235e2c10f8`，先从已审核的 R11 增量包恢复父提交。路径示例中的 `../archives` 指两个本地包的存放目录。

```powershell
git bundle verify ../archives/Green28-R11.bundle
git fetch --no-tags ../archives/Green28-R11.bundle refs/heads/codex/r11
git switch --detach FETCH_HEAD
```

```powershell
git bundle verify ../archives/Green28-R12.bundle
git fetch --no-tags ../archives/Green28-R12.bundle refs/heads/codex/r12
git switch --detach FETCH_HEAD
python -X utf8 -B R12/scripts/archive.py
```

R12/.gitattributes 为两份带 CRLF 的原始审查 JSON 保留字节。项目代码和 Lean 源码沿用 MIT，项目自有文稿、证书及说明沿用 CC BY 4.0。[授权与归属](LICENSE.md)

## 有新源码或具体疑点时的最小核验

使用已有成功构建的 Windows 项目对象与固定依赖。示例从包含 R10、R11、R12 的候选检出根目录运行。该检出提供历史源文件、记录和共享入口。把下列变量换成实际位置。R10 对象目录含 BandPacking.olean 和 WideEnd.olean，R11 对象目录含经审核的 FifthWide.olean。

```powershell
$r12Guard = Join-Path $env:USERPROFILE 'Documents/Codex/Green28-tools/r10-8d817d4/lean_guard.py'
$r12Lean = '../toolkit/lean-4.12.0-windows/bin/lean.exe'
$r12Pkgs = '../toolkit/packages'
$r12OldObjects = '../cache/r10/objects'
$r12WideObjects = '../cache/r11'
python -X utf8 -B R12/scripts/check.py --r10 . --r11 R11 --objects $r12OldObjects --r11-objects $r12WideObjects --packages $r12Pkgs --guard $r12Guard --lean $r12Lean AuditR12
```

最后的 AuditR12 可换成一个具体模块，例如 ShortCheck 或 TouchingWindow。驱动只处理指定模块的 R12 依赖闭包，已有成功输入、对象和输出均匹配时会跳过。旧轮次项目对象只读。每个新编译调用都在主机共用的官方名额内串行执行，一个工作线程，整棵作业树最多 8 GiB。锁忙、已有其他 Lean 或内存余量不足时，本次验证退出并记录原因。结果写入 R12/.build，可通过 --out 指定已有的 R12 对象与记录目录。首次从公网安装整套工具链不属于这次复现。具体材料、测量方式和历史核验范围见验收记录。[Lean 验收](LEAN_VERIFICATION.md)
