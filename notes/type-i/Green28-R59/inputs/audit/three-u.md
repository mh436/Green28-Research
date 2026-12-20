# 审核补证 · 小步长时严格超过三倍第一正单位

适用 R53 的 I 型，$U_S=0,\ x=u-S<d$。在 R56 的 $p\ge 2u+S$ 基础上，还可推出
$$p>3u.$$
所有引用以公开 65d4f6d 和本地 R56 为准。这是条件于已有归约的纸面证明。

## 化到同一幅三单位掩码

反设 $p=2u+S+\theta$，$0\le\theta\le x<d$。记
$$n=p-d,\ m=p-e,\ \eta=n-2u=e+\theta<S,\ i=p+e,\ M=e+S,\ A=p+M.$$
由 R53/third，$L$ 在 p 前非负。R54/count 给 $T=p$。R53/finish 的间距证明适用，因为 $u<2S$ 且 $v<2u$ 时 $v+x<2u+S$。故 $(0,2u)$ 仅有 u。R56/low 的计数在 $T=p$ 时排除 $0\le j<2d$ 的任何低位。对每个这样的标记 j，$2S+b+j<3S<p$，公开 switch 给 $Z_{2e+j}=1$。特别取 $j=2x$，R56/close 第一节只需 $2u+b<p$，强迫 $U_{2u}=1$。p 前的单位恰为 $0,u,2u$。

## 读数只剩一种同时命中

R54/count 在起点 0 要求 $Z_{d-r}=1$。按 R54/narrow 的计数，若 $Z_m+((U-1)Z)_n\le1$，则只能处处取等，得到 $L_{p+d-x}<0$。这一步只用 $T=p,\ x<d,\ u\le M$ 以及 $Z_{e-x}=Z_{d-x}=0$，和 $\eta<e$ 无关。R56/close 第二节的空行反证依然有效。此处 $p+d<4u$，且 $z=J-3u\le d-x$，故当 $z\ge0$ 时 $z+2x\le d+x<S$，足以从 $Z_z=1$ 推 $Z_{z+2x}=1$。不需要 $z+2x<d$。

于是 $Z_m=((U-1)Z)_n=1$。写 $F=P^2Z,\ Y=F/U^2$。若命中来自 $Z_\eta=1$，则在 $u+\eta,n$ 两处，$RZ$ 至多为 1，因为 U 与 Z 的配对已经排除了原位置的 Z，另两处相隔 S。$L_\eta=1$ 使 $L_{u+\eta}=L_n=0$。由 $Y_\eta>0$，u 与 $2u$ 在对应两处都读到正项，$W\ge0$，故 $L_{m-u}=L_m=0$。然而 $m-2u=d+\theta<S$，由 $Z_m=1$ 得 $Z_{m-2u}=L_{m-2u}=0$，与 $(UL)_m\ge1$ 冲突。

故 $Z_{n-u}=1,\ Z_\eta=0$。于是 $L_{n-u}\ge1$，$L_n=0$。$Y_{n-u}=F_{n-u}-2F_\eta\ne0$，因为 $F_\eta=2Z_\theta$ 且 $1\le F_{n-u}\le3$，上界来自 $PZ$ 二值。故 $W_n\ge0$，$L_m=0$。

## 在相隔 S 的两行复用同一单位

令 $k=d+\theta+x$，则 $m-u=S+k,\ n-u=2e+k$。由 $Z_m=1$，有 $Z_{m-u}=Z_{m-2u}=0$，而 $L_{m-2u}=0$，故 $L_{m-u}\ge1$。若 $Z_{k-S}=1$，则 $0\le k-S=\theta+x-e<d$，高位规则给 $Z_{2e+k-S}=1$，与 $Z_{n-u}=1$ 相距 S。故 $Z_{k-S}=0$，从 $(RZ)_{m-u}\ge1$ 知 $Z_k=1$。

由 R53/setup 和 edge 有 $(UZ)_i=0,\ W_i\le-2$，且 $Z_{p+d}=0$。每个 $t\ge p$ 的单位在 i 处只读 $L_{i-t}=Z_{i-t}=0$。在 $i-2u=S+\eta$ 处 $RZ$ 为零，故 $L_{i-2u}=0$。在 $i-u=S+n-u$ 处 $RZ$ 为 1，故 $L_{i-u}\le1$。于是 $L_i\ge-1$。因 $L_{p+d}\le (RZ)_{p+d}\le1$，必有 $L_{p+d}=1$ 且 $L_{p+d-u}=L_{p+d-2u}=0$。

可是 $(UL)_{p+d-u}\ge Z_k=1$。除刚才两个零项，只剩
$$L_{p+d-3u}=Z_{d+\theta-x}=0,$$
最后一步用了前缀平移到 $Z_{d+\theta}=Z_{m-2u}=0$。矛盾。这一证明包括 $\theta=x$，没有在 $p$ 本身假设 L 非负。
