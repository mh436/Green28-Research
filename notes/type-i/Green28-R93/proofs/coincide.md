# R93　等步长的整段检验

由 [R92 记号](../../Green28-R92/R92_REPORT.md)取 $0<x=g-S=\delta=v-2g<S$。在这一整族有
$$
 Z_{m\delta}=1\quad(0\le m\delta<2S+3\delta),\qquad
 Z_{S+d+2\delta}=0,\quad Z_{S+d+3\delta}=1.                      \tag{1}
$$
后两式由[第一读数](first.md)而来。前式用 [R92 网格 (18)](../../Green28-R92/proofs/grid.md)。对每个 $t=m\delta\ge0,\ t+\delta<2S$，在方向 1 有 $Z_{t+\delta},Z_{t+3\delta},Z_{t+4\delta}$ 都是 1。最初 $0,\delta,2\delta$ 由连续前缀给出，3、4 倍由 $t=0$ 给出。每一更大倍数减去四倍恰在所需范围。

因此 $\delta\nmid S+d$。而对七个禁距 $H\in\{r,d,r+d,e,S-r,S,S+r\}$，只要
$$
                       0\le S+d\pm H<2S ,
$$
取到范围的该数都不是 $\delta$ 的倍数。否则和 $Z_{S+d+3\delta}$ 同时读到相差 H 的标记。两位置均低于 $2S+3\delta$，加上 $S+r$ 仍小于 $4g<p$，可用交叉禁距。这里没有把 $2d$ 误作任意两点的禁差。

**应用于 6。** 只需处理 $S>6$，因 $6\nmid S$、$r\ne d$。模 6 的六对剩余类由 R92 给出。

| $(r,d)\bmod 6$ | 被迫为 6 的倍数 | 冲突 |
|---|---|---|
| $(3,2),(3,4)$ | $S+d$ | (1) 的零位 |
| $(3,1),(3,5)$ | $S+d-r$ | 与 $Z_{v-e}$ 差 r |
| $(1,1),(5,5)$ | $S+d+r$ | 与 $Z_{v-e}$ 差 r |

表中两种带符号的数均在 $[0,2S)$。因此等步长的 6 整支排除。对 $x>6$，审核补论 [combined](../../Green28-R100/inputs/review/combined.md) 用另一格的实际补量，排掉后四对。那一格在本页恰为零。
