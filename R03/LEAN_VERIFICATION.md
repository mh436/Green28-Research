# R03 形式化验收

环境为 Lean 4.12.0，编译器提交前缀 dc2533473114，Mathlib 固定在 809c3fb3b5c8f5d7dace56e200b426187516535a。复现程序检查 Lake 清单中八个依赖实际检出的 Git 版本，把本项目的 18 个模块从源码编入空临时目录。导入路径只使用该目录、外部库及编译器自带库。随后分六次启动 Lean，读出实际类型及传递公理。每次重新运行都生成自己的审计记录。[可执行复现程序](repro/check_lean.py) · [完整内核输出](evidence/all-axioms.txt)

## 形式定义与纸面含义

底本定义 Poly 为 Polynomial ℝ，Binary F 表示对每个自然数指数系数为 0 或 1，Nonneg 表示各系数非负。Fair F 对任意两个实多项式 A,B 量化，各自首一、非负且 A·B=F 时，两者均二值。常数因子包含在量词中。定理分别要求乘积或两块二值。cut 保留原指数，down 从给定起点读取并下移。自然数截断减法在较大间距时自动取零。局部顶窗允许常数项为零。[形式定义](../lean/Green28/RealWindows.lean)

| 声明 | 逐项核对的含义 |
|---|---|
| one_step_intrinsic、one_step_two_blocks | 原始区块与两端窗公平。后者显式要求 $k\ge2$、两块次数 $2k-1$、单位常数、二值、低块公平。移位为 $3k-2$，两个测试是低块截至 $k$ 次和高块从 $k-1$ 次起的截取。|
| fair_fixed_reflect_iff、one_step_two_blocks_either | 固定宽度反读允许前导或初始空位。最终形式保留两个原窗，只把区块假设放宽到至少一个公平。|
| transfer_one_step_either、nineteen_ten | 包含 $d>0,\ d<L,\ 2K\le d+1,\ 2d\le L+K$ 与 $\mathcal F(K)$。十次版本直接调用项目内的 fair_degree_ten，且 $d\ge19$ 与其位移界本身保证分离。|
| unequal_intrinsic、unequal_transfer | 两种窗宽和严格分离，有限转移明确要求低块公平，不等块的两种朝向可以分别检验。|
| unequal_boundary_pairs、unequal_intrinsic_weak、unequal_transfer_closed | 存在分离切口 $v<L$。允许 $2v=L+w,\ w=L,\ 3v=2L,\ 2v+w=2L$ 等端点。有限转移要求 $v>0,\ 2K\le v,\ K\le w$ 及两条移位不等式。|
| successive_blocks、successive_blocks_closed | 对自然数 $i$ 归纳，记 $v_i=\deg F_i,\ w_i=\deg W_i$，每步按实际次数检查数值条件。初始前缀公平，后来加上的块只要求二值及单位常数。闭界形式另有初始正次数。|
| witness143_factorization、witness143_windows、witness143_fair | 精确 28 项支持等于展示的两因子之积，低窗与移位顶窗的全部系数明确给出。最后一个定理无假设，量化该具体多项式每一个允许分解。只调用项目有限结果至 10 次。|

审计含 R01 的 7 项及 R02 的 7 项。R03 含重叠与反读 11 项、同次有限转移 3 项、严格不等次和迭代 5 项、闭边界 5 项、143 次实例及所用引理 7 项。合计 **45 项，其中 R03 为 31 项**。数学源码与审计入口扫描拒绝跳过证明、新公理、unsafe 和 native_decide。所见传递依赖均在 propext、Classical.choice、Quot.sound 三者内。R01 实际枚举支持至 10 次的声明不依赖任何公理。可信基础包括 Lean 内核、固定版本标准库和 Mathlib。[重叠](evidence/overlap-axioms.txt) · [同次转移](evidence/transfer-axioms.txt) · [闭边界](evidence/unequal-closed-axioms.txt) · [实例](evidence/witness143-axioms.txt)

## 其他证据的范围

- 次数 26 和 32 使用 R02 的精确 Python 整数、有理恒等式及命题逻辑证书。证书检查的是约束对所有可能实权重的排除。将其代入已形式化的蕴涵产生混合证据的应用。R03 没有把 $\mathcal F(32)$ 加为 Lean 公理。[独立检查器与有限证书说明](../R02/proofs/finite-certification.md)
- $143r$ 稀疏族、$141r$ 稠密族的一般应用，以及用已有双分数项方法重证稀疏实例，都在纸面上给出。精确支持程序另核对有限个实例的数值与切口。专业人类审稿与原创优先权判断属于研究评估。[实例及独立推导](proofs/unequal-witness.md) · [文献核查](NOVELTY_REVIEW.md)
- 次数 66 仍是 Zhang 的外部计算报告。若接受该有限输入，相应的结构性条件推论随即成立。[作者记录](https://mathoverflow.net/questions/339137)
