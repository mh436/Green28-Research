# R95　跨过 $2e$ 的原点与端点

沿用 [R90 双读](../../Green28-R90/proofs/twice.md) 和 [R91 四倍界](../../Green28-R91/proofs/four.md)。实际分解满足 $v=2g+\delta<3g,\ \delta>0$。本页不假设 $\delta<2e$。

## 一　放宽第二次读取

若某个方向 2 标记 t 满足 $t+2\delta<g$，且 $\delta<2S+e$，则取最早的这样的 t。第一次双读所需 $\nu=3g+t+\delta-e<4g<p$，其它远行亦然。第一出口要求更早方向 2，故令 $t'=t+\delta$，第二出口给
$$
             Z_{t'}=Z_{t'-2e}=1,\qquad\sigma(t')=2.
$$
现在 $Z_{t'-S-e}=0$ **直接由** $Z_{t'-2e}=1$ 禁差 $S-e=d$。因此不要求 $t'-S-e<t$。其余 $t'-3S,t'-2S-e$ 在 $\delta<2S+e$ 时仍早于 t，按原双读合用方向 1 即得 $G_{t'-S}=G_{t'-e}=0$。若放至 $\delta<3S$ 而 $\delta\ge 2S+e$，后一个不一定早于 t，故此处只取
$$
        \boxed{\delta<2S+e,\quad t+2\delta<g\ \Longrightarrow\
                  t\text{ 不可能是方向 2 标记}.}                   \tag{3}
$$
第二次使用的最高行 $3g+t+2\delta-e<4g$。第一出口与 $Z_{t'-2e}$ 差 S，第二出口要求 $T_{t'-e}=0$，都不成立。包括 $t'-2e=0$ 的边界。

## 二　对所有余量的原点分流

若 0 为方向 2，第一次双读始终适用，$\delta<g$ 足够。因此
$$
    Z_\delta=Z_{\delta-2e}=Z_{g+\delta-2S}=1,\qquad
    \delta\ge 2e,\qquad\sigma(\delta)=2.                             \tag{4}
$$
若 $0<\delta<2S+e$ 还须有 $2\delta\ge g$。

若 0 为方向 1，记 $C=g+\delta$。在 $v<3g$ 处 $G_v=1$ 用末格，v 读 $L_0=1$。故 $L_C=L_v=0$，从而
$$
               G_\delta=G_C=Z_{C-S}.
$$
这里 $Z_C=0$ 因正单位差 $v-g$，末格与 $Z_{v-2S}$ 差 g。若 $Z_{\delta-S}=1$，中格也为 0，违反等式。若 $Z_{\delta-2S}=1$，则 $Z_{C-S}=1$，且 $j=\delta-2S$ 只能是方向 2，否则 $G_{g+j+S}$ 首格和末格同时命中，违反 $j+S<g$ 的置换。若 $G_\delta=0$，仍有
$$
             i=g+\delta-3S\ge0,\qquad Z_i=Z_{2g+i}=1.             \tag{5}
$$
确实 $\omega=g+v-S<4g$，$G_\omega\ge L_{g-S}\ge1$，首、中格与 $Z_{g-S},Z_{v-2S}$ 分别差 v、g，只剩末格。若 $L_{v-S}>0$，则 $L_\omega<0$，负串给 $G_{C-S}>0$。若 $L_{v-S}=0$，则 $G_{v-S}\ge1$ 也迫 $L_{C-S}>0$。用 $G_C=0$ 仅余 $Z_i$。这个分流无须 $i<g$。

## 三　更长的一步

若 $\delta<2S$，总有 **$Z_\delta=1$**。方向 2 已由 (4) 处理。方向 1 若缺标，只有 (5)。此时 $i+S<g$，且 $Z_{g+i+S}=Z_{v-2S}=1$，所以 i 为方向 2。若 $i-3S$ 有标记，它满足 $i-3S+2\delta=g+3\delta-6S<g$，由 (3) 是方向 1。经两个 S 窗得 $Z_{g+i-S}=1$，与 i 的方向冲突。故 $G_{i-S}=0$。在 $k=g+i-S$ 有 $L_k>0$，且 $k+v=4g+2\delta-4S<4g$。k 中格占用，$k+v$ 首格因 $Z_{v+i-S}=1$ 禁 g，故 $k+g$ 首格必占用，与 (5) 的 $Z_{2g+i}$ 差 S，矛盾。

若 $\delta=2S$，方向 2 会令 $G_\delta$ 两外格同占，方向 1 则 $j=\delta-2S=0$ 也必须是方向 2。因此
$$
                  \boxed{\delta\ne 2S.}                            \tag{6}
$$
若 $\delta>2S$，(5) 中 $i+S$ 已超过 g，并且 $k+v>4g$，两处都不能照搬第三节。此时第二节的实际分流仍可用。
