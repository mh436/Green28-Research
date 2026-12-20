# 大步长的连续排除区间

**结论。** 若 $U_S=0,\ S/2<x<S$，则
$$
     p\ge 2u+S+\min(d,S-x),\qquad u=S+x.                         \tag{12}
$$
因此对全部 $x>S/2$，包括 $x\ge S$，有 $p\ge4S+d+2$。这里用 $2x-S\ge2$，以及 $2x-S+(S-x)=x\ge d+2$。在 $x\ge S$ 时直接用 R56。

## 1. 三处都须占位

由 [R56](../../Green28-R56/proofs/close.md)，只需反设
$$
 p=2u+S+\theta,\quad 0\le\theta<\min(d,S-x).
$$
因 $x>S/2=r+d$，有 $p<3u$。由公开 [三倍引理](../../../three-labels/proofs/r53/third.md)，L 在 p 前非负。由[间距引理](../../../three-labels/proofs/r53/finish.md)，正单位除 u 外均至少 $2u$，因为 $v<2u$ 时 $u+v-S<2u+x<p$。不假定 $2u$ 自身是单位。

记 $E=U-1,\ G=RZ,\ F=P^2 Z,\ Y=F/U^2$，
$$
 n=p-d,\quad m=p-e=n-b,\quad \eta=n-2u=e+\theta<S,\quad
 M=S+e,\quad A=p+M .
$$
因 $T=p$，按 [R57 的两个入口](../../Green28-R57/proofs/paired.md)，$d>r,\ \lambda=d-r,\ Z_\lambda=Z_{2\lambda}=1$。具体地，0 及所有低于 d 的起点均强制高位且有补偿。x 大于 d，故 $\lambda$ 自身为起点。对全部 $j<2d$，若 $Z_j=1$ 则 $Z_{2e+j}=1$，因 [R56 首次低位](../../Green28-R56/proofs/low.md)在 $T=p$ 时排除低位，而 $2S+b+j<3S<p$。

在完整卷积的 A 位，按公开 [三次式 (3)](../../../three-labels/proofs/r54/cubic.md)有 $\Delta_M=4$。反向 $q,q+S$ 读 $Z_\lambda$，故 $G_{A-b}=Z_m$。又 $(EZ)_{A-S}=0$。现有
$$
 D_{A-t}\le G_{A-t}\qquad(t>0,\ U_t=1).
$$
确实对 $A-t<p$ 直接用 $D=W$。可能越界的只有 $t=u$。若 $j=e-x\ge0$，则 $j<r$，$Z_j=0$（加 x 到 e），$D_{p+j}=W_{p+j}$ 由 [R54 越界式](../../../three-labels/proofs/r54/narrow.md)得到。此时 $p+j-b<p$ 且 $p+j-u<p$，故上界仍成立。由 $D_A\le1$ 和 $(UD)_A=G_A-G_{A-b}+4$ 得
$$
             1\ge4+G_A-Z_m-(EZ)_n-(EZ)_A.
$$
后三个扣项各至多 1，故 $Z_m=(EZ)_n=(EZ)_A=1$。

## 2. 被迫出现的短端单位

设 $U_t Z_{n-t}=1,\ t>0$。于是 $Z_n=0,\ G_n\le1$。若 $t\ge2u$，有 $n-t\le\eta<S$，故 $L_{n-t}=1,\ Y_{n-t}>0$。若 $t=u$，则 $Z_\eta=0$，且 $n-u=u+\eta<2u$，故
$$
 L_{n-u}=G_{n-u}-G_\eta\ge1,\quad
 Y_{n-u}=F_{n-u}-2F_\eta\ne0 .
$$
这里 $1\le F_{n-u}\le3$，$F_\eta=2Z_\theta$。这保证 $L_n=0$，而单位 t 读到真实正系数，故 $W_n\ge0$，从而 $L_m=0$。

