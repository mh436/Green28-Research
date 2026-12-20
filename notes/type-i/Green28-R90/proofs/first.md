# R90　正余量的第一次换向

上批 ZIP 核对为 `efa55c8ad149f321e1440a1ae93f609cca0fc6dca29752c56a50eced021b76e5`。只在 $g>S,\ 2g<v<3g,\ p>3g$ 的实际 I 型工作，沿用上一批短端记号。置 $\delta=v-2g>0,\ \Delta=g+\delta$。低三行置换的直接范围是 $0\le t<g-\delta$。

**第一步。** 对 $Z_t=1,\ 0\le t<S-\delta$ 还有 $t<g-\delta$。记 $A=g+t,V=v+t,C=g+\delta+t,\alpha=t+\delta$。在 $n=g+V-S<3g$，G 的首、中两格由 t 的互补方向排空，故 $G_n\le1$。$L_{A-S}=G_{A-S}\ge1$，于是 $Z_{n-2S}=1,\ L_{V-S}=0$。因 $G_{V-S}\ge1$ 得 $G_{C-S}=L_{C-S}=1$，这里 $C-S<g$，且 $G_n=1$ 与 $G_{V-S}$ 共享的单位差不允许重复列。更直接地，$G_{C-S}\ge2$ 会同时占两外格，而 $G_{V-S}=G_{C-S}$ 同样须占两外格，违反差 g。

$G_V=1$ 已由 $L_t=1$ 用尽，故 $G_C=L_\alpha=Z_\alpha$，其中 $Z_C=0$ 由差 $\Delta$。两式相减即
$$
                Z_{t+\delta}+Z_{t+g+\delta-3S}=1 .
$$
若第一项为 1 且 $\alpha<g-\delta$，则 $\alpha$ 与 t 同向。事实上 $G_{C-S}$ 用首格或中格恰按 $\alpha$ 取 1 或 2，而 $G_{V-S}$ 用中格或首格恰按 t 取 1 或 2，二行同列禁止。在 $\delta=1$ 时，只要第二项一路不选，便遇到由 $Z_0=1,Z_d=0$ 给出的停止。故必有某 $0\le t<d$ 在连续前缀末端选第二项。尚须单查此项及负下标，不能把这里的 $+\delta$ 换成上批的 $-B_0$ 再假定指标变小。
