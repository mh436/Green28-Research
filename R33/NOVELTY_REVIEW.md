# R33 的贡献范围与有限查新

本轮的研究增量是把实系数、任意指数间距、至多十九项的公平性及十九项素数推论在 Lean 中闭合。项目内部已有 R31 的外部精确证明。R33 没有把同一个数学结论重新计为数学发现。

## 直接相关的先前工作

| 工作 | 公开材料所述范围 | 与本轮的关系 |
|---|---|---|
| [twinheterodox 的 Lean 说明](https://github.com/twinheterodox/combinatorics-and-probability/blob/81024633499930c595247cfcb014a3b8c15e343a/letac-dice-and-representations/lean/README.md) | 主要公平性判据要求两侧正概率值至多分别为两类和四类，并限制每个和的表示数至多三种。另有同侧重复和与系数关系等结果 | 十九项控制的是不同和的个数。该上限本身未给出上述额外假设 |
| [esonde 的三项因子仓库](https://github.com/esonde/unfair-polynomials-conjecture/blob/main/README.md) | 一侧因子恰有三个非零项，另一侧次数任意 | 与本轮的小因子分支有交集。本轮依赖项目 R29 的单分数位置界，保留的 18 个大小组均为至少四行 |
| [dzhang314 的计算仓库](https://github.com/dzhang314/ZeroOnePolynomials/blob/main/README.md) | 仓库作者报告验证至乘积次数 45 | 本轮只按正系数的个数计，指数没有上限。一个 19 项乘积可以有任意大的次数 |
| [aiXiv 问题页](https://aixiv.online/problems/unfair-0-1-polynomial-conjecture) | 问题索引列出部分进展及特殊间距结果 | 沿用问题索引作检索入口，未把索引本身当成证明 |

本轮读了上表三份公开仓库说明，所读文件的 Git blob 摘要在 [references.json](evidence/references.json)。对外部仓库没有执行 Lean 重编。按问题名、十九项和支撑大小检索，所核材料中未定位到相同的无附加条件 Lean 入口。查新范围有限，未确认原创优先权，也不表示经过外部专业评议。

## 项目自身基线

- R16 提供正格、序号、角点独占、严格支配及从实多项式到网格的桥梁。R17 及 R27 提供直径和质量限制。R27 的 `corner_probe.py` 已试验过不为两个角点设置秩变量。本轮把这个压缩操作证明为保序且不丢等式，供核内证书使用。
- R28 对至多十八项已经给出 Lean 结论，并提供绑定变量式的 `direct_rup` 转录。R29 的单分数位置结论通过 R31 的 `extract_candidate` 使用。R30 与 R32 的系数域工作不构成本轮的新假设。
- R31 给出 19–23 项外部完整枚举、质量模式矛盾、输入尺寸和有条件的公平性接口。R33 重新利用其中的 19 项余表来检查权重子句，使用对实际网格成立的子句反证来解决覆盖。此次没有重跑 R31 几何枚举。
- 两角压缩、等和的整数加法证书以及按规则生成基础子句证明项，可对较大项数做成本评估。本轮没有把 20–23 项的外部覆盖改写成无前提 Lean 结论，也没有推进后续轮次。