在 m 位，$G_m\ge1$，每个 $s\ge2u$ 的单位只读 $L_{m-s}=Z_{m-s}=0$，因 $m-s\le d+\theta<S$ 及 $Z_m=1$。所以 $L_{m-u}\ge1$。若 $Z_\eta=1$，在 $u+\eta$ 处 $U_u L_\eta=1$ 已占满 $G_{u+\eta}\le1$。又 $Y_\eta>0$，故 $W_{u+\eta}\ge0$，迫使 $L_{m-u}=0$，矛盾。因此 $Z_\eta=0$。

令 $k=d+x+\theta$，则 $m-u=S+k,\ n-u=2e+k$。有
$$
 Z_{n-u-S}=0 .
$$
当 $t=u$ 时由禁距 S 得出。否则 $L_{n-u}=0$，因为 $G_n$ 已用完，同时 $G_\eta=0$，所以 $G_{n-u}=0$。若 $Z_{k-S}=1$，则 $0\le k-S<d$，高位规则给 $Z_{2e+k-S}=1$，已排除。又 $Z_{m-u}=0$，所以 $G_{m-u}\ge1$ 只能来自
$$
                            Z_k=1.                               \tag{13}
$$

## 3. 第二行只需给出一个单位

取 $N=p-r,\ \nu=N-2u=S-r+\theta<u,\ A'=N+S$。由 R57 式 (8) 有 $(UZ)_{A'}=0,\ L_{A'}\le-1$。该式仅需前述 $\lambda,2\lambda$、$Z_{\lambda-b}=0$ 和 p 前非负性，$A'-b-u<p$。于是
$$
 1+Z_N+Z_{N-S}\le\sum_{s>0,\ U_s=1}L_{A'-s}
                      \le(EZ)_N+(EZ)_{N-S}.
$$
同格单位互斥给 $Z_N=Z_{N-S}=0$。选一项 $L_{A'-s}>0$，则 $Z_{N-s}+Z_{N-S-s}=1$。

若 $s\ge2u$，有 $N-s\le\nu<u$，即使 $\nu\ge S$ 仍有 $L_{N-s}=G_{N-s}\ge1$。若 $s=u$，先排除 $Z_{N-S-u}=1$，因为该下标和 k 差 $e-r=r+d$，由交叉禁距及 (13) 不可能。故 $Z_{N-u}=1$，于是 $Z_\nu=0$。另一位 $Z_{\nu-S}=Z_{\theta-r}$ 也必须为零，若有标记则加 x 仍低于 S，与 k 相距 $r+d$。所以 $G_\nu=0$，也有 $L_{N-u}=G_{N-u}-G_\nu\ge1$。

这证明 $Z_{p-r-2S}=G_N\ge1$。没有把 $\theta<r$ 或 $\nu<S$ 当作前提。

## 4. 合移位的唯一例外

$Z_{p-r-2S}=1$ 使反向小标签 $q+S$ 在 $2p-S$ 命中，即 $(UB)_{2p-S}=0$。同一 B 的 $2p-S-u$ 行，正向小标签 $p+e$ 读到 (13)。其它小标签只读整数。单位 0 的槽已由上面空位中 $U_u$ 的槽排空。

对任意单位 $s\ge2u$，这一行在 s 槽只读低于 p 的整数，因为 $p-S-3u=\theta-u<0$。还剩 $s=u$，下标为 $p+\theta$。若 $Z_\theta=1$，则 $Z_{x+\theta}=1$，与 k 相距 d，故 $Z_\theta=0$。在 $p+\theta$ 行小标签不贡献，正单位只读整数，故 $B_{p+\theta}$ 也是整数。于是 $2p-S-u$ 行只能为整数加上正整数倍 a，与二值性矛盾。

本页把审核方的端点配对思路与公开计数、[相邻窄段复核](../inputs/audit/three-u.md)的同时命中分析合并。最初若直接沿用小步长结尾，会漏掉 $s=u$ 的 $B_{p+\theta}$。本页专门消去了它。
