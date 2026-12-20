# 有 S 单位时的负位链

取 I 型 $U_S=1$，$u=2S+x$ 为 S 后首单位，v 为其后的首单位。**结论为 $v\ge4S$，因此 $x>e$。** 只在短端读取 Z，不将第二枚镜像。由[既有双端间距](../../../three-labels/proofs/r54/supplement/gap.md)有 $3S+b\le v<u+S+d$，且 $p>4S$。

反设 $v=3S+t<4S$，故 $b\le t<S,\ t<x+d$。不预设 $x<S$。记 $E=U-1-X^S$。在 $j<4S$ 处精确展开
$$
 L_j= Z_j+Z_{j-2S}-Z_{j-3S}-(EZ)_j+(EZ)_{j-S}.
$$
沿用前作 $L_j\ge0$ 于 $j<3S$。对 $0\le s<t$ 写 $l_s=L_{3S+s}$，则
$$
 l_s=Z_{3S+s}+Z_{S+s}-Z_s-Z_{S+s-x}+Z_{s-x}.
$$
若 $Z_{S+s-x}=1$，因 $s-x<d$ 且 $Z_{s-x}=0$，有 $Y_{S+s-x}=F_{S+s-x}-2F_{s-x}>0$。于是 $U_u$ 使 $W_{3S+s}\ge0$，故 $l_s\ge l_{s-b}$。若该标记为 0 则直接 $l_s\ge-1$。按 s 归纳得所有 $s<t$ 有 $l_s\ge-1$。每条沿 b 的连续负段之首 k 必有 $Z_k=1,\ Z_{k-x}=0$。

**传播规则。** 若连续负段上某个 $s<t$ 是起点，且 $s+b\le t$、$l_{s+b}<0$，则 $s<2d$。由[有 S 单位的选择式](../../../three-labels/proofs/r54/supplement/two.md)
$$
   Z_{s+b}+Z_{2S+s+b}\ge1,\qquad Z_{s+b-x}=0 .
$$
若 $Z_{s+b}=0$，则 $Z_{2S+s+b}=1$。当 $s+b=t$ 时违反单位差 $v-S$。当 $s+b<t$ 时，$Z_{S+s+b-x}=0$ 由单位差 $u-S=S+x$ 给出，因此 $l_{s+b}\ge0$，也不可能。故下一项仍是起点。特别地，t 前每个负位都是起点。

**终点的单位差。** 当 $x<S$ 时 $Z_x=1$，而 $S+t-x=v-u$，所以 $Z_{S+t}=0$。当 $x\ge S$ 时写 $w=x-S$，则 $0\le w<t$，$u=3S+w$。有 $l_w=Z_{S+w}-Z_w-1$。若 $Z_{S+w}=0$，则 $l_w<0$，上段强迫 $Z_w=1$，于是 $l_w=-2$，不可能。因此 $Z_{S+w}=1$，这同样由单位差 $v-u=t-w$ 排除 $Z_{S+t}$。

在 v 处 $Z_v=0,\ (EZ)_v=1$，因此
$$
            l_t=-1-Z_t+Z_{t-x}\le-1 .
$$
最后用前缀平移。$U_v B_{2p}>0$ 迫使 $l_t\ge l_{t-b}$，故两者都是 $-1$。

传播规则从 $t-b$ 再走一步，强迫 $Z_t=1,\ Z_{t-x}=0$，使 $l_t=-2$，矛盾。

故 $4S\le v<u+S+d$，即 $x>e$。由[长端前作](../../../three-labels/proofs/r54/supplement/gap.md)的 $q\ge2u+b+\min(d,x)$ 得
$$
           p\ge4S+2x+r+d \ \ge\ 4S+2e+S/2+2
            =\tfrac{11}{2} S+2r+2 .
$$
注意这里证明的 $v\ge4S$ 是闭界。$t=S$ 时末步起点变成 $2d$，旧二选一的严格范围不包含它，并且四次幂位置的展开已有新项。
