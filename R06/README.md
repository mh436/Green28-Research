# Green28-R06

本地复验 Green28 的 21 次有限公平性定理和 R05 第三层双区块定理。在固定 Lean 4.12.0 和 Mathlib 环境中，两个结果可直接作为 Lean 定理使用。[研究报告](R06_REPORT.md) · [最终源码](lean/Final.lean) · [类型与公理](logs/final-theorems.txt)

## 一条命令复现

在 `Green28-R06` 目录的 PowerShell 中运行

```powershell
& '../Green28-Research/.venv/Scripts/python.exe' -B scripts/verify.py
```

命令使用 Python 标准库及本地现有的 Git、Lean 和 Mathlib。脚本核对 SHA-256 后，从 R02 证书重新生成全部次数对的 Lean 源码，比较八个余型证明与次数表的再生成结果，从空项目对象目录重编基线、审查附录、R05 和本轮源码，最后核查声明类型与传递公理。新建或更新的文件均在本目录中。已安装的 Mathlib 依赖库复用原有缓存。

默认读取同级研究库的固定公开检出 `.tools/r04-anonymous`、`lean/.lake/packages`、`.tools/lean-4.12.0-windows/bin/lean.exe` 和同级 `Green28-R05`。路径可通过 `--baseline`、`--packages`、`--lean`、`--r05` 指定。`--jobs 1` 可串行重编。固定公开提交为 `de51ed1e6f27ccba2ecca66b8fd4416e82176f73`，R02 包的 SHA-256 为 `26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4`。历史整份日志的逐字节对照使用基线的 Windows 工具链版本行。

## 在 Lean 中使用

重编后，`.build/clean-…/objects` 包含本轮及基线的项目对象。脚本运行子进程时把该目录和固定依赖库加入 `LEAN_PATH`。在同样的环境中导入 `Final` 即可使用

```lean
import Final

#check Green28R06.fair_through_twenty_one
#check Green28R06.third_two_blocks_k
```

`audit/FinalAudit.lean` 展开了第一个定理的全部实数量词，也检验了一个常数项未归一化的 7×13 次数对。主定理的公平整块取析取，低窗为 `cut V (·≤k)`，高窗为 `down W (k-3)`。[使用示例与公理查询源文件](audit/FinalAudit.lean)

## 查阅结果

| 文件 | 内容 |
| --- | --- |
| [数学归约](PROOF.md) | 从实际多项式构造赋值、排除八个余型、核对具体 CNF 的逐步说明 |
| [完整 7×13 复验](logs/pilot.txt) | 首例类型、四个余型声明、公式等式、LRAT 结论与公理 |
| [次数表](DEGREE_COVERAGE.md) · [逐组机器记录](logs/coverage.json) | 各组的范围、原始 LRAT 哈希、添加步数、余型数及生成源码哈希 |
| [全部 R06 查询](logs/r06-axioms.txt) · [构建日志](logs/build.txt) | 新声明的传递依赖、历史日志校对及实际重编结果 |

`generated/` 存放可以逐行检查的证明转录。`.build/` 存放可再生成的对象和工作文件。R06 属于本地研究交付。
