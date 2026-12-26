# 不限制第二枚骰子的概率种数，会怎样？
# Cubic probability ratios with an unrestricted second die

[项目首页 · Project](../../README.md) · [论文附录 A · Appendix A, pp. 17–18](../../papers/two-four/paper.pdf#page=17) · [证明导航 · Proof guide](proofs/guide.md) · [复算 · Checks](#checks)

**后续证明 · Later proof**　[三次比值的定理](../span/lean/Actual106R.lean#L38)已在 Lean 中从原始卷积推出指定根和至少四个轻位，无需读者另证重位对称。本页保留 R43–R47 的分类方法。

The [formal argument](../span/ratio.md) now proves the root equation and at least four light labels directly from the cubic input. This page preserves the earlier classification. [All stages](../) · [Span bounds](../span/)

**结论的范围。** 两枚独立骰子各有有限个整数点数，所有可能的和等概率。第一枚恰有两种正概率，小的除以大的记为 $a$。第二枚可以有任意多种正概率。若 $a$ 的代数次数为三，唯一候选是 $a^3+a=1$ 在 $(0,1)$ 内的根，约为 $0.682328$。取得小概率的点数集合不能关于自身首尾的中点对称。

**Scope.** Two independent dice have finite integer supports and a uniform sum on its support. The first die uses exactly two positive probabilities, with smaller-to-larger ratio $a$. The second die may use any number of probabilities. If $a$ has degree three over the rationals, it must satisfy $a^3+a=1$. The labels of smaller probability cannot be symmetric about the midpoint of their extremes.

这排除了小概率只出现在一个或两个点数上，也排除了任意等差数列。**恰有三个小概率点数时，两种排列也都已排除。** 前作纸证给出两种排列和共同的重标签对称性，[R103 反射定理](../reflection/)从指定正根和这项对称性推出矛盾。更高代数次数不在这套归约的范围内。

This rules out one or two light labels and every arithmetic progression in the cubic case. **With three light labels both arrangements are now excluded.** The earlier written classification gives symmetry of the heavy labels. The [reflection theorem](../reflection/lean/Dice103.lean) takes that symmetry and the specified root as inputs. That classification is separate from the R103 Lean proof. The [two-by-four theorem](../../R42/lean/Uniform42.lean#L70) has different hypotheses.

## 如何读两端 · Reading both ends

第一枚的点数平移到最小值为 0，最大值为 $D$。从左右两端到最近一个小概率点数的距离分别为 $p,q$，选择方向使 $p<q$。令 $r=q-p$，$b=2r$。恰有三个小概率点数时，记其中首尾的距离为 $S$，较短的相邻间距为 $d$。R46 给出的两种候选排列都可写成

$$
0\quad\cdots\quad p,\quad p+S-d,\quad p+S\quad\cdots\quad D=p+q+S .
$$

Translate the first die to start at zero. Its span is $D$. Orient it so that the distances from the ends to the first smaller-probability labels are $p<q$. Write $r=q-p$ and $b=2r$. The three interior labels displayed above have span $S$ and shorter gap $d$. Their order and the following constraints come from the [reduction to two cases](proofs/r46/positive.md) and the [end comparisons](proofs/guide.md).

| 排列 · Case | 相邻间距 · Successive gaps | R47 时的必要条件 · Bounds at R47 |
| --- | --- | --- |
| I | $b+d,\ d$ | $S=b+2d$，$p\ge 2S-d$ |
| II | $b,\ d$ | $S=b+d$，$0<d<r$，$p\ge 11r+2\min(2r,4d+3)+d$ |

[II 型的间距证明 · Spacing proof for II](../three-labels/) · [两型的统一排除 · Unified exclusion](../reflection/)

以下保留 R47 当时的必要条件和手算示例。The span bounds and example below describe the earlier reduction.

**两端必须属于同一枚骰子。** 把第二枚中能与第一枚拼出同一个和的两个点数连边。每个连通分量内，最大和最小点数的差记作 $M$。两种排列都要求每个分量满足 **$M>2D$**。这是跨度限制，不能用点数的个数代替。

**Both ends belong to the same die.** Join two labels of the second die when adding labels of the first to them can give a common sum. In **each** connected component, the largest label minus the smallest must exceed twice the first die's span. See the [common polynomial](proofs/common.md) and [a second bound for case II](proofs/quadratic.md). A long enough component could still evade these bounds.

## 一个可以手算的排除 · A short exclusion

在 II 型，取 $r=7,d=4$，于是 $b=14$。从长端读第二枚，起点处取最大概率。[递推式](proofs/ratios.md)迫使距起点 $6,12,18$ 的位置也取最大概率。第一枚从长端读的两个小概率点数相距 $18$。于是同一个和至少收到两项各为 $a$ 的贡献，超过归一化上限 $1$。这对所有 $p$ 都成立。

In case II with $r=7,d=4$, the recurrence forces maximum weights at offsets $0,6,12,18$ from the long end of the second die. Two smaller-probability labels of the first die are 18 apart. Pairing them in reverse order with offsets 18 and 0 gives the same sum twice, contributing at least $2a>1$ after normalization.

更一般地，把 $r:d$ 约成 $R:n$。必须有 $R-n\ge3$，差不能是 4，差为 3 时 $n$ 必须为奇数。$5:1$ 也被排除。$4:1$ 通过这项局部检验，随后由完整的 II 型论证排除。

In lowest terms $r:d=R:n$, the difference $R-n$ must be at least three. Four is excluded, and three requires odd $n$. For instance, $5:1$ is ruled out. The ratio $4:1$ passes this test but is ruled out by the full argument for II.

[完整证明目录 · Full proof index](proofs/guide.md) · [比例禁位 · Forbidden ratios](proofs/ratios.md) · [为什么只看两端还不够 · Limits of prefix tests](proofs/limits.md)

<a name="checks"></a>

## 可复算的部分 · Reproducible checks

在本目录运行以下命令。只需 Python 3.10 或更高版本的标准库。<br>
Run from this directory with Python 3.10 or later. Only the standard library is needed.

```sh
python -I -S checks/verify.py
```

[逐行检查](checks/rows.py)与[两端联合检查](checks/check.py)分别对照 [rows.json](checks/rows.json) 和 [expected.json](checks/expected.json)。在 $1\le d<r\le300$ 的 44,850 对参数中，相对原有的约分差至少为 3 的限制，新增禁位再排除 999 对，约分后共 247 种比例。这个范围只用于核对公式。

The scripts check exact coefficient identities, finite patterns and negative controls. The ratio test removes 999 additional pairs out of 44,850 examined, representing 247 distinct reduced ratios. The proofs use general identities. These checks cover selected steps and do not enumerate all dice.

Green28 Research · R43–R47 and joint analysis · 17 December 2026. AI-assisted research notes. No priority claim. [许可与署名 · License and attribution](../../LICENSE.md)
