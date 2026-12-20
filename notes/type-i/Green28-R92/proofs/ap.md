# R92　跨 S 的连续标记及七个禁整除

更长的前缀另见[网格页](grid.md)。本页在 [R91 的四倍范围](../../Green28-R91/proofs/four.md) 及 [R90 的双读数](../../Green28-R90/proofs/twice.md) 上，独立整理审核侧 [division](../inputs/current/division.md)、[prefix](../inputs/current/prefix.md) 所用的推进，并处理 $\delta=S+r$ 本身。

## 1　最早的方向 2

只要 $0<\delta<g$，对每个 $i<g$ 都可用三行置换，因为 $i+v<4g$。方向仅在 $Z_i=1$ 时定义。对 R90 双读第一节中的 t，只要 $t+\delta<g$，两处远行就都低于 $4g$，且 $V<3g$。最早方向 2 的 t 满足两个低零位，故
$$
                         t+\delta\ge\min(g,2e).                              \tag{7}
$$
若 $\delta<S+e$，还必有
$$
                         t+2\delta\ge g.                              \tag{8}
$$
确实反设严格小于，按 R90 第二节再用一次，所需的三个较早指标 $t+\delta-3S,t+\delta-S-e,t+\delta-2S-e$ 均小于 t，且它们调取的最高置换起点都小于 g。两次前提俱全，矛盾。只用第一节时，(7) 对 $t+\delta\ge g$ 不作加强，但若 $\delta<2e$，仍保证原点为方向 1。

## 2　从一个缺标点读出方向 2

设 $0<\delta<2e,\ \alpha=t+\delta<2S,\ Z_t=1,\ Z_\alpha=0$。假定 t 的三行取方向 1，且 $G_\alpha=0$。则
$$
                i=g+\alpha-3S\ge0,\quad Z_i=1,\quad \sigma(i)=2.      \tag{9}
$$
这里容许 $t\ge g$。因 $t<2S$，$G_t=1$，若 $t-g\ge0$ 则该指标小于 S 且 $Z_{t-g}=0$，故仍有 $L_t=1$ 和三行置换。

同 R90 记 $A=g+t,\ V=2g+\alpha,\ C=g+\alpha$。$V<4g$。若 $L_V<0$，则[负串](../../Green28-R91/proofs/beyond.md)强制 $G_{V-2g}>0$，矛盾。$G_V=1$ 已由 $L_t=1$ 用尽，故 $L_V=L_C=0$。在 $C<3g$ 处 $L_\alpha=L_{t-g}=0$，故 $G_C=0$。

取 $\omega=g+V-S<4g$。两个方向标记 $Z_{A-S}=Z_{V-2S}=1$ 排掉 $G_\omega$ 的首、中两格。$G_{t-S}=L_{t-S}=0$，故 $L_{A-S}\ge1$。若 $L_{V-S}>0$，则 $L_\omega<0$，由负串知 $G_{\omega-2g}=G_{C-S}>0$。否则因 $V-S<3g$ 得 $L_{V-S}=0$，故 $G_{V-S}\ge1$ 迫 $L_{C-S}>0$。两种情况均只剩 $Z_{C-3S}=1$。看 $i+S<g$ 的置换，g 行已用首格 $Z_{V-2S}$，若 i 取方向 1 又会占末格，得 (9)。

## 3　推进

若 $0<\delta<S$，则
$$
             Z_{m\delta}=1\qquad(0\le m\delta\le 2S-\delta).         \tag{10}
$$
若有首缺标 $\alpha=t+\delta$，此前的每个标记 y 均有 $L_y=1$，从 0 起方向 1 连续保持。因为 $Z_{v+y-2S}=1$ 与 $Z_{g+y+\delta-2S}$ 差 g，下一标记不能取方向 2。这里 $v+t\le2g+2S-\delta<4g$，故沿途不需要 $t<g$。

若 $G_\alpha>0$，只可能 $Z_{\alpha-S}=1$。它的下标加 $\delta$ 至多 S，严格小于 g 和 $2e$，由 (7) 必方向 1。于是 $Z_{C-2S}=1$ 与 $Z_{V-2S}$ 差 g，不成立。故可用 (9)，而 $i+2\delta\le g-S+\delta<g$，违反 (8)。

由此以及短端早段禁位，
$$
           \boxed{\delta\nmid r,d,r+d,e,S-r,S,S+r.}                 \tag{11}
$$
这里逗号列出的每一个数都不能被整除。早段 $Z_r,Z_{r+d},Z_{S+r}=0$ 均由反向轻标签对短端原点的交叉排斥，$Z_{S-r}=0$ 由反向 q 配 $S-r$ 与短端 $p+S$ 配 0。$d,e,S$ 是同端禁距。对任何小于 S 的目标若能整除，(10) 已矛盾。若 $\delta=S$，原点方向 1 使 $Z_{g-S},Z_{v-2S}=Z_{2g-S}$ 同时为 1，也不可能。

若 $\delta$ 真整除 $S+r$，则 $\delta\le(S+r)/2<S$。除最后一步外其余倍数均在 (10) 内。最后一步取 $\alpha=S+r$，因 $Z_r=0$ 而 $G_\alpha=0$，由 (9) 得 $i+2\delta\le g-S+2r=g-2d$，仍然矛盾。

## 4　目标自身 $\delta=S+r$

原点为方向 1，且 $G_{S+r}=0$。由 (9) 得方向 2 位 $i=g+\delta-3S$。这里
$$
           i+\delta=g-2d,\qquad i+2\delta=g+3r,\qquad
           i-2b+2\delta=g-r .
$$
故 (8) 排除一切不超过 $i-2b$ 的方向 2。还须看中间的 b 步。对 $t=i$ 或 $i-b$ 若为方向 2，$t+\delta<g$，且
$t-3S,t-S-e,t-2S-e$ 均严格小于 $g-2\delta=i-3r$，因为 $S+e>3r$。所以这三处若有标记必为方向 1，按 R90 第一节有两出口。

第一处 $t=i$ 走第二出口会给 $Z_{i+\delta-2e}=Z_{g-2S}=1$，与 $Z_{g-S}=1$ 冲突。只好 $i-b$ 也是方向 2。在该处第二出口需要 $Z_{g-2S-b}=1$。实际 $2p+g$ 行由 $Y_0=1$ 激活，故 $0=L_g\ge L_{g-b}=G_{g-b}$，排除这格。故 $i-2b$ 仍须为方向 2，矛盾。任一所需下标为负时直接违反标记为 1。

## 5　最低可能余量

对模数 $1,\ldots,5$ 的全部 $r,d$ 剩余类，(11) 至少一项为零，见[独立检查](../check.py)。若 $v\ge3g$，也有 $v\ge2g+6$（$g>S\ge4$，若 $g=5$ 只能 $r=d=1,\ S=4$，但 $G_g\ge L_0=1$ 只剩 $Z_{g-S}=Z_d=0$，矛盾）。故得到全部 I 型的 $v\ge2g+6$。不能仅据此断言余量 6 确可实现。
