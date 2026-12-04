# 复现 R08

本轮实际验收使用 Windows x64、Git、Python 3.11 以上、Lean 4.12.0（commit `dc2533473114`）和 Mathlib `809c3fb3b5c8f5d7dace56e200b426187516535a`。Python 脚本只需标准库。R08 的证明使用固定 R05、R06 候选中的源文件，并沿用原始审查附录。R07 的 24 次证明、Python 有限证书、SAT 求解器均无需运行。

## 本机一条命令重建定理

在解压得到的 `Green28-R08` 目录执行

```powershell
python -X utf8 -B scripts/build.py
```

默认从同级 `Green28-R07/release/candidate` 读固定提交的源码，从同级 `Green28-Research` 读已有的 Lean 和 Lake 上游依赖。每次运行会新建空的 `.build/clean-*`。项目和审查方的对象文件全部从源重建，只有 Lean 标准库与上游依赖可复用。输出为 `logs/audit.txt` 及 `logs/rebuild.json`。正常结束时打印 `Checked 36 modules.`。

另行重放整数支撑检验

```powershell
python -X utf8 -B scripts/support_checks.py
```

预期输出含 `2204 actual crossing examples; 806 with both inner endpoints`。输出写入 `logs/support-checks.json`。为避免覆盖接收时的日志，可在解压副本执行以上命令。

## 独立目录与干净检出

R05、R06 候选截至本轮交付仍为本地版本。恢复输入需要含有公开 R04 提交 `de51ed1e6f27ccba2ecca66b8fd4416e82176f73` 的 Git 来源，以及 R07 的 `release/Green28-R05-R06.bundle`。增量包的 SHA-256 为 `cf03169f7991b6bab33e1c6abb4aae1073d0a97ed0112ec276fc4827f102d345`。下面从包含 R07、R08 的父目录开始，用候选检出提供 R04 历史，再用增量包提供 R05、R06。研究机上原始 `Green28-Research` 的本地 Git 对象库缺少这项公开 R04 提交。已有干净候选检出时可直接用于下一条构建命令。

```powershell
git init R08-input
git -C R08-input fetch --no-tags ../Green28-R07/release/candidate de51ed1e6f27ccba2ecca66b8fd4416e82176f73
git -C R08-input bundle verify ../Green28-R07/release/Green28-R05-R06.bundle
git -C R08-input fetch ../Green28-R07/release/Green28-R05-R06.bundle refs/heads/codex/r05-r06-candidate
git -C R08-input switch --detach 2d2b2e5cbd53312a44c588608fc52abb88e67502
```

若只有增量包，第二行的 Git 来源也可换成已持有该公开 R04 提交的镜像，或在网络可用时换成公开仓库地址 `https://github.com/mh436/Green28-Research.git`。其余三行仍从本地增量包恢复候选。

三个依赖位置都可显式指定，相对路径从执行命令的当前目录解析。以下示例可以从上述父目录使用。将 `toolkit/lean` 替换为 4.12.0 工具链目录，将 `toolkit/lake-project` 替换为含 `.lake/packages` 的 Lake 项目目录。八个依赖的签出版本须与候选的 `lean/lake-manifest.json` 相符，且上游编译缓存已就绪。

```powershell
python -X utf8 -B Green28-R08/scripts/build.py --baseline R08-input --lean toolkit/lean/bin/lean.exe --lake-root toolkit/lake-project
```

若只有依赖源码，候选内的 `REPRODUCE_R06.md` 记录了固定工具链和 Lake 缓存准备方式。可在单独的 `R08-input/lean` 按其锁文件准备 Lake 上游包和 Mathlib 缓存，再用 `--lake-root R08-input/lean`。本轮离线验证从现有上游缓存开始。R05、R06 的镜像恢复测试与公网首装超时详见其发布候选说明。

构建程序对每个实际使用的基线源文件与固定 Git 对象进行比较（允许 Git 文本行尾差异），对审查附录严格比对原始字节。它拒绝新增源码中的证明占位和本地计算公理入口，并检查所有公开声明都出现在审计中。公理输出采用 UTF-8、LF。`rebuild.json` 另记录本机实际源文件的原始 SHA-256，其他系统的基线检出换行可能不同。`--dev-cache` 仅供开发时复用上轮对象，两个空目录验收都没有使用该选项。

## 检查本地审查包

如需复核两次运行，可将解压内容置于第二目录，分别执行构建和支撑检验。然后从第一目录运行 `python -X utf8 -B scripts/compare_replay.py ../second-review ../R08-input`。第一个参数指向第二次运行所在的 R08 根目录，第二个参数指向上述经增量包恢复的干净检出。该命令核对三份输出的原始字节及恢复的实际基线源码。[本次比较结果](logs/replay-check.json)

```powershell
Get-FileHash Green28-R08-review.zip -Algorithm SHA256
Get-Content Green28-R08-review.zip.sha256
```

解压后，`SHA256SUMS` 给出各交付文件的字节校验值。重新打包可运行 `python -X utf8 -B scripts/package.py`。打包包含 R08 稿件、源码、审查方原始附录和可核对的输出，固定依赖、编译缓存、Git 历史及前轮归档留在各自的来源。
