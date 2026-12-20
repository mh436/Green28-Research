# R94　从完整低段到任意远的首单位

在 R92 实际区间令 $x=g-S,\ 0<\delta=v-2g<\min(g,2e)$。先假定
$$
                       \delta\mid b,\qquad \delta\mid (S+e).       \tag{2}
$$
本页证明 $x\bmod\delta$ 必须避开 $0,\pm r,\pm d,\pm(r+d)$。这对任意 $g>S$ 适用。

由 (2) 得 $\delta\mid 3d,\ \delta\mid S+d$，而 $\delta\nmid d$。于是早期 Z 中方向涉及的三列沿模 $\delta$ 分别相差阶三的 d。先证明
$$
                 Z_j=1\qquad(0\le j<g,\ \delta\mid j).
$$
$j<2S$ 由 R92 完整前缀。若 $2S\le j<g$，则 $Z_{j-b}=Z_{j-S-e}=1$ 由归纳。后者使 $F_j>0$，故 $W_j\ge0$，于是 $G_j\ge G_{j-b}\ge1$。中格 $Z_{j-S}$ 被同一 $Z_{j-S-e}$ 禁差 e，末格 $Z_{j-2S}$ 被它禁差 d，只剩首格。注意这里 $j-3S$ 可能已有标记，没有继续使用 R92 的首次缺标截断。

由原点方向 1，有 $Z_x=1$。取 $H\in\{r,d,r+d\}$。若 $x+H$ 是 $\delta$ 的倍数，则它小于 g，和 x 同时有标记，禁距矛盾。若 $x-H$ 是非负倍数同理。若 $x<H$ 且 $H-x$ 是倍数，取 $j=H-x$。因为 $0\le j\le S/2,\ \delta\le b<S$，故 $j+\delta<2S$。由 [R92 式 (18)](../../Green28-R92/proofs/grid.md) 得 $Z_{x+j}=Z_H=1$，仍矛盾。

若 $\delta\mid x$，且 $x\ge b$，则 $Z_{x-b}=1$，与 $G_{g-b}=0$ 冲突。若 $0<x<b$，取 $j=b-x\in(0,b)$。该标记处 $G_{g+j}=1$ 已由 $L_j=1$ 用尽，因此 $L_{g+j}=0$；$Y_j>0$ 迫 $L_{g+j-b}=0$，但 $g+j-b=S,\ L_S=1$。矛盾。

因此若 $\delta=6,\ (r,d)\equiv(3,2),(3,4)\pmod6$，由 $b=2r,\ S+e=2b+3d$ 得 (2)。但 $0,\pm r,\pm d,\pm(r+d)$ 已覆盖模 6 每种剩余类，整段不可能。此步不依赖 x 的大小。一般模数中未被七个剩余类覆盖的值需另查。
