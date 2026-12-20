# R68 · 将两处反向命中接到大步长

在 [R66 的 I 型](../../Green28-R66/proofs/weights.md) 内，$p$ 是第一枚从短端到首个小标签的距离，$S$ 是三个小标签的跨度，$D=2p+r+S$ 是整枚跨度。本页证明
$$
                 p\ge 5S+r+2,\qquad D\ge11S+3r+4\ge11S+7 .
$$
这是必要条件。未证明等号可达。本页可独立于两行极小权重的证明审核。

## 1. 还需衔接哪一段

* $U_S=1$ 时沿用 R62/ladder 的 $p\ge 11S/2+2r+2$，这里 u 的定义也改为 S 后的第一个正单位。
* $U_S=0,\ S<u<2S$ 时本批已证 $p\ge5u+2r+1$，由 $u\ge S+1$ 已足够。
* 最后取 $U_S=0,\ u\ge2S$。R53/finish 给 $p\ge2u+S$。写
$$
          u=2S+t,\qquad p=2u+S+\theta,\qquad t,\theta\ge0 .
$$
反设 $2t+\theta\le r+1$。以下是对 R62/large 两行方法的另一次推导。旧假设 $u<2S$ 在此处不成立，尤其第二个正单位的位置需重新证明。

## 2. 低段与下一单位

有 $p<3u$，所以 R53/third 给出 $L_j\ge0\ (j<p)$，$\mu=T_*=p$。对 $0\le j<2d$ 的每个 $Z_j=1$，因 $j<u-S$，都是 R54 的起点。低位会按 R54/count 要求 $[0,2e+j]$ 至少有四个单位，但 $2e+j<2S$，只有 0。故 $Z_{2e+j}=1$。若 $j<d$，同一计数的无补偿情形会在 $[0,S+e+j]$ 要求至少三个单位，仍只有 0。所以
$$
         Z_{j+\lambda}=1\quad(0\le j<d,\ Z_j=1),\qquad\lambda=d-r.
$$
由 0 起步有 $d\ge r$，R59/BASELINE 第 2 条用长端排掉 $d=r$。若 $\lambda=1$ 则逐次得到 $Z_d=1$，违反 d 禁距。故
$$
 d\ge r+2,\quad t+\theta<d,\quad (t=0\ \text{或}\ \theta<r),\qquad
 Z_\lambda=Z_{2\lambda}=1,\quad Z_{\lambda-b}=0 .
$$
最后一位如非负就和 $2\lambda$ 相距 $r+d$。下文用 $r,r+d,S-r$ 禁距时，所读 Z 指标均小于 $2S$，相应真实行低于 $2p$。反向命中用的是第一枚 U 回文和真实行的单位饱和，参见 R59/BASELINE，未反射第二枚来代替其自身。

**间隔。** 每个非零单位 $v>u$ 满足 $v\ge u+2S$。若首个 v 违背此界，则 $v<2u$ 且 $\omega=u+v-S<2u+S\le p$。令 $E=U-1$。在 u、v 处 $UL=G$ 都需距离 S 或 $2S$ 的一个 Z 前驱，而且两个距离必须不同，否则它们与 U 的镜像单位同和。故
$$
 (EZ)_\omega=(EZ)_{\omega-S}=1,\quad G_\omega\le1,\quad (EG)_\omega\ge2.
$$
由 $L=G-EG+E^2L$，在 $\omega$ 二次项只有 $(u,u)$ 可能进入，从而 $0\le L_\omega\le-1+L_{v-u-S}$。但 $G_v=1$ 已由 $U_v L_0$ 用尽，故 $L_{v-u}=0$。因 $v-u<2S\le u$，$G_{v-u}=0$，推出 $L_{v-u-S}=0$，矛盾。这个步骤没有以 $v\ge2u$ 代替刚证的不等式。

## 3. 第一处强制标记

