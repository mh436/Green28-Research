# 核查 I 型间距界 · Checking the spacing bounds

[结果概览 · Results](README.md) · [证明索引 · Proof index](INDEX.md) · [清单 · Manifest](SHA256SUMS)

在仓库根目录使用 Python 3.12，保留断言。无需额外软件包、联网或 Lean。

Run from the repository root with assertions enabled. The scripts use the Python standard library. No network access or Lean installation is needed.

```text
python -I -B -S notes/type-i/replay.py
```

程序先逐项核对 [SHA256SUMS](SHA256SUMS)，再将所列文件复制到临时目录，串行执行 33 项配套检查和 46 轮主检查。对每个输出只统一换行符，随后逐字节比对。临时目录不依赖归档作者的电脑或私有文件。

The launcher verifies the public file hashes, copies the listed files to a temporary directory, then runs 33 supporting checks and the 46 round checks in sequence. Each generated result is compared byte for byte after normalizing line endings. Some scripts regenerate a local JSON file in that temporary copy. The tests can take a few minutes.

## 快查新增的区间 · The last interval

```text
python -I -B -S notes/type-i/Green28-R100/inputs/current/band.py
python -I -B -S notes/type-i/Green28-R100/inputs/current/reroute.py
```

[初次传播](Green28-R100/inputs/current/band.json)保留 164 条必要条件、263 个变量，搜索 1,265 个节点。[换序核查](Green28-R100/inputs/current/reroute.json)独立重建各选中条件的允许取值，再搜索 1,579 个节点。两份检查共享下标及数学归约。另见[前置规则的重排](Green28-R100/proofs/tables.md)。

The searches use a common set of symbolic indices. The second rebuilds the allowed tuples and changes the order of propagation. Neither tests all possible spacings by enumeration. The [written reduction](Green28-R100/inputs/current/band.md) explains why the retained inequalities apply throughout the stated region. Other scripts include consistency checks, examples and negative controls. Passing them alone does not prove all the mathematical reductions.

## 版本范围 · Edition

公开版保留每一轮的数学报告、证明与检查。此前打包时多次复制的前置材料改用仓库内链接，合并了各轮的复现入口，移除交接与排期文字。各批原归档摘要见[来源表](SOURCES.json)。原始归档与整理版的文件树不同。

The public edition consolidates repeated excerpts, updates relative links and combines the original launchers. Earlier reports record the conclusions available at their respective stages. Later results can supersede their stated open cases. The [source table](SOURCES.json) identifies the original archives. The public manifest covers this edition. The mathematical arguments are AI-assisted research notes, with no claim of peer review or priority.
