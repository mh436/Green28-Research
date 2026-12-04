# Lean 独立验收记录

**R01 的五项指定定理全部通过重新构建及传递公理审计。R02 的七项新增声明从新编译模块中另行导入核验。**

## 固定来源与实际运行

本轮建立 detached Git worktree，HEAD 为 `ff5b20d7543e4386f5f11b3b98f8dbe5137dd61e`。构建前检查 Git 无修改、无项目构建目录及旧的项目 `.olean`。只有第三方依赖目录连接至本机缓存。对清单八个依赖逐一比较 Git HEAD 和跟踪文件差异，记录固定提交的全部 34 个文件的 SHA-256。标准库和第三方 Mathlib 缓存沿用本机原生发行环境。此次是对项目模块的清洁构建，并未从零重新引导 Lean 编译器或重编全部 Mathlib。

- 运行原生 Lean 4.12.0，Windows x86-64，编译器提交 `dc2533473114`。Mathlib 为 `809c3fb3b5c8f5d7dace56e200b426187516535a`。其余七个精确依赖版本随日志保存。[来源与哈希](evidence/baseline-provenance.json)
- R01 清洁构建与审计在UTC+8 2026-12-04 17:10:22 至 17:12:06 运行。执行 `lake build` 重新编译全部七个 Green28 子模块及总入口，再执行 `lake env lean Audit.lean`。独立构造了同时含五份完整类型和公理的另一次查询。最后才对照旧日志，输出一致。[实际构建](evidence/baseline-build.txt) · [本轮五项查询输出](evidence/baseline-axioms.txt)
- R02 源文件通过 `lake env lean` 在新临时目录生成模块，再启动另一原生 Lean 进程，导入生成物，检查类型和公理。未加载任何预存在本轮新增命名空间的项目模块。[新增源文件](lean/Green28R02.lean) · [审计指令](lean/Audit.lean) · [实际输出](evidence/review-axioms.txt)

对项目证明源码检查了 `sorry`、`admit`、`sorryAx`、新增 `axiom`、`unsafe`、`native_decide`，均无匹配。R01 的布尔穷举 `through_ten` 无公理依赖。R01 五项实多项式声明和 R02 七项声明的公理输出仅列 `propext`、`Classical.choice`、`Quot.sound`。自然数枚举使用内核归约。代码和审计命令均随包提供。

## R01 的语义逐项对照

底层 `Poly` 是 `Polynomial ℝ`。二值性与非负性分别对所有自然指数的实系数量化。公平性量化任意两个该类型的多项式，要求两者均首一、非负，且其积严格等于给定多项式。结论是两个因子都二值。它不对概率作直接量化，概率桥接是书面双向证明。所有涉及 R01 两块的调用都保证 $L>d$，从而乘积二值性不因重叠而失效。

| 声明 | 量词、前提和结论 | 审查意见 |
|---|---|---|
| `fair_two_blocks` | 任意 $V,W\in\mathbb R[x]$，$d,L,k\in\mathbb N$。$L+k=2d$ 或 $2d<L$，$2k<d$，两块同次 $d$、二值、常数项 1，$V$、$\operatorname{cut}_{\le k}V$、$\operatorname{down}_{d-k}W$ 公平 | 给出 $V+x^LW$ 公平。$\operatorname{down}_t$ 的第 $i$ 项恰是原第 $i+t$ 项。宽间距分支比纸面主命题多涵盖 $L>2d$。 |
| `fair_degree_ten` | 任意二值实多项式 $F$，$\operatorname{natDegree}F\le10$ | 任意非负实首一因子的结论。支持枚举包括单项式平移与常数因子，未从 Python 导入证书。 |
| `fair_two_blocks_small_deficit` | 等次、二值、两常数项 1、$V$ 公平，$L+k=2d$、$2k<d$、$k\le2$ | 两短端的公平性由解析二次基例给出。它自身不包含 $d=3,4$ 且 $k=2$ 的例外值。 |
| `fair_equal_blocks_ten` | $21\le d,\ 2d\le L+10$ 加共同块前提及 $V$ 公平 | 直接给出 $\operatorname{Fair}(V+x^LW)$，上端及两截断的公平性均不列为假设。 |
| `fair_equal_blocks_two` | $3\le d,\ 2d\le L+2$ 加相同块前提及 $V$ 公平 | 形式化在分离失败的小次数分支调用 `fair_degree_ten`，与纸面相符。 |

## R02 的形式化覆盖

| 新声明 | 已核验的命题 |
|---|---|
| `critical_contaminants` | 对正 $k$ 和预算 $p+q\le k$ 的全部整数位置，上下原窗口内的非目标配对分别限于两类。位置范围来自真实分解，在下一项证明中逐一推得。 |
| `critical_two_blocks` | $d=2k,\ L=3k,\ k>0$。保留 $V$、$\operatorname{cut}_{\le k} V$、$\operatorname{down}_k W$ 的公平性，推出整体公平。 |
| `transfer_strict` | 显式输入 `FairThrough K`，即所有次数 $\le K$ 的二值实多项式都公平。在 $2K<d,\ 2d\le L+K$ 和低块公平下给出整体公平。 |
| `transfer_closed` | 把范围放宽至 $d>0,\ 2K\le d$，保留其余假设。 |
| `twenty_ten` | $d\ge20,\ L\ge2d-10$。有限输入由已编译的 `fair_degree_ten` 消去，结论没有外部计算前提。 |
| `fairness_reversal` | 常数项为 1 的二值实多项式与其反读多项式公平性等价。 |
| `transfer_either` | 对等次两块，闭区间转移只要求 $\operatorname{Fair}(V)\lor\operatorname{Fair}(W)$，有限输入 `FairThrough K` 仍显式量化。 |

$\mathcal F(26)$ 和 $\mathcal F(32)$ 来自独立核验的 Python 标准库证书。这两项的具体位移应用是“Lean 形式化的蕴含加上精确有限证明”。$\mathcal F(66)$ 在本项目中仍是外部输入。以上各项均没有通过添加这三个假设为 Lean 公理来消去它们。[有限证明的证据层次](proofs/finite-certification.md) · [本地复现说明](REPRODUCE.md)

第一次在 Windows 用 Python 直接创建依赖目录连接时系统拒绝操作。改为以原生 PowerShell 将各依赖连接至其实际检出位置，此后按固定清单成功重建。这个环境步骤没有改动任何数学源文件。
