# R90　第二方向只须试移两次

沿用 [R89 的约定](../../Green28-R89/proofs/entry.md)，但本页反设 **$v=2g+\delta,\ 0<\delta<g$**。$g>S,\ S=e+d,\ e=b+d,\ b=2r$，且 $3g<p$，小于 $3g$ 的单位只有 $0,g,v$。低三行置换先限 $i<g-\delta$。记
$$
 A=g+t,\quad V=v+t,\quad C=g+\delta+t,\quad \alpha=t+\delta=C-g,\quad
 \omega=g+V-S,\quad \nu=g+V-e.
$$
本页用[越界引理](../../Green28-R91/proofs/beyond.md)在 $0\le n<\min(p,4g-S)$ 给 $G_n\ge L_{n-v}$。普通坐标中 $c_j=B_{p+j}$，$j<g$ 时 $T_j=1$ 等价于 $c_j=h$，否则为整数，负 j 也照此约定。

## 一　一次读数的两个出口

若 $Z_t=1$ 取方向 2，即 $Z_{A-2S}=Z_{V-S}=1$，且
$$
  \alpha<g,\qquad \nu<\min(p,4g-S),\qquad
  G_{t-S}=G_{t-e}=0,                                                \tag{1}
$$
则下列至少一项成立。
* $Z_{t-b}=1$，且它也取方向 2。
* $Z_\alpha=Z_{\alpha-2e}=1,\ Z_{C-2S}=1,\ T_{t-e}=0$。

证明如下。由 (1) 得 $T_{t-S}=0$，且 $L_{A-S}=G_{A-S}\ge1$。在 $\omega$ 用越界引理，首、中格分别因 $Z_{V-S},Z_{A-2S}$ 禁掉，故 $Z_{\omega-2S}=1$。在 $2g+t-S<3g$ 处有 $G_{2g+t-S}\ge L_{A-S}$，中格因 g 禁差，末格因与 $Z_{\omega-2S}$ 差 $v-g$ 禁止，故首格为 1。这里扣 v 读的是 $t-S-\delta$，只用其非负。实际 $p+2g+t$ 行已有 a，给 $c_A\le h$。在 $p+A$ 行 g 读 h，v 及其后只读整数，必 $T_A=1$，故 $Z_{A-e}=1$。

再以 $L_{A-e}=G_{A-e}\ge1$ 在 $\nu$ 调用越界引理。首格因 v 禁差，末格与 $Z_{\omega-2S}$ 差 d，故 $Z_{\nu-S}=Z_{\omega-e}=1$。实际 $p+\omega$ 行有 a 及 v 的 $c_{A-S}=h$，所以 $c_{V-S}=0$。在 $p+V-S$ 已有 a，v 读整数，故 $c_{C-S}=h$。又 $C<v$，所以 $p+C-S$ 除自身最多 g 给非整数且仅能给 h。由此
$$
                 T_{C-S}=1,\qquad T_{\alpha-S}=0.                 \tag{2}
$$
所有用到的 $p+i$ 行均有 $i<p$，相对指标不小于 $3g$ 的两处只用实非负性。

在 $G_V=1$ 处 v 已读 $L_t=1$，故 $L_V=L_C=0$ 及
$G_C=G_\alpha=Z_\alpha$。$Z_C=Z_{C-S}=0$ 由单位差 $v-g,g$ 禁止，故 $Z_{C-2S}=Z_\alpha$。在 $p+V$ 行已有 $a+h$，故 $c_C=0$。回读 $p+C$，得到 $T_C=T_\alpha$。分两种情况。

* $Z_\alpha=0$。由 (2) 仅余 $Z_{C-S-e}=1$，故 $T_{C-e}=1$，且 $T_C=0=T_\alpha$。若有 $Z_{\alpha-2e}=1$，则 $F_\alpha>0$，实际 $2p+\alpha$ 行非空使 $L_\alpha\ge L_{\alpha-b}\ge1$，矛盾。由 (2) 合得 $T_{\alpha-e}=0$。
* $Z_\alpha=1$。此时 $T_C=T_\alpha=1$，必有 $Z_{C-e}=1$，故 $T_{C-e}=1$。又 $Z_{\alpha-e}=0$，由 (2) 得 $T_{\alpha-e}=Z_{\alpha-2e}$。

所以两种情况均有 $F_C>0,\ c_{C-e}=h(1-T_{\alpha-e})$。在 $p+\nu$ 行已有 a，故 $c_{V-e}\le h$。若 $T_{V-e}=0$，则 $p+V-e$ 行三个普通槽 $c_{V-e},c_{C-e},c_{t-e}$ 的非整数贡献各至多 h，其余为整数。由 $3h<1$ 所有非整数贡献都须消失。于是 $T_{t-e}=0,\ T_{\alpha-e}=1$，只能是第二出口。

若 $T_{V-e}=1$，由 $Z_{V-S}=1$ 必 $Z_{V-2e}=1$。因 $C<2g,F_C>0$ 及 v 读到 $Y_t=F_t>0$ 对应的正系数，$W_C,W_V\ge0$，故 $L_{C-b}=L_{V-b}=0$。读 $V-b$ 得 $1\le G_{V-b}=G_{t-b}$。在 $t-b$ 的低三行中，v 行用中格，g 行首格因 $Z_{A-e}$ 禁距 d 不能用。故 g 行用末格，首行用首格，给出第一出口。

## 二　最早第二方向与下一步

取最早的方向 2 标记 t。对任何 $0\le j<t$ 的标记，若 $j+2S<g-\delta$，则方向 1 强制 $Z_{g+j-S}=Z_{g+j+2S}=Z_{v+j-2S}=Z_{v+j+S}=1$。只读后一个 S 窗时仅需 $j+S<g-\delta$。

若 (1) 的两个范围条件成立，另外两个零位自动满足。$G_t=1$ 排除 $Z_{t-S},Z_{t-2S}$，若有 $Z_{t-3S}$ 则 $Z_{A-S}=1$ 矛盾。$Z_{t-e}=0$ 由禁距，$Z_{t-e-S}$ 会使 $Z_{A-e-2S}=1$，$Z_{t-e-2S}$ 会使 $Z_{V-e-S}=1$。这里各自所需的最后窗口均低于 $g-\delta$（下一段另给严格余量）。

第一出口与最小性矛盾，故 $Z_\alpha=Z_{\alpha-2e}=Z_{C-2S}=1$。特别 $\alpha\ge2e$。若
$$
 \delta\le S,\qquad t+2\delta<g-2d,\qquad
                     3g+t+2\delta-e<p,                            \tag{3}
$$
则在 $t'=\alpha$ 又有方向 2。对第二步，$G_{t'-S},G_{t'-e}$ 同样为 0，因为需调用方向 1 的三个指标为 $t'-3S,t'-e-S,t'-e-2S$，均严格小于 t。$t'-e-S$ 只需本身的方向 1；$t'-e-2S$ 需要一次后移 S，$t'-3S$ 需要两次，均在 $g-\delta$ 以内。

然而 $T_{t'-e}=1$ 由 $Z_{t'-2e}=1$，排除第二出口。第一出口也不可能，因 $t'-b$ 与 $t'-2e$ 恰差 S。所以 (3) 下最早的方向 2 不存在。此处不需要 $\delta<b$，也未要求 $\delta$ 整除任何固定距离。
