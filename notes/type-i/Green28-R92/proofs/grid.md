# R92　同一支撑上的两种平移

条件和记号见[联合报告](../R92_REPORT.md)。本页采用审核方的[首次缺标证明](../inputs/current/fullprefix.md)及[混合步长](../inputs/current/grid.md)，复核后再加三重平移和 $2d$ 禁位。只讨论 $0<\delta=v-2g<g$。令 $x=g-S$。

## 1　方向 1 的一步

设 $\delta<2e$，则 0 取方向 1。用[最早方向的两条限制](ap.md) (7)、(8)。若 $Z_t=1$ 且 $t+\delta<2S$，则 $t<2S<2g,\ t+v=2g+t+\delta<4g$，有 $L_t=1$ 及三行置换。即使 $t\ge g$，也有 $0\le t-g<S$，且 $Z_{t-g}=0$。若 t 在方向 1，则
$$
                  Z_{t+\delta}=1 .                               \tag{17}
$$
复核如下。写 $\alpha=t+\delta,\ A=g+t,\ V=v+t,\ C=V-g,\ i=C-3S$。无论下一格是否有标记，
$$
                   Z_{t+x}=Z_{t+2x+\delta}=Z_{t+3x+\delta}=1.     \tag{18}
$$
前两项为 $Z_{A-S},Z_{V-2S}$。在 $\omega=g+V-S<4g$ 处，$G_{t-S}=0$ 使 $L_{A-S}\ge1$，从而 $G_\omega\ge1$。首格、中格被前两项分别以 v、g 禁止，得到第三项 $Z_{\omega-2S}=Z_{2g+i}=1$。

若 $Z_\alpha=0$，则 $G_C=0$。首、末格因差 $v-g,g$ 为零。若 $Z_{\alpha-S}=1$，中格也因差 g 为零。否则 $G_\alpha=0$，按[等差页](ap.md)第 2 节，负串排掉 $L_V<0$，得 $L_C=L_\alpha=L_{t-g}=0$。这一区分避免在 $\alpha\ge S$ 时把中格直接抹去。

$L_{V-S}>0$ 时 $L_\omega<0$，故 $G_{C-S}>0$。否则 $V-S<3g$，由 $G_{V-S}>0$ 及 $L_{t-S}=0$ 同得 $G_{C-S}>0$。于是 $Z_i=1$，且 $0\le i<g-S$。在 $i+S$ 的置换中，g 行用首格 $Z_{V-2S}$，故 i 只能取方向 2。

若 $Z_{i-3S}=1$，则 $(i-3S)+2\delta=g+\alpha-6S+2\delta<g$，由 (8) 它是方向 1。连续两个 S 窗迫使 $Z_{g+i-S}=1$，与 $Z_{g+i-2S}=1$ 矛盾。因此 $G_{i-S}=0$。取 $k=g+i-S$，则 $L_k=G_k>0$，且 $k<2g,k+v=4g+\alpha+\delta-4S<4g$。k 用中格，$k+v$ 首格与 $Z_{v+i-S}$ 差 g，故用末格。于是 $Z_{2g+i-S}=1$，与 (18) 第三项冲突。证得 (17)。

## 2　网格与额外标记

令
$$
 \mathcal P=\{nx+m\delta:n,m\ge0,\ nx+m\delta+\delta<2S\}.
$$
其中每点 t 都有标记且是方向 1。由 0 归纳，步长 x 用 (18)，步长 $\delta$ 用 (17)。若下一步还在 $\mathcal P$，对 x 步，下一点 v 行中格与原 v 行末格差 g。对 $\delta$ 步，下一点 g 行末格与原 v 行末格差 g。两者都禁止换向。这就给出了更远的同支撑结论
$$
 \boxed{\mathcal P+\{0,x,\delta,2x+\delta,3x+\delta\}\ \subseteq\ \operatorname{supp} Z .} \tag{19}
$$
最后四项只要求出发点可用，不把这些远点又当作新的起点。特别是所有 $m\delta<2S$ 都被迫出现。末点等于 $2S$ 时，第 1 节的 $G_\alpha$ 有 $Z_0$ 的补项，不能照抄。

(19) 的最大指标小于 $3x+2S=3g-S$。任意两点的正差不得为
$$
                r,d,r+d,e,S-r,S,S+r,\quad g,v-g,v .
$$
前三类交叉读数均在 $2p$ 以下，因为即使给较大点再加 $S+r$，也小于 $3g+r<4g<p$。用同一份短端 B 的反射排斥，方法见 [R90](../../Green28-R90/proofs/critical.md) 及 [R92](ap.md)。从来不要求 B 的另一端等于这一端。例如 $r=8,d=13,g=53,\delta=12$ 时，单独考虑步长 11 和 12 都不整除七个禁距，但 11 和 24 同时是标记，差 13 不可行。

## 3　独立禁位

不要求 $\delta<2e$，总有 $Z_{2d}=0$。在 0 与 S 的两套置换中，$L_0=L_S=1$，使 $L_g=L_{g+S}=0$。这里 $S+v<4g$ 且 $g+S<2g$。由 $Y_0=1,Y_S=F_S>0$，实际两行 $2p+g,2p+g+S$ 非空，故
$$
                L_{g-b}=L_{g+2d}=0 .
$$
因 $g-b<g$，有 $G_{g-b}=0$。若 $Z_{2d}=1$，则 $G_{g+2d}$ 的首格与其差 g，余格在 $G_{g-b}$ 中，故为零。但它至少要读 $L_{2d}=1$，矛盾。

故当 $Z_t=1,\ 0\le t<2d$ 且 t 为方向 1 时，$\delta<2e$ 禁止 $\delta\mid(2d-t)$。特别在全部反设区间，
$$
 \boxed{\delta\nmid r,d,r+d,e,S-r,S,S+r,2d.}                         \tag{20}
$$
因为八项均小于 $2e$。末项是与原点比较的单个禁位，不在这里宣称任意两个 Z 的差都不能是 $2d$。
