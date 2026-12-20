# 从 R71 到整个 I 型的跨度下界

**合并推论。** 第一枚的较小概率恰好出现三次，概率比 $a\in(0,1)$ 满足 $a^3+a=1$。取已经过前作归约的 I 型。支撑平移后，三个小标签是 $p,p+2r+d,p+S$，另一端最近的小标签距离为 $p+r$。记 $S=2(r+d)$，$r,d$ 为正整数，$D=2p+r+S$。不限制第二枚的概率值数、指数间距或同和的配对数。

对全部 I 型，都有
$$
\begin{array}{ll}
d\le r+1 &\Longrightarrow\quad p\ge6S+1,\quad D\ge13S+r+2,\\
d\ge r+2 &\Longrightarrow\quad p\ge5S+d+2,\quad D\ge12S-r+4.
\end{array}
$$
特别地
$$
  \boxed{p\ge\left\lceil\tfrac{21}{4}S\right\rceil+3,\qquad
  D\ge\left\lceil\tfrac{47}{4}S\right\rceil+5.}
$$

## 四种情形如何合并

|第一枚的大概率位置|使用的既有证明|归并理由|
|---|---|---|
|$U_S=1$|R62/ladder 给 $p\ge 11S/2+2r+2$|右端同时等于 $6S+r-d+2$ 和 $5S+d+3r+2$。按 d 与 r 的大小代入即可。|
|$U_S=0,\ S<u<2S$|R69–R71 的[三种选择](band.md)给 $p\ge6u+1$|$u>S$，从而 $p\ge6S+7$。|
|$U_S=0,\ u=2S$|R68/global 第 6 节给 $p\ge11S+1$|比所需两项均强。|
|$U_S=0,\ u>2S$|[R68 审核附记](../../../Green28-R71/inputs/review/endpoint.md)给 $p\ge5S+d+2$，并且 $p<3u$ 时 $d\ge r+2$|若 $d\le r+1$，只能 $p\ge3u\ge6S+3$。|

此处 u 只在 $U_S=0$ 时表示第一个正的大概率位置。前作已给出此时必有 $u>S$。

第二行是本轮补上的一环。上批原报告未包含 $u>2S$ 时排除 $t+\theta=d$ 的步骤，本页对这一步的依赖已明确列出。即使只保留严格内区间的补证，整体结论也只需将常数 3、5 分别改为 2、3。

## 消去 r 和 d

第二种参数范围 $d\ge r+2$ 使 $r\le\lfloor S/4\rfloor-1$ 且 $d\ge\lceil S/4\rceil+1$。分别代入两个界。对第一种参数范围，$S\ge4,\ r\ge1$，$6S+1$ 与 $13S+r+2$ 也分别达到所需下界。由此得到方框中的结论。

**例。** 取 $S=20$。R68 原报告给 $D\ge227$，计入该轮完整审核补证后为 $D\ge231$，三轮合并后为 $D\ge240$。若同时已知 $S<u<2S$ 且 $U_S=0$，则还有更强的局部界 $D\ge12u+S+r+2$。这些只是由参数推出的最小必要跨度，不保证存在等号实例。

以上是依赖前作的纸面证明。其代数合并可用[整数核对](verify.json)检查。一般 Green–28 及 I 型所有远距离情形没有在这里解决。
