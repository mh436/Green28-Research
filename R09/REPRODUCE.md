# 从干净检出复核第四层

需要 Git、Python 3.11 或更高版本，以及 Lean 4.12.0。历史原始日志来自 Windows x64。下面的命令在 R08、R09 联合候选的仓库根目录执行。基线必须包含 `2d2b2e5cbd53312a44c588608fc52abb88e67502` 的 Git 对象。负责人可先按增量包随附的 `CANDIDATE.md` 恢复两个候选提交。[历史 R06 的依赖安装及离线重放说明](https://github.com/mh436/Green28-Research/blob/2d2b2e5cbd53312a44c588608fc52abb88e67502/REPRODUCE_R06.md) · [Lean 4.12.0](https://github.com/leanprover/lean4/releases/tag/v4.12.0)

## Lean 验收

把对应的 `lean` 可执行文件放在 PATH，或用 `--lean` 指定路径。如果同一检出的 `lean/.lake/packages` 已含固定版本源码和 Mathlib 编译对象，完整命令为

```powershell
python -X utf8 -B R09/scripts/build.py
```

从只有源码的仓库准备依赖时，先在根目录执行下列命令。Lake 使用已提交的 `lean/lake-manifest.json`。首次需要访问工具链与 Mathlib 缓存来源。本轮实际使用了锁定的本地缓存，首次从公网下载所有依赖尚待实测。

```powershell
Push-Location lean
lake exe cache get Mathlib/Algebra/Polynomial/Div.lean Mathlib/Algebra/Polynomial/Reverse.lean Mathlib/Data/Real/Basic.lean Mathlib/Order/Interval/Finset/Nat.lean Mathlib/Tactic/Linarith.lean
Pop-Location
python -X utf8 -B R09/scripts/build.py
```

也可以使用另一处准备好的依赖目录。下面假设工具链和依赖位于项目旁的 `toolkit`，其中 `lean-env/.lake/packages` 含八个已锁定的包。只需替换这两个路径即可。

```powershell
python -X utf8 -B R09/scripts/build.py --lean ../toolkit/lean/bin/lean.exe --lake-root ../toolkit/lean-env
```

单独审查 R09 ZIP 时，将 R08 与 R09 分别解压为同级 `Green28-R08`、`Green28-R09`，并在同一级准备一份 R06 的完整 Git 检出。以下从它们的父目录执行。

```powershell
git clone --branch r05-r06 https://github.com/mh436/Green28-Research.git Green28-base
python -X utf8 -B Green28-R09/scripts/build.py --baseline Green28-base --r08 Green28-R08 --lean toolkit/lean/bin/lean.exe --lake-root toolkit/lean-env
```

若还需从联合候选单独重放冻结的 R08 审计，可在候选根目录另取一份不含 R08 的 R06 基线，传给 R08 原始驱动。以下只读本地 Git 历史，两个工具路径与上例相同。

```powershell
git clone --local --no-checkout . ../Green28-r06-input
git -C ../Green28-r06-input switch --detach 2d2b2e5cbd53312a44c588608fc52abb88e67502
python -X utf8 -B R08/scripts/build.py --baseline ../Green28-r06-input --lean ../toolkit/lean/bin/lean.exe --lake-root ../toolkit/lean-env
```

验收默认建立全新的项目对象目录，输出 `Checked 44 modules.`，以及 `logs/audit.txt`、`logs/build.txt`、`logs/rebuild.json`。默认审计核对每条新增公开定理的传递公理并核对实际源码的版本。`--dev-cache` 仅供编辑证明时加速，完整验收用默认模式。Windows 原始记录可逐字节比较；其他系统的 Lean 版本标识和系统换行可能不同。[验收结果](LEAN_VERIFICATION.md)

## 支撑检查与 28 次证书

在联合检出根目录运行

```powershell
python -X utf8 -B R09/scripts/support_checks.py
python -X utf8 -B R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 28 --out R09/logs/external-degree28.json
```

支撑程序使用整数运算和精确分数，复查六处读数及小间距的二值支撑。R02 重放程序检查 SHA-256 为 `26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4` 的原始 ZIP 中相关证书的推导与代数排除。总次数至多 28 有 196 个因子次数对、294 个余型、147 个代数模板、59,691 次 RUP 添加。此步骤在 Lean 之外运行，`FairThrough 28` 仍显示在整块 Lean 定理的类型中。[证书等级与中央项](proofs/central.md)

若已在另一干净检出中各执行以上三项重放，运行 `python -X utf8 -B R09/scripts/compare_replay.py 路径/至/第二份/R09` 可对照七份 Lean 源码和五份结果的字节。两处应使用同一平台、依赖版本和原始文件换行。

## 本地审查包

在独立 R09 目录执行 `python -X utf8 -B scripts/package.py` 可根据当前冻结的材料生成 `Green28-R09-review.zip`、其 `.sha256` 和 `SHA256SUMS`。执行 `python -X utf8 -B scripts/package.py --verify` 会核查该目录下的现有 ZIP、摘要、条目集合及每个文件字节。首次接收包时先比对随包提供的外部 SHA-256，再展开并核对内部清单。联合 Git 增量包独立交付，只包含两笔新提交可达且公开基线所缺的对象。独立 R07 归档未进入这两笔提交。
