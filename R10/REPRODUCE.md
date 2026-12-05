# 从正式 R09 基线重建 R10

使用完整的 Git 检出、Python 3.11 或以上版本，以及 Lean 4.12.0。固定源码为 `r08-r09` 的 `9f37875d6e275b5a5dd970e5be64353942170b23`，Mathlib 为 `809c3fb3b5c8f5d7dace56e200b426187516535a`。Python 只用标准库。独立 ZIP 和联合检出使用相同的入口。[正式基线](https://github.com/mh436/Green28-Research/releases/tag/r08-r09)

## 日常审核

从发布版根目录执行下列命令。它用 Python 核对归档逐文件摘要以及 81 项既有公理查询，启动的 Lean 进程数为零。接收发布包时，先与 GitHub 发布页提供的 SHA-256 比对。

```powershell
python -X utf8 -B R10/scripts/replay.py
```

## 有明确复验需要时从空对象目录重建

使用固定依赖时，显式加 `--rebuild`。若工具和依赖已在默认位置，命令为 `python -X utf8 -B R10/scripts/replay.py --rebuild`。也可给出可搬移的工具和缓存位置。以下 `toolkit/packages` 内的八个包各保留自己的 Git 检出，上游编译对象位于相应包的 `.lake/build/lib` 中。

```powershell
python -X utf8 -B R10/scripts/replay.py --rebuild --baseline . --lean ../toolkit/lean/bin/lean.exe --packages ../toolkit/packages
```

编译入口每次只启动一个编译进程，设置一个 Lean 工作线程。Windows 上使用跨目录、跨会话的互斥锁。若已有其他验证持锁或已有 Lean 进程，入口会退出。若编译中检测到另一个 Lean 进程，入口会停止自己的子进程。Windows 为整次验证设置总提交内存硬上限，最多 8 GiB，并预留物理内存与系统可提交余量，各为 8 GiB 和物理内存四分之一中的较小值。可用资源不足时退出。其他检出可通过同一 `scripts/lean_guard.py` 串行运行单次编译。独立启动的编辑器与 Lake 不会自动取得这个锁。

重编在 `R10/.build` 下创建新的空项目对象目录。驱动从固定 R02 ZIP、公开 R06 生成器和审查见证生成 28 份 Lean 源码，逐字节比对，然后编译项目依赖、运行公理审计、错误见证对照和零首位高窗调用例。已有记录来自证明提交 `448300c` 的干净重编。[依赖、模块和结果](logs/verification.json) · [原始构建输出](logs/build.txt)

## 从单独的审查 ZIP 开始

在一个新目录并列放置解出的 `Green28-R10`、Git 基线和工具。以下示例从该父目录运行。

```powershell
git clone --branch r08-r09 https://github.com/mh436/Green28-Research.git Green28-base
git -C Green28-base rev-parse HEAD
python -X utf8 -B Green28-R10/scripts/replay.py --rebuild --baseline Green28-base --lean toolkit/lean/bin/lean.exe --packages toolkit/packages
```

没有依赖缓存时，可安装对应平台的官方工具链，再从基线 `lean` 目录准备依赖。将下列步骤用于有网络的环境；本轮实测基于 Windows x64 已锁定的依赖缓存，首次从公网获取全部依赖仍待单独测试。

```powershell
Push-Location Green28-base/lean
lake exe cache get Mathlib/Algebra/Polynomial/Div.lean Mathlib/Algebra/Polynomial/Reverse.lean Mathlib/Data/Real/Basic.lean Mathlib/Order/Interval/Finset/Nat.lean Mathlib/Tactic/Linarith.lean
lake build batteries/+Batteries.Tactic.OpenPrivate:olean
Pop-Location
python -X utf8 -B Green28-R10/scripts/replay.py --rebuild --baseline Green28-base --lean toolkit/lean/bin/lean.exe --packages Green28-base/lean/.lake/packages
```

需要 `Batteries.Tactic.OpenPrivate` 的上游对象，其源版本由同一份 Lake 清单固定。它仅用于引用已经编译并可重建的 R04、R09 辅助引理。完整项目对象从源码生成。其他平台的 Lean 版本标识和错误信息格式可能与 Windows 原始日志不同。[官方工具链](https://github.com/leanprover/lean4/releases/tag/v4.12.0)

## 证书与打包

只转写先导次数对时，从候选仓库根目录运行 `python -X utf8 -B R10/scripts/generate.py --baseline . --pair 7 21 --out R10/.build/pilot-source`。这一步输出源码，完整内核验收使用上面的 `replay.py`。R02 原证书 SHA-256 为 `26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4`。它已在固定 Git 历史中。[逐组覆盖表](DEGREE_COVERAGE.md)

从 R10 目录运行 `python -X utf8 -B scripts/package.py` 可生成确定性的 `Green28-R10-review.zip`、外部 SHA-256 文件及逐文件 `SHA256SUMS`。运行 `python -X utf8 -B scripts/package.py --verify` 验证本目录下实际交付包与展开材料的字节。首次接收时，请先将外部 ZIP 摘要与交接记录比对。复核可在展开副本内进行。[证据与公理说明](LEAN_VERIFICATION.md)