令 $m=p-e,\ n=p-d,\ M=S+e,\ A=p+M$。使用 R54/cubic 的三阶系数差 $D_i$，见 R59/BASELINE。起点 0 取高，有补偿 $\lambda$，且 $\lambda<u-S$，故 $\Delta_M=4$。反向 $q+S,q$ 读 $Z_\lambda$，排空 $Z_{A-b},Z_{A-b-S}$，得 $G_{A-b}=Z_m$。同向 $p+e$ 读 0 处的单位，所以 $(EZ)_{A-S}=0$。每个正单位 s 使 $A-s<p$，故 $D_{A-s}\le G_{A-s}$。从 $(UD)_A=G_A-G_{A-b}+\Delta_M$ 得
$$
 1\ge4+G_A-Z_m-(EZ)_n-(EZ)_A,\qquad
                Z_m=(EZ)_n=(EZ)_A=1 .
$$
取正单位 s 使 $Z_{n-s}=1$。设 $\eta=n-2u=e+\theta<S$。

若 $s\ge u+2S$，则 $0\le n-s\le S+t+\theta-d<S$，所以 $L_{n-s}\ge1,\ Y_{n-s}>0$。若 $s=u$，由 u 禁距得 $Z_\eta=0$。因 $n-u=u+\eta<u+2S$ 且 $<2u$，
$$
  L_{n-u}=G_{n-u}-G_\eta\ge1,\quad Y_{n-u}=F_{n-u}-2F_\eta\ne0 .
$$
确实 $G_\eta=0,\ F_\eta=2Z_\theta$，而 $1\le F_{n-u}\le3$。

于是 $G_n\le1$（$Z_n=0$）已被占满，$L_n=0$。$Y_{n-s}\ne0$ 说明 $2p+n$ 的真实行非空，$W_n\ge0$，故 $L_m=0$。$G_m\ge1$，而所有正单位 $w\ge u+2S$ 只读 $L_{m-w}=Z_{m-w}=0$，因为 $m-w\le d+t+\theta<S$ 且 $Z_m=1$。所以 $L_{m-u}\ge1$。

现在即使 $s\ne u$ 也有 $Z_\eta=0$。否则 $U_u L_\eta$ 已占满 $G_{u+\eta}\le1$，且 $Y_\eta>0$，从 $0=L_{u+\eta}\ge L_{u+\eta-b}$ 得 $L_{m-u}=0$，矛盾。于是 $Z_{n-u-S}=0$，因为 $s=u$ 时用 S 禁距，$s\ne u$ 时 $L_{n-u}=G_{n-u}=0$。

置
$$
                k=m-u-S=S+d+t+\theta .
$$
若 $Z_{k-S}=1$，因 $k-S=d+t+\theta<2d$，高位给 $Z_{2e+k-S}=Z_{n-u-S}=1$。不可能。又 $Z_{m-u}=0$ 由 $Z_m=1$ 得到，故 $G_{m-u}\ge1$ 只剩
$$
                 Z_k=1. \tag{I}
$$

## 4. 第二处反向空位

