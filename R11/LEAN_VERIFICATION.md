# R11 内核验收

在固定 Lean 4.12.0 与 Mathlib 提交 809c3fb3b5c8f5d7dace56e200b426187516535a 下，研究方通过共享入口检查了一个新模块 FifthWide。最终退出码为 0。全部七项公开声明均打印了类型和传递公理，七项各自只依赖 propext、Classical.choice、Quot.sound。审核方已独立复核的是历史 R10。本文件记载本轮研究方实际执行的检查。[内核原始文本，统一为 LF](logs/audit.txt) · [输入与对象摘要](logs/verification.json)

| 新声明，命名空间 Green28R11 | 已通过的内容 |
| --- | --- |
| cubic_sum_of_fractional_first | 在 Normalized A B 中，若 \(b_1\) 非二值，则 \(0<a_3+b_3<1\) |
| quadratic_prefix_bit | 由 \(a_3=0\) 及 \(b_3\) 二值推出 \(b_1\) 二值 |
| wide_upper_rectangle | 对 \(h<g,\ q\ge g\) 的实际几何，从 \(L+g+q\) 位起下移的完整乘积等于两个后缀的积 |
| wide_upper_bits | 若上端两个因子的次数至少一个不超过 2，则上述两个后缀都二值，允许零常数 |
| wide_tail | 在相同输入下，所有满足严格不等式 \(t<p+j\) 的 \(b_j\) 二值 |
| fifth_wide_end | 对 \(g\ge6,\ h=5\) 的一个实际几何方向，从 \(q\ge g\) 得 \(A,B\) 二值 |
| fifth_wide_either | 从实际交叉及正向或反向实际端宽至少 \(g\) 得 \(A,B\) 二值 |

主声明只输入 BandFrame、BandCrossing、\(6\le g\) 和实际端宽的析取。BandFrame 的十个域分别为两因子首一、两因子系数非负、积二值、两个常数项等于 1、两个次数等式及积的支撑空档。由次数等式与首一性可得积的次数为 \(5g+10=L+d\)。BandCrossing 明确要求一个非零系数和实际越过间隙的配对。actualWidth 在低块截断后取实际次数。反向输入直接对 A.reverse 再次应用同一定义。Binary 量化所有自然数指标。Poly 为 Polynomial ℝ。[最终精确类型](logs/audit.txt) · [源码](lean/FifthWide.lean)

## 历史依赖和本次运行

正式 r10 提交为 8d817d49cc4ad10cba36a865d75c02235e2c10f8，数学证明提交为 448300ca6a9b8821eee9f97d5672a3def1054aa2。正式归档的默认核对入口查验 55 项材料和 81 项历史公理记录，全程未启动编译器。R10 已有从空项目对象目录重建 82 个模块的成功记录。R11 按导入关系只读取 WideEnd 及其项目依赖，共 34 个。逐项比对官方源文件与 R10 构建清单的 SHA-256、对应成功记录、现有对象及八个上游项目的固定版本。另一个已成功的本地 R10 构建目录中，这 34 个对象的字节也全部相同。[历史来源核对](logs/baseline.json)

新增源码经正式共享入口 lean_guard.py 验证。入口将研究与审核串行化，固定单个 Lean 工作线程，对整棵验证进程树施加最多 8 GiB 提交量限制。这台主机为物理内存和系统可提交余量分别保留 8 GiB。未启动旧模块重建。首稿因局部名 prefix 为解析器保留字，单次核验以语法错误退出。改名为 lowBits 后再次核验修改过的同一个新增文件，得到上述成功记录。两次调用均经同一入口依次执行，没有自动重试。日志记载限额与结果，未测量编译期间的实际内存峰值。

最终源码 SHA-256 为 91a4e493b9fce080d77da741b283daddb535c822a81dd85081fc43f30e8a6151，编译输出文本 SHA-256 为 ad070b82aeeeaedbc79aac25e34affe135c758ead5dd354a4c019f92a4c98104。没有自设公理或未完成证明进入归档源码。整数实例与有理数截断的复算使用 Python 标准库。无界支撑族的非空性另有书面证明，这些实例未单设 Lean 声明。[边界复算记录](logs/examples.json) · [书面证明](proofs/fifth-wide.md)
