# R14 复现与本地审查

## 常规复核

解开 Green28-R14-review.zip，进入含 R14_REPORT.md 的目录，使用 Python 3.12 运行

```powershell
python -X utf8 -B scripts/archive.py
```

该命令检查逐文件 SHA-256、13 份成功构建记录、75 项类型和传递公理输出，并从归档源码重新生成审计入口。它随后用 Python 标准库重放任务书的四段卷积实验，要求输出文件与交接证据逐字节相同，还复算两个接触、一个空接触及最小 k 的边界读数。常规复核启动 0 个 Lean 进程。用 `python -X utf8 -B scripts/archive.py --pack` 可重新生成审查 ZIP 和同名 .sha256 文件。[完整内核记录](LEAN_VERIFICATION.md)

## 从 Git 增量包恢复

在独立审查用的本地克隆中操作。若检出中只有正式 r11-r12，下面一组命令可恢复已审的 R13 与本次 R14 两个提交。示例将增量包保存在相邻的 archives 目录。

```powershell
git rev-parse --verify '7a850d39eafe8217bc00bc6464f77d5b65de7800^{commit}'
git bundle verify ../archives/Green28-R13-R14.bundle
git fetch --no-tags ../archives/Green28-R13-R14.bundle refs/heads/codex/r14
git switch --detach FETCH_HEAD
git log -2 --format="%H %P"
python -X utf8 -B R14/scripts/archive.py
```

若该克隆已含 R13 候选 74f16b06741ab25d15101eda4cf519a6196d31ec，使用较小的 R14 单轮增量包即可。

```powershell
git bundle verify ../archives/Green28-R14.bundle
git fetch --no-tags ../archives/Green28-R14.bundle refs/heads/codex/r14
git switch --detach FETCH_HEAD
git rev-parse HEAD^
python -X utf8 -B R14/scripts/archive.py
```

HEAD^ 应为上述 R13 候选。两种恢复都从已有本地父对象开始。实际归档核验还在开启 Windows 自动换行的独立检出中比较了 Git 对象、落盘字节和审查 ZIP，并从 ZIP 内容重新打包。[许可与归属](LICENSE.md)

## 调用已验证的定理

项目 Lean 路径中可用 R14 对象时，以下写法只需原区块假设。

```lean
import FifthBlocks

open Polynomial Green28 in
example (V W : Poly) (k : Nat) (hk : 11 ≤ k)
    (dv : V.natDegree = 2*k-5) (dw : W.natDegree = 2*k-5)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1)
    (one : Fair V ∨ Fair W) (lo : Fair (cut V (·≤k))) (hi : Fair (down W (k-5))) :
    Fair (V + X^(3*k-10)*W) :=
  Green28R14.fifth_two_blocks_k V W k hk dv dw bv bw v0 w0 one lo hi
```

源文件 FifthEndpoints.lean 中的 at_eleven 给出参数 k=11 的内核验收。该实例的高窗为 X^11，常数系数为零。[最小参数实例](lean/FifthEndpoints.lean)

## 对具体新模块复验

以下从恢复后的含 R10 至 R14 源码和验证记录的 Git 检出根目录运行。在 Windows 上使用项目正式版共享入口、固定 Lean 4.12.0、八个固定依赖的已建库，以及与 R13 验收记录相符的历史项目对象。将工具与缓存示例路径替换为实际位置。R10 对象目录含 Green28 子目录和 WideEnd.olean；R11 目录含 FifthWide.olean；R12 目录含 FifthCentral.olean 及其依赖；R13 目录含 FifthLarge.olean、CrossingFamily.olean 及其依赖。

```powershell
$r14Guard = Join-Path $env:USERPROFILE 'Documents/Codex/Green28-tools/r10-8d817d4/lean_guard.py'
$r14Lean = '../toolkit/lean-4.12.0-windows/bin/lean.exe'
$r14Pkgs = '../toolkit/packages'
$r14Old = '../cache/r10/objects'
$r14Wide = '../cache/r11'
$r14Central = '../cache/r12/objects'
$r14Ends = '../cache/r13/objects'
$r14Build = '../cache/r14'
python -X utf8 -B R14/scripts/check.py --r10 . --r11 R11 --r12 R12 --r13 R13 --objects $r14Old --r11-objects $r14Wide --r12-objects $r14Central --r13-objects $r14Ends --lean $r14Lean --packages $r14Pkgs --guard $r14Guard --out $r14Build AuditR14
```

最后的模块名可换为 DigitRecovery、ContactShort、FifthBlocks 等。驱动只处理被指定的 R14 依赖闭包，一致的成功输入、对象和日志直接复用。共享入口统一控制一个作业、一个 Lean 工作线程及整树 8 GiB 上限，遇到其他作业或内存余量不足即停止。若要根据新产生的完整记录汇总测量值，在独立副本中运行 `python -X utf8 -B R14/scripts/freeze.py --base-git . --build ../cache/r14`，它会更新该副本的 logs。不同复核机器的时间和内存记录可有差异。工具链与缓存不随包分发，本轮使用已锁定的可用本地依赖。
