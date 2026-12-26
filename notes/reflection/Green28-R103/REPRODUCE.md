# 本地复现与来源

以下复算覆盖研究阶段的三份报告和六个精确计算。含 Lean 源码及另一套验算的入口见[联合导读](../README.md)。在 `notes/reflection` 目录运行

```text
python -I -S -B Green28-R103/replay.py
```

使用 Python 3.10 或更新版本标准库，保留断言。无需网络、优化器、Lean 或历史仓库。程序先检查 [SHA256SUMS](SHA256SUMS)（清单自身除外），再串行执行六个入口并逐项比较 JSON。不要把本地生成的新输出存进复核目录。

| 入口 | 检查范围 | 固定结果 |
|---|---|---|
| [R101/check.py](../Green28-R101/check.py) | 来件的 22 列、三元配对与对偶，新表的全部分数、秩和边际次数 | [checks.json](../Green28-R101/checks.json) |
| [R102/check.py](../Green28-R102/check.py) | 三个分段矩阵，空行与实占行、消元截尾、纯二次和、线性符号及篡改 | [checks.json](../Green28-R102/checks.json) |
| [rounding.py](rounding.py) | 由数值建议的自由项在三次域中恢复另外三个矩阵 | [extra.json](extra.json) |
| [check_extra.py](check_extra.py) | 额外两个小项数、九对直接代入，$[7,\infty)$ 的射影紧化和线性项负对照 | [checks.json](checks.json) |
| [interval.py](interval.py) | 三个有限实区间的连接、同一紧化证明和区间代换 | [interval.json](interval.json) |
| [boundary.py](boundary.py) | 两套五矩阵对照、独立插值、去约束后的负分例及分母示例 | [boundary.json](boundary.json) |

## 哪些是固定输入

- 当时的 R93–R100 审查 ZIP 的 SHA-256 为 `abc3abf915c67ef27d7417cd41189f369e3cc1d0f000d804e69c97b37d56e177`。本次在原机核对了该 ZIP 的 292 个清单成员。[历史摘要](inputs/history.json)记下三份相关摘录的来源、行范围与哈希。摘录按 UTF-8 和 LF 保存，内含原包的路径，仅用于历史定位。也可对照[公开 R100 的固定版本](https://github.com/mh436/Green28-Research/tree/128ab73d781c569d868cc95de81dabe83ef5a672/notes/type-i)。复算只验证摘录本身，不要求再次提供旧包。
- [R101 原稿](../Green28-R101/inputs/note.md)、[整数表](../Green28-R101/inputs/check.py)及[旧输出](../Green28-R101/inputs/checks.txt)来自审核方 type-i-energy-test。研究核验器只读固定数组，不导入旧检查器。旧稿的外部资料链接沿用原文，本次未做新的文献查重。
- [R102 评分](../Green28-R102/score.json)、[审核五块](inputs/certificates.json)及三个 [4–5](inputs/Q4.0_5.0.json)、[5–6](inputs/Q5.0_6.0.json)、[6–7](inputs/Q6.0_7.0.json) 矩阵来自本批审核。十列构造、空行约束与搜索问题由审核侧提出。研究侧独立实现了以统一罚项、整数截尾和伯恩斯坦覆盖为核心的精确核验。研究侧在 $m=2,3$ 用了审核侧同一候选搜索器，两表经精确消元与审核方后来提供的两表逐项相同。$[7,\infty)$ 补充矩阵来自研究侧按同一搜索思路对无界 $w$ 增加正定方向约束所得的自由项。
- [basis-4.json](../Green28-R101/basis-4.json) 中的整数行和匹配来自本地线性规划筛选。浮点次数已丢弃，重新精确求解。[free.json](free.json) 中的建议只固定 R103 矩阵的整数自由项。向量中二次项按八个非常数坐标的上三角排列，非自由位置的初值不用。消去 13 个主元后清分母，$E_7$ 还将末两实变量在 $(1,1,1,0,0,0,0,0,0)$ 处的一阶偏导设为零。它们也是可直接逐式验证的证据，不依赖搜索者正确。探索使用 NumPy 和 HiGHS。

## 错误检查

求解建议初稿曾把 $E_7$ 的平移线性项多乘 2，导致 $f(7)$ 判负失败。对称矩阵首行列本身已计两次，故把 $(0,i)$ 元设为 $-D_{1i}-D_{2i}$，修正后重新核查全部矩阵。R101 的小表首次寻找只成功于 $m=4$，另一个 $m=6$ 搜索中止，不以搜索失败断言不可行。程序也会改动一处 Gram 项或线性项，多重校验必须报告失败才通过。边界检查中的有理函数和负分行用于反查推理范围，均非原问题的反例。

[内核验证](../LEAN_VERIFICATION.md)随后补齐了从真实分解到矛盾的推导。这里的入口复算研究阶段的精确证据，只使用标准库。
