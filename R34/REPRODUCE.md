# R34 复现

## 常规离线审查

在解压后的 `Green28-R34` 或从提交恢复的 `R34` 目录运行。需要 Python 3.11 或更新版，使用标准库。

```powershell
python -X utf8 -S -B scripts/archive.py --full
```

此命令检查目录输入、模块依赖键、源码与记录摘要、审计指令及公理输出、资源记录和失败日志，并重算精确对照。若旁边有 ZIP，还要按校验文件逐字节核对。此命令不会启动 Lean，不声称在没有编译器时重新检查了证明项。单独复算可用

```powershell
python -X utf8 -S -B scripts/screen.py
python -X utf8 -S -B scripts/rows.py
python -X utf8 -S -B scripts/controls.py
```

`screen.py` 只读 `evidence/remaining36.json`，检查计算是否与 `initial.json` 一致。`rows.py` 重建并比对注册表。`controls.py` 另检验根隔离、单位项限制和真实截断乘积。无需原交接文件。若已另存[原目录](https://github.com/twinheterodox/combinatorics-and-probability/blob/81024633499930c595247cfcb014a3b8c15e343a/letac-dice-and-representations/lean/LetacRolls/Catalog.lean)的原始字节，加 `--catalog D:/path/Catalog.lean` 可核对 Git blob、SHA-256 与逐表内容。外部原文不随包分发。

## 恢复增量

`Green28-R34-review.zip` 解压即有本轮所有提交文件。`Green28-R34.bundle` 另需包含父提交 `2e17a96114e4a5dc460c5013649aa37e2fada34a` 的历史库。下面的示例从附件所在目录开始，在新的审查目录中恢复，替换父库路径。

```powershell
Get-FileHash -Algorithm SHA256 Green28-R34-review.zip,Green28-R34.bundle
Get-Content Green28-R34-review.zip.sha256,Green28-R34.bundle.sha256
$bundle = (Resolve-Path Green28-R34.bundle).Path
git clone --no-checkout --branch codex/r33 D:/local/Green28-R33/.build/history.git review34
git -C review34 bundle verify "$bundle"
git -C review34 fetch "$bundle" refs/heads/codex/r34:refs/heads/codex/r34
git -C review34 switch codex/r34
git -C review34 rev-parse HEAD HEAD^
python -X utf8 -S -B review34/R34/scripts/archive.py --full
```

先确认两份摘要与文件名均一致。最后两个 Git 对象名分别应为外部 `ARCHIVE.json` 的 `candidate` 与 `parent`。ZIP、增量包、它们的校验文件和外部清单不递归写入自身。新工作目录中用 `python -X utf8 -S -B scripts/archive.py --pack --full` 可重建 ZIP。不同 Python 或压缩库版本可能改变压缩字节，请同时核对解包内容。

## 有新疑点时的最小 Lean 验证

研究机按根目录共享规则复用既有成功记录。无需为例行验收重编。构建需 Windows、[已锁定版本](logs/verification.json)的 Lean 4.12.0、已构建 Mathlib 与包、可读父提交、三个历史对象和共享守护入口。包内 `scripts/lean_guard.py` 为散列相同的参考副本。按机器规定使用统一入口，不自行启动额外进程。

在独立审查目录把 `scripts/site.example.json` 复制为 `site.json`，按本机缓存位置填写。`history` 指含父提交的 Git 库；`guard` 指统一入口；`object_roots` 的某个根下应能读到 `Green28/CoefficientWindows.olean`、`Green28/RealWindows.olean`、`Green28/Fairness.olean`；`packages` 为包含各锁定 Git 包的目录；`library_overlay` 为库搜索路径中需要优先使用的已构建目录，不需要时填空数组。入口检查编译器、守护脚本、依赖提交及旧项目源码和对象的摘要。只凭 ZIP 无法复原任意机器的历史编译缓存。

若有必要，以下第一行只请求第 33 张深例与两张对照的最小依赖。第二行显式要求重建尚缺的最终模块并打印传递公理。必须串行，遇到资源压力或其他验证作业即停止。

```powershell
python -X utf8 -S -B scripts/check.py --config site.json Pilot34
python -X utf8 -S -B scripts/check.py --config site.json --rebuild AuditR34
```

比较 `.build/run/AuditR34.txt` 和 `logs/audit.txt`。提交的 `logs` 是本次实测历史，不用新计时覆盖。`scripts/freeze.py` 为研究方冻结原运行记录时使用，依赖本机的原始诊断，不是复核步骤。已拒绝的 `Rejected34` 故意隔离在 `evidence`，不会作为审核模块导入。项目脚本会阻止自动重复失败输入。
