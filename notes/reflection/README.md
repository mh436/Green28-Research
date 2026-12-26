# 同一枚骰子的两组读数 · Reflecting one die

[项目首页 · Project](../../README.md) · [中文证明](proof.md) · [English paper](https://github.com/mh436/Green28-Research/tree/main/papers/two-four) · [Lean statements](logs/key-theorems.txt) · [复核 · Verification](#verification)

**后续进展 · Follow-up**　R106 已从实际卷积证明[三次比值至少需要四个轻位](../span/lean/Actual106R.lean#L38)。R112 进一步证明[十个点数以内及恰有四轻的跨度界](../span/)。这里的 R103 反射定理仍可单独使用。

The [cubic theorem](../span/logs/highlights-106.txt) now reaches the three-light exclusion without a written classification as input. The [later proof guide](../span/english.md) explains how the argument leads to span bounds. [Research path](../)

**R101–R103 · 26 December 2026.** R100 留下的 I 型已排除，所有间距统一处理。下述独立定理已在 Lean 4.12.0 中证明。一般 Green–28 猜想仍开放。

**Case I is excluded for all spacings.** The following theorem has a Lean proof starting from finite convolution on integer labels. The general conjecture remains open.

## 哪些骰子无法配成均匀和？ · The theorem

两枚骰子相互独立，各自只有有限个整数点数，允许负数和跳号。第一枚恰有两种正概率。将大的缩放为 1，小的就记为 $a$。假设

- $a$ 是 $a^3+a=1$ 的正根，约为 $0.682328$。
- 较大概率出现的 $m$ 个位置含两端，关于这两端的中点对称。较小概率出现 $k>0$ 次。

若 **$k\le3$ 或 $3m\ge4k$**，和不可能在其支撑上均匀。第二枚骰子的点数、概率种数、间距及每个和的表示数均不设上限。对称性只要求第一枚的较大概率位置满足。

Let two independent dice have finite integer supports. Scale the two positive probability levels on the first die to $1$ and $a$, where $a>0$ and $a^3+a=1$. The $m$ labels of weight 1 include both endpoints and are invariant under reflection about their midpoint. The other $k>0$ labels have weight $a$. Then

$$
k\le 3\quad\text{or}\quad 3m\ge4k
\quad\Longrightarrow\quad
\text{the sum cannot be uniform on its support.}
$$

No bound is placed on the second die's number of probability levels, its span, or the representation counts of sums. The light labels need not be symmetric. The polynomial version even allows the two masks to overlap.

**例 · Example.** Give labels $0,3,9,12$ weight 1 and $1,5,8$ weight $a$. Divide by $4+3a$ for probabilities. Reflection pairs $0$ with $12$ and $3$ with $9$. Here $3m=4k=12$, so no independent partner works. 把三个轻点改放在任意其他空闲的内部位置，结论仍然成立。

## 这一步怎样接上旧结果？ · How the results fit together

| 条件 · Input | 得到什么 · Conclusion | 可核查的依据 · Evidence |
| --- | --- | --- |
| 两种概率对至多四种 · At most two vs four levels | 和均匀则各自均匀 · Both dice must be fair | [R42](../../R42/lean/Uniform42.lean) · Lean |
| 第一枚小概率恰出现三次，比值代数次数为三 · Three lighter labels, ratio of degree three | 正根和两种排列，两者的重位置均对称 · The specified root and two arrangements, both with symmetric heavy labels | [R43–R46](../cubic-ratio/proofs/guide.md) · [两型表 · Both masks](../cubic-ratio/proofs/r46/positive.md) · 纸证 / written |
| II 型 · Case II | 所有间距排除 · Excluded by a separate spacing argument | [R52](../three-labels/proofs/r52/close.md) · 纸证 / written |
| I 型 · Case I | 旧证明给出必要间距，新证明直接排除 · The old bounds are superseded by an exclusion | [R55–R100](../type-i/INDEX.md) · [G103.type_I](lean/TypeI103.lean) · Lean |
| 两种排列共有的对称性和指定正根 · Common symmetry and specified root | 两型同时排除，还覆盖部分 $k\ge4$ · Both excluded, with a range beyond three labels | [G103.integer_labels](lean/Dice103.lean) · [G103.no_binary_product](lean/Final103.lean) · Lean |

**合并推论。** 比值的代数次数为三、较小概率恰出现三次时，即使不给第二枚设上限，也不可能有均匀和。R103 的这条推论使用前作的纸面分类。直接从指定正根和对称性出发的定理无需这项分类。尚未统一处理任意不对称重位置、其余代数次数，或 $k\ge4$ 且 $3m<4k$ 的范围。

**Combined corollary.** Three lighter labels and a ratio of algebraic degree three are incompatible with a uniform sum. The deduction here at R103 uses the earlier written classification. The formal theorem starts at the specified root and symmetry. The proof does not settle arbitrary asymmetric heavy sets, other degrees, or the entire range $k\ge4$ with $3m<4k$.

## 为什么要保留行号？ · Why row indices matter

[**R101**](Green28-R101/R101_REPORT.md) 把卷积表压成总次数和无序配对。51 种行与 68 种配对可以正有理频数满足全部 22 条约束。这个表只说明放宽后的条件相容，不能据此造出骰子。

[**R102**](Green28-R102/R102_REPORT.md) 让正读和反读共用第二枚骰子的同一组系数。十列整数多项式记录了这个关系。第一个乘积在某一行为空时，十列中有四列必须同时为零。给每一行打分，每一行非负，但二次项在全表相消，留下严格负的总分。这排除了 $k=3,m\ge4$。

[**R103**](Green28-R103/R103_REPORT.md) 补上小项数，并去掉一组读数的上界。六份矩阵覆盖完整定理。另一条五矩阵证明专门处理 $k=3$，两条路线共用两份，总计九份。

The [aggregate model](Green28-R101/proofs/first.md) admits positive rational frequencies. A genuine convolution also fixes which readings belong to the **same coefficient of the partner**. Reflection turns that requirement into [ten finite integer columns](Green28-R102/proofs/finite.md). An empty row forces four entries to vanish. A [quadratic score](Green28-R102/proofs/score.md) is nonnegative on every admissible row, yet its quadratic part cancels in the sum and its linear part gives a strictly negative total. The [extension](Green28-R103/proofs/extension.md) covers the remaining small counts and removes a bound on the reflected reading.

| 证书 · Matrices | 参数 · Coverage | 作用 · Use |
| --- | --- | --- |
| $U_4,U_5,U_6,U_7$ | $3m/k$ in $[4,5],[5,6],[6,7],[7,\infty)$ | 反读数没有上界 · No upper bound on the reflected reading |
| $E_2,E_3$ | $(m,k)=(2,3)$ or $(2,2),(3,3)$ | 剩余小项数 · Remaining small cases |
| $D_4,D_6,D_9$ | $k=3$ and $m=4,5$ or $6,7,8$ or $m\ge9$ | 与 $E_2,E_3$ 合用 · Alternative split for three lighter labels |

The exploration used [C. D. Long's complex-place energy](https://github.com/octonion/unfair_dice/blob/c9025343d4dffaef4d8057d85849f548d7daa7e8/research/2026-12/galois-orbits/README.md), Dev Singh's [column swap](https://github.com/DevSingh05/math/blob/bea25b75993925de691f4c326cd7708844b4cc74/arxiv-2209.09843/analytic/Last.md) and [mixed energy](https://github.com/DevSingh05/math/blob/bea25b75993925de691f4c326cd7708844b4cc74/arxiv-2209.09843/analytic/ConeEnergy.md). See the [initial comparison](Green28-R101/inputs/note.md). The Lean proof uses only Mathlib and this directory. Singh's [two-by-five argument](https://github.com/DevSingh05/math/blob/bea25b75993925de691f4c326cd7708844b4cc74/arxiv-2209.09843/analytic/TwoFive.md) addresses a different range of hypotheses. No priority claim or independent peer review is implied.

<a id="verification"></a>
## 验证 · Verification

From the repository root, using Python 3.10+ with assertions enabled, run

```sh
python -I -S -B notes/reflection/verify.py
```

本命令读取[历史构建摘要](logs/build.json)、[定理类型与定义](logs/key-theorems.txt)、[完整公理输出](logs/axioms.txt)，比对 [405 组三次域坐标](lean/Data103.lean)，并运行两套精确检查。无需联网，不重新编译 Lean。详见[验收记录](LEAN_VERIFICATION.md)、[研究阶段复算](Green28-R103/REPRODUCE.md)和[独立复算](checks/independent.py)。

The lightweight check validates [SHA-256 digests](SHA256SUMS), the recorded dependency graph and audit, then runs two exact arithmetic checks. The original Lean 4.12.0 build checked 69 new modules in serial. Of 352 queries, 91 have no axiom dependencies. The rest use subsets of `propext`, `Classical.choice` and `Quot.sound`. The replay reads those records. It does not reconstruct kernel proofs.

**Independent kernel build.** Use the [toolchain](../../lean/lean-toolchain) and [package lock](../../lean/lake-manifest.json). In a fresh environment with these Mathlib dependencies built, treat this directory's `lean/` as the module root. Put a clean output directory first on `LEAN_PATH` while retaining the Mathlib paths. Work through `build_order` in [build.json](logs/build.json) one module at a time, using a single Lean thread and placing each `.olean` in that output directory. The final [Audit103](lean/Audit103.lean) prints the types and transitive axioms. Compare these to the log, allowing for line endings. Object hashes identify the recorded build and can vary across platforms. The original build used cached dependencies.

The [integer-label theorem](lean/Dice103.lean) uses the finite convolution formula for independent variables. The probability interpretation uses this standard formula outside Lean. Computations used to find the matrices are unnecessary for either exact replay or kernel checking.
