# 同一条链至多换一次方向 · At most one change along a chain

[总览 · Overview](../README.md) · [输入 · Notation](r53/setup.md) · [复算 · Checks](../checks/switch.py)

**适用范围。** I 型，$U_S=0$。沿短端读，$b=2r,\ e=b+d,\ S=b+2d,\ u=S+x$，$Z_j=1$ 表示第二枚在 j 处取最大概率。$0\le j<d$ 时，只要 $Z_j=1$，就有

$$
                    Z_{b+j}+Z_{2e+j}=1.
$$

对同一条步长 x 的链，把命中 $2e+j$ 记为 H，命中 $b+j$ 记为 L。所有 H 都在所有 L 之前，允许其中一段为空。在 $p<2u+S$ 时首项必为 H。如果第一次 L 之前已有至少两项 H，则第一枚在 $[2u,2S+j]$ 还必须有另一个单位 v。下面给出完整推导。这里的 H、L 只表示位置，和下文的形式级数 $L$ 分开使用。

**Statement.** In case I with $U_S=0$, mark the maximum weights of the second die from the short end by $Z$. Each marked $0\le j<d$ forces exactly one mark at $b+j$ or $2e+j$. On a chain of step $x$, the high choice ($2e+j$) can give way to the low choice ($b+j$) at most once. If $p<2u+S$, each chain starts high. A first low choice after two or more high choices forces an additional maximum weight on the first die.

## 1. 从起点延伸到每一项 · From heads to entire chains

Use the [prefix implication](r53/progression.md), [nonnegativity](r53/third.md), [head identity](r54/first.md) and [distance bound](r54/narrow.md). Write

$$
 R=1+X^S+X^{2S},\quad L=RZ/U,\quad W_i=L_i-L_{i-b},\quad P=1+X^e+X^S.
$$

The precise range of the argument is $0\le j<2d$ and $2S+b+j<p$. In particular it covers every $j<d$. Indeed the distance bound gives

$$
 p\ge 2u+d+\min(e,b+2x,3b)>2S+d+b .
$$

For $S\le t<2S$ with $Z_t=1$, we have $L_t=1$. The mark forbids $Z_{t-S}=1$ and rules out every further unit pair at t. For any positive unit s of U, $t-s<S$, where L equals Z. Thus $(UL)_t=(RZ)_t=1$ and only the constant term of U contributes.

Fix a marked j in range. Since $2e=S+b$, the two proposed marks are at forbidden distance S. If the lower one is absent, retreat by x through marked positions to a head k. Throughout this chain the lower position stays empty. Otherwise moving forward by x below S would mark $b+j$. By the head identity $Z_{2e+k}=1$.

Advance one step to i, writing $t=2e+i$. The preceding high mark gives $L_{t-x}=1$. The pair $U_u Z_{t-x}=1$ excludes $Z_{S+t}$, since $S+t=u+t-x$. Now $S+t<p$ and $S+t<3S<3u$. Consequently

$$
        1\le(UL)_{S+t}=Z_{S+t}+Z_t+Z_{t-S}=Z_t .
$$

Induction gives the required high mark. Once a low mark occurs, it persists by the prefix implication because $b+j<S$ throughout the chain. This proves the assertion including the no-change cases. When $p<2u+S$, the [count at a head](r54/count.md) excludes a low head. The [earlier translation](grid.md) also excludes a low choice whenever $b+j<d$ in this narrow range.

## 2. 晚切换的代价 · A necessary condition at a late change

Assume $p<2u+S$ and $j<d$ is the first low choice after at least two high choices. Set $J=2e+j$. We have $Z_{j-x}=Z_{j-2x}=Z_{J-x}=1$ and $Z_{b+j-x}=Z_{b+j-2x}=0$. We claim there is a unit v of U such that

$$
             2u\le v\le 2S+j,\qquad Z_{v-2S}=Z_{2S+j-v}=1 .
$$

First $Z_J=0$. As above, $L_{J-x}=1$ and $Z_{S+J}=0$. Now $(RZ)_{S+J}=Z_{b+j}=1$ is used up by $U_u L_{J-x}$. Nonnegativity gives $L_{S+J}=0$.

The actual product row $2p+S+J$ is occupied. To see this, the unit u reads $B_{2p+J-x}$. By the [quadratic coordinate formula](r53/setup.md) its coefficient of $a^2$ in the basis $1,a,a^2$ is

$$
       (P^2 Z)_{J-x}-2(P^2 Z)_{b+j-2x}>0 .
$$

Indeed $J-x<2S$ and only u can contribute a denominator correction there. The first term contains $Z_{J-x}=1$ and the second vanishes since $b+j-2x<e$ and its mark is absent. The actual coefficient is nonnegative and nonzero. As $S+J<p$, the exchange identity gives $W_{S+J}\ge0$. Hence $L_{2S+j}=0$.

The u term in $(UL)_{2S+j}$ also vanishes. It is $L_{S+j-x}=Z_{S+j-x}+Z_{j-x}-Z_{j-2x}=0$, using the forbidden distance S. Yet $(RZ)_{2S+j}\ge Z_j=1$. Some other positive unit v must contribute. By the [narrow-range lemma](r53/progression.md) it is at least $2u$, so $0\le 2S+j-v<S$ and $Z_{2S+j-v}=1$. Finally the [unit count](r54/count.md) requires $Z_{v-S}$ or $Z_{v-2S}$. The first distance has already been used by $U_u Z_x$, since $Z_x=1$ and the unit mask U is symmetric. This proves the claim.

**边界。** 除了首两项以外，首次切换会迫使一个新的单位 v，并把 j 写成第二枚两个单位下标的和。若没有这样的 v，仍允许一直取高位，或在第二项就转到低位。以上没有排除 I 型，也没有把第二枚当成对称骰子。

A chain that stays high and a change on the second term are outside the last contradiction test. The argument does not exclude case I. For $U_S=1$ even the head formula is [an inequality](r54/supplement/two.md).
