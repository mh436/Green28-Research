# 本地复现

本目录与 `Green28-Research` 并列。所有编译产物写入本目录的 `.build`，核验记录写入 `logs`。使用 Python 3.10 或更新版本、Git、Lean 4.12.0 和固定 Mathlib 依赖。实验程序仅用 Python 标准库。

## 1. 配置只读基线与已安装的工具链

在本目录打开 PowerShell。本机的 R04 匿名下载检出固定在公开提交 `de51ed1e6f27ccba2ecca66b8fd4416e82176f73`。在其他计算机上，可把 `$baseline`、`$packages`、`$leanExe` 和 `$pythonExe` 指向等价安装。基线通向干净的 Git 检出，依赖目录包含基线 `lean/lake-manifest.json` 规定的检出与已编译的库。

```powershell
$research = (Resolve-Path '../Green28-Research').Path
$baseline = Join-Path $research '.tools/r04-anonymous'
$packages = Join-Path $research 'lean/.lake/packages'
$leanExe = Join-Path $research '.tools/lean-4.12.0-windows/bin/lean.exe'
$pythonExe = Join-Path $research '.venv/Scripts/python.exe'
$bundle = Join-Path $baseline 'R02/evidence/finite32-certificates.zip'
$env:PYTHONUTF8 = '1'
```

## 2. 从空对象目录重编并核查公理

```powershell
& $pythonExe -B scripts/rebuild.py --baseline $baseline --packages $packages --lean $leanExe
```

成功退出后，`logs/baseline-axioms.txt` 应与固定快照的 `R04/evidence/all-axioms.txt` 逐字节一致。`logs/review-axioms.txt` 和 `logs/r05-axioms.txt` 分别对应审查附录与新增源码。`logs/r05-types.txt` 给出 Lean 实际打印的全部新增声明类型。脚本检查每个新增定理恰有一项公理查询。每次运行使用新的对象目录，不加载旧项目的数学证明对象。已安装的 Mathlib 等依赖对象会被复用。本机编译运行的控制台输出保存在 `logs/build.txt`。

## 3. 重放 R02 证书到本轮所需上限

```powershell
& $pythonExe -B (Join-Path $baseline 'R02/repro/check_finite.py') $bundle --max-degree 21 --out logs/finite21.json
```

应得到 110 个次数对、17,336 次 RUP 添加、8 个余型、4 个代数模板。检查器从证书重建初始布尔约束、验证覆盖证明和精确有理正项恒等式。证书包的完整 SHA-256 在输出 JSON 中。这里需要信任 Python 解释器、检查器及其数学编码。

## 4. 独立核查八个余型与截断边界

```powershell
& $pythonExe -B scripts/check_boundaries.py $bundle --out logs/boundaries.json
```

以普通模式运行 Python 以保留边界检查断言。脚本从原始词对生成卷积式，八个余型各找到两条足以矛盾的反对角线。其中两个余型还找到第二组等式。其余测试会重算反读宽度、截断反例、有限输入参数差集以及三个非回文实例的所有实际切口。纸面证明给出这些例族随 $g$ 变化时的理由。[书面证明](proofs/third-layer.md) · [边界与余型](proofs/finite-and-boundaries.md) · [差集](COMPARISON.md)

## 5. 对照交付内容

`logs/SHA256SUMS.txt` 记录交付文件的 SHA-256，排除自己与编译缓存。源文件使用 UTF-8。全部操作在本地完成。复现使用现有依赖时不需要访问网络、API 账户或计算集群。
