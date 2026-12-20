# 用反向空行校正真实卷积

沿 [R59 约定](../../Green28-R59/BASELINE.md) 取 I 型，$U_S=0,\ 0<x<S/2$。由 [R60](../../Green28-R60/proofs/four-u.md) 已有 $p\ge4u$。令 $\mu\le p$ 为 L 在 p 前的首个负位，无则置 p。记 $c_j=B_{p+j},\ h=1-a$。

**定理。** 对任意 p，$\mu<p$。不要求预设 $U_{2u}=1$。

## 先得到三单位和补偿

反设 $\mu=p$。令 $T=\min(p,\mu+b)$。由[公开计数](../../../three-labels/proofs/r54/count.md)和[R56](../../Green28-R56/proofs/low.md)，0 必选高且有补偿，即 $d>r,\ Z_\lambda=1$，其中 $\lambda=d-r$。故 $x<S/2=r+d<2d$。同样 $Z_x=1$ 不能选低，由[整链](../../../three-labels/proofs/switch.md)知它选高，条件 $2S+b+x<p$ 成立。于是由 [R57](../../Green28-R57/proofs/high.md) 的后两段强迫 $U_{2u}=1$。这里只需 $2u+b<\min(p,3u)$ 及 $(u,2u)$ 无其他单位，后者由 $p\ge2u+S,\ u<2S$ 及 R53 得到。

每个 p 前的正单位都消耗一次距离 S 或 $2S$ 的 Z 配对，故 p 前只有 $0,u,2u$。因为 $\lambda<d$，沿 x 从 $\lambda$ 回退至起点，补偿后再前进，给 $Z_{2\lambda}=1$（$2\lambda<S$）。前缀给 $Z_{\lambda+x}=1$。由 [R60 第一节](../../Green28-R60/proofs/four-u.md) 越过 S 的传递还给 $Z_{\lambda+2x}=1$，这里只需 $\lambda+x<S$。

## 三行的完整形式

实际 $p+x,p+u,p+2u$ 行给
$$
 c_x=c_0=h,\qquad c_u=0,\qquad c_{2u}=a .
$$
逐项说，前缀有 $Z_x=Z_{2x}=1$，$U_uc_0$ 与 $aZ_x$ 填满 $p+u$。反向 q 读 $Z_{\lambda+x}$ 使 $(UB)_{p+d+x}=0$，故 $c_{d+x}=Z_{p-e}=0$（后一项由 $U_u$ 读到）。反向 $q+S$ 读 $Z_{\lambda+2x}$ 同样给 $c_{2u-e}=0$，也有 $Z_{2u-e}=0$。后一个结论需要另作说明：若它等于 1，正向小标签 p 就在 $p+2u-e<2p$ 命中，所有小槽只读整数，必须有正的单位补量，与反向空位冲突。$Z_{2u}=Z_{2u-S}=0$ 分别由 $U_{2u}Z_0,U_u Z_x$ 的单位碰撞排除。故 $p+2u$ 只有 $U_{2u}c_0=h$ 与所求项。再有 $c_{2u-S}=0$，因 $U_uc_x=h$ 和 $aZ_{2x}$ 填满 $p+2u-S$。$Z_{p-S}=0$，否则 $U_u Z_{p-S}$ 在 $p+x$ 与小标签相撞。

令 $l_j=B_{2p-ju}$（$j=1,2$），$R_i=\sum_{s>2u}U_sB_{2p+iu-s}$，定义
$$
 A_0=R_0+l_1+l_2,\qquad A_1=R_1+l_1,\qquad A_2=R_2.
$$
在 $2p,2p+u,2p+2u$ 三行分别有
$$
 \begin{aligned}
 B_{2p}+A_0+ah&=1,\\
 B_{2p+u}+B_{2p}+A_1+ah&=1,\\
 B_{2p+2u}+B_{2p+u}+B_{2p}+A_2+a^2&=1 .
 \end{aligned}                                                    \tag{1}
$$
所以 $A_0\ge A_1\ge A_2+a(2a-1)>0$。由于 p 不是单位，当前反设下 $s>2u$ 的单位均 $>p$，故 $R_0$ 全是整数，必为 0。**不能直接将 $A_0$ 换成 $R_0$。**

## 第二组平移迫使遗漏项都为零

这是审核侧在指出初稿漏项后提出的消去。取 [R57 式 (8)](../../Green28-R57/proofs/paired.md) 的第二组
$$
 N=p-r,\qquad A=N+S=p+S-r .
$$
重核与 p 上限无关的部分。$(UZ)_A=0$ 因 $A=p+e+\lambda$，真实小槽读单位。$A-p=S-r<u$，三次读数中 $K_A-K_{A-b}=1$（$Z_{d+\lambda}=0$ 及 $Z_{\lambda-b}=0$，后者与 $2\lambda$ 相距 $r+d$），$P^3Z,Q^3Z$ 分别给 3 和 1，故 $W_A\le-2$。反向 q 读 $Z_{2\lambda}$ 排空 $Z_{A-b}$，另两项相差 S，$G_{A-b}\le1$。每个正单位 s 有 $A-b-s<p$，故 $L_{A-b}\le1$，即 $L_A\le-1$。

写 $E=U-1-X^u-X^{2u}$。所有 E 项在 A 只可能读小于 S 的 L，即 Z，由 $(UZ)_A=0$ 直接排空。在 $A-u$ 读负位。因此
$$
 -1\ge L_A=G_A-G_{A-u}+L_{A-3u},\qquad G_{A-u}=Z_{N-u}+Z_{N-S-u}\le1.
$$
用 $A-3u<p$ 即有 $G_{A-u}=1$，不需要 $N-3u<u$。无论哪一个 Z 为 1，加上反向 q 或 $q+S$ 都到 $2p-u$，故 $(UB)_{2p-u}=0$。其中 $U_0,U_u$ 两槽分别为 $l_1,l_2$。于是 $A_0=0$，与 (1) 矛盾。

这证明了首负位必存在。上述消去只在已核对的截断内成立。一般首负位以后，$L_{A-3u}$ 和 E 的修正都不能直接删掉。
