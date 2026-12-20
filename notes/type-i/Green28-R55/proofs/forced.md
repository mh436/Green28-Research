# 由 λ 链定位第二个正单位至闭区间 [2u, 2u+λ]

本页考察反设 $p<3S$ 时 $\lambda$ 链的三项。记号与入口同 [首项](first.md) 及公开基线。窄段即 $U_S=0,\ p<2u+S$。此节实际只需窄段和 $2x<d$。独立用这条链的结论是 $2u\le v\le 2u+\lambda$，最初希望直接得到的等号还需其他信息。

由 R54，$d>r$，$\lambda=d-r$，$Z_\lambda=Z_x=1$，$Z_{\lambda-x}=0$，$\eta=p-d-2u>b$。首段 x 传递给
$$
 Z_{\lambda}=Z_{\lambda+x}=Z_{\lambda+2x}=1.
$$
设 $j=\lambda+2x,\ J=2e+j$。有 $j<2d$，$b+j<S$，$S+J=2S+b+j=p+r-\eta<p$。而对 $i=0,x,2x$，
$$
 Z_{b+\lambda+i}=0,
$$
因为 $Z_i=1$，两处相距 $r+d$，由反向交叉饱和禁止（在 $p+b+\lambda+i=q+d+i<2p$ 处比较）。因此公开 switch 第一节的精确范围给 $Z_{J-x}=Z_J=1$。即使 $j\ge d$ 仍在该范围内，亦可由 $\lambda$ 的高位和 $UL=RZ$ 推两步。

在 $S+J$ 处，由 $Z_{J-x}=1$ 及 $J-x<2S$ 知 $L_{J-x}=1$，$U_u Z_{J-x}$ 已占位，故 $Z_{S+J}=0$。因 $(RZ)_{S+J}=1$，非负性给 $L_{S+J}=0$。实际行 $2p+S+J$ 的单位 u 读到 $B_{2p+J-x}$，其二次坐标
$$
   (P^2Z)_{J-x}-2(P^2Z)_{b+\lambda}>0
$$
因 $b+\lambda=r+d<e$ 且该位为零。故 $W_{S+J}\ge0$，即 $L_{2S+j}=0$。

另一方面 $L_{2S+j-u}=L_{S+\lambda+x}=Z_{\lambda+x}-Z_\lambda=0$。而 $(RZ)_{2S+j}\ge Z_j=1$。于是存在单位 $v\in[2u,2S+j]=[2u,2u+\lambda]$（在 $(0,2u)$ 仅 u）。令 $y=v-2u$。位置 $v-2S=2x+y$ 与 $2S+j-v=\lambda-y$ 均有 Z 单位，前者因距离 S 已被 u 和 x 用掉，后者因小于 S 且 L 在该处等于 Z。

**注意** 仅凭本行得 $0\le y\le\lambda$，不能把两下标和为 j 当成 $y=0$。若 $y>0$ 需另作排除。