设 $N=p-r,\ a_0=S-r=e+\lambda,\ A'=N+S$。重算 R57/paired 的入口，未引用其 $U_{2u}=1$ 假设。$p+e$ 读 $Z_\lambda=1$，故 $(UZ)_{A'}=0$。$a_0<S<u$，令 $K=C-UZ$，由 R54/cubic 展开
$$
 D_{A'}=W_{A'}+K_{A'}-K_{A'-b}+(P^3 Z)_{a_0}-(Q^3 Z)_{a_0-3r}
        = W_{A'}+1-0+3-1
$$
其中 $Q=1+X^d+X^S$。此处 $W_{A'}$ 只作代数系数。$K_{A'-b}$ 在小于 u 的相对下标 $d+\lambda$ 读取 $Z_{d+\lambda}, Z_{\lambda-b}$，两者为零。$P^3Z$ 剩 $3Z_\lambda$，$Q^3Z$ 于 $2\lambda$ 剩 $Z_{2\lambda}$，减 d 后的 $\lambda-r$ 由 r 禁距消去。反向 q 读 $Z_{2\lambda}$，故 $Z_{A'-b}=0$。有 $L_{A'-b}\le G_{A'-b}\le1$，第一步只需所有正单位的前驱下标小于 p。故 $L_{A'}\le-1$，从 $UL=G$ 得
$$
 1+Z_N+Z_{N-S}\le\sum_{s>0}U_sL_{A'-s}\le(EZ)_N+(EZ)_{N-S}.
$$
任一左侧标记为 1 都会使右侧同格为零，故 $Z_N=Z_{N-S}=0$。取正单位 s 使 $L_{A'-s}>0$，即有 $Z_{N-s}+Z_{N-S-s}=1$。

若 $s\ge u+2S$，则 $N-s\le S+t+\theta-r<u$，故 $L_{N-s}=G_{N-s}\ge1$。若 $s=u$，则 $N-u-S$ 与 k 相距 $r+d$，故 $Z_{N-u}=1$。此时分开处理端点。

* $t=0$ 时 $u=2S$，已经有 $Z_{N-2S}=1$，不要求 $\theta<r$。
* $t>0$ 时 $\nu=N-2u=S-r+\theta<S$。由 u 禁距得 $Z_\nu=0$。所以 $L_{N-u}=G_{N-u}-G_\nu\ge1$。

凡已得 $L_{N-s}\ge1$ 的情形，$G_N\ge1$，故也有 $Z_{N-2S}=1$。反向 $q+S$ 读此标记，得到实际空位
$$
                          (UB)_{2p-S}=0 . \tag{II}
$$

## 5. 两入口不能共存

读 $2p-S-u$。正向 $p+e$ 读到 (I)，系数行已有 a。单位 0 读零，因为 (II) 的 u 槽读同一位置。每个 $s\ge u+2S$ 只读 p 前整数，因为 $p-S-u-s\le\theta-2S<0$。故单位 u 必须补非整数 $B_{p+\theta}$。$\theta<d$，所以 $Z_\theta=1$。

现在 $U_uL_\theta=1$ 迫使 $G_{u+\theta}\ge1$。$Z_{u+\theta}=0$，其余两项相距 S，故
$$
              Z_{S+t+\theta}+Z_{t+\theta}=1 .
$$
前者距 k 为 d，只剩 $Z_j=1,\ j=t+\theta<d$。于是 $Z_{2e+j}=1$。$G_{M+j}=0$，三项分别由与 $2e+j$ 相距 d、与 j 相距 e、以及 $j-d<0$ 排除。$M+j<2S$，故 $L_{M+j}=0$。而 $c_{e+j}=h$ 使 $2p+M+j$ 行非空，所以 $L_{M+j-b}=0$。此下标恰为 $k=S+d+j<2S\le u$，违反 (I)。证毕。

## 6. $u=2S$ 的独立加强

审核侧另给了这个端点的短证。此处不再假设 $2t+\theta\le r+1$。已有 $p\ge5S$，故 L 非负到 $4S$。$L_S=1$ 强迫 $G_{3S}\ge1$，而 $Z_S=Z_{2S}=0$，故 $Z_{3S}=1$。若 0 选高，R54/cubic 第二节给 $Z_{S+d}=0$。那么 $T_u=Z_{2S}+Z_{S+d}+Z_S=0$，在 $p+u$ 处单位 u 读到 $h$，更远单位只读整数，故 $c_u=a$。在 $p+2u$ 处单位 u 读 a，而轻标签 $p+S$ 又读到 $Z_{3S}=1$，超额。只能选低，R56/low 在 0 处即给 $p\ge6u+1-S=11S+1$。端点不需用该加强来建立第 1 节所述全局结论。

**范围。** 第 2 至 5 节实际排除了 $t+\theta<d$ 且 $(t=0\ \text{或}\ \theta<r)$ 的整段。两者在 $2t+\theta\le r+1$ 下都由上文保证。越出该段时，正单位和反向标记的两次读取不再自动给同样结论。没有把此界宣称为最佳界。
