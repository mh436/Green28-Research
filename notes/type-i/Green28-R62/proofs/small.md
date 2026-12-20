# 小步长的分流和单位定位

沿 [R59](../../Green28-R59/BASELINE.md) 的 I 型，$U_S=0,\ x<S/2$。由 [R60](../../Green28-R60/proofs/four-u.md) 已有 $p\ge4u$。另按 R53 有 $\mu\ge\min(3u,p)$。在 $[0,2u)$ 除 0、u 外无单位，因 $t<2u$ 给 $t+x<p$。$Z_x=Z_{2x}=1$。

## 一、首负位以前的计数可延到 T

令 $T=\min(p,\mu+b)$。即使不知 $U_{2u}$，**$[0,T)$ 也至多容纳三个单位**。对任意其中的正单位 s，$U_sB_{2p}>0$ 迫使 $W_s\ge0$。由于 $s-b<\mu$，有 $L_s\ge0$。每个正单位 t 使 $s-t<\mu$，所以 $G_s=(UL)_s\ge1$。$Z_s=0$，迫使 $Z_{s-S}$ 或 $Z_{s-2S}$ 为 1。若两次占用相同距离 j，反射单位 $U_{D-s}$ 与 $Z_{s-j}$ 将在 $D-j$ 碰撞。故正单位至多两个。这里没有断言 L 在整个 $[0,T)$ 非负。

## 二、没有 $2u$ 时必转低

本节用[审核侧低位证明](../inputs/low.md)，重核 $x\ge2d$ 及单位窗口。若 $Z_b=1$，取 $k=0$。否则 [R54 起点](../../../three-labels/proofs/r54/first.md) 给 $Z_{2e}=1$。因 $2e<2u$，仅 u 可能修正，在非负位置 $2e-u=b-x$ 由单位碰撞知 $Z_{b-x}=0$，故 $L_{2e}=1$。在 $u+2e<3u$，$Z_{u+2e}=0$，而 $UL$ 至少为 1，得到
$$
                         Z_{2e+x}+Z_{b+x}=1.
$$
若 $Z_{2e+x}=1$，令 $J=2e+x<2u$。$J-u=b$，故 $L_J=G_J\ge1,\ Y_J=F_J-2F_b>0$（$F_b=G_b=0$）。在 $u+J=2u+b<3u$，$G_{u+J}\le1$，单位 u 已读 $L_J$，故 $L_{u+J}=0$。同一单位使实际行非空，得 $W_{u+J}\ge0$，所以 $L_{2u}=0$。但 $L_u=0,\ G_{2u}\ge Z_{2x}=1$，必有 $U_{2u}=1$。因此若 $U_{2u}=0$，只能 $Z_{b+x}=1$，取 $k=x$。

## 三、完整卷积给出实际距离

令 $J=2e+k,\ A=p+J$，$\sigma=0$（$k=0$）或 1（$k=x$）。当 $k<2d$ 时 [R56](../../Green28-R56/proofs/low.md) 给 $\Delta_J=6+\sigma$。当 $k=x\ge2d$ 时不能直接套用。此时 $r>d$，$2S\le J<2u,\ J-u=b,\ J-2S=x-2d$。以 $K'_i=(C-UZ)_{p+i}$ 记短端系数。$K'_J,K'_{b+x},K'_{S+x},K'_x$ 都由真实小项读单位而为 1。多出的 $K'_{x-2d}=0$，因为 $Z_{x-2d}=0$（与 $b+x$ 相距 S）且 $x-2d<e$。分母修正扣掉 $K'_b-K'_0=-1$，故 HK 项为 1。$P^3Z$ 原位读 $3Z_{b+x}+3Z_x=6$，下移 u 只读 $Z_b=0$。$Q^3Z$ 原位 $S-r+x$ 减 $0,d,2d,S,S+d,S+2d$ 都与 x 相距 $S-r,r+d$ 或 r，减 $3d$ 与 $b+x$ 相距 $r+d$，下移 u 后下标为负。涉及的交叉行低于 $2p$。所以仍是 $\Delta_J=7$。具体展开亦见[审核侧逐项式](../inputs/low.md)。

由 [R54/count 式 (4)](../../../three-labels/proofs/r54/count.md) 及上述四个真实小项，两个扣项至多各 1，$[0,A-T]$ 至少包含 $4+\sigma$ 个单位。$T=p$ 不可能，因为 $J<2u$。第一节证明其中至少 $1+\sigma$ 个必须在
$$
       [\mu+b,\ p+S+k-\mu]\subset(0,p).
$$
故两支分别给
$$
\begin{array}{ll}
 Z_b=1: &p\ge2\mu+b-S\ \ge5u+b+x,\\
 Z_b=0,\ U_{2u}=0: &p\ge2\mu+b-S-x\ \ge5u+b.
\end{array}
$$
第二式右端还可加 1，因为闭区间中有两个不同整数。第一式同样强于 $5u+b$。因此
$$
          \boxed{U_{2u}=0\quad\Longrightarrow\quad p\ge5u+b+1.}
$$
这也是实际单位位置数的限制。上述窗口上端低于 p，反射后不交，第一枚至少有 $8+2\sigma$ 个大概率位置。

## 四、有 $2u$ 时

[R61](../../Green28-R61/proofs/delay.md) 给 $p\ge\mu+b+\min(r,d+2x)$ 且 $\mu<p$。用 [R58 纸证](../../Green28-R58/proofs/four.md) 直接得 $\mu\ge4u$。纳入[重放的外部有限状态检查](../../Green28-R61/inputs/column.md) 则有 $\mu\ge8u$，故这一支也满足 $p\ge5u+b+1$，并有更强的 $p\ge8u+b+\min(r,d+2x)$。[本轮的直接五层证明](five.md)已可将这一支的纯纸证界提高到 $5u+b+\min(r,d+2x)$。若使用[外部整数核查](nine.md)再得 $9u+b+\min(r,d+2x)$。首负位本身与下一单位的间距仍需满足 R61 的约束。
