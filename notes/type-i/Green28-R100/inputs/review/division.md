# 起点进位与额外禁距

设 $0<\delta=v-2g<g$，沿用 R90 的短端记号 $b=2r,\ e=b+d,\ S=e+d$。本页补充 R90 的整除结论，
$$\boxed{\delta\nmid e,\qquad \delta\nmid S.}$$
其中 $e$ 与 S 是第一枚三个轻标签相对于 p 的两个偏移。

## 1　一个直接的连续前缀

设 $0<\delta<S$。最初的 0 必取方向 1。若取方向 2，则 $g\ge2S$（需 $Z_{g-2S}=1$）。在 R90 两个出口引理中 $t=0,\alpha=\delta$，两个低零位自动成立，
$$\nu=3g+\delta-e<3g+d<4g-S-d\le p,\quad \nu<4g-S,$$
其中 $g\ge2S>S+2d$。第一出口的指标 $-b$ 为负，第二出口的 $\delta-2e<0$，矛盾。这段也适用于 $\delta=S$，只须把第一个严格小于换为等号。

设 $H$ 是 $\delta$ 的正倍数，满足
$$H<S,\qquad H+2\delta<3S-2d.$$
则 $0,\delta,2\delta,\ldots,H$ 全是 Z 标记。若某处首次缺标，令 $\ell$ 是此前一个标记。R90 的首次换向说明走到 $\ell$ 时方向一直是 1，因 $\ell+\delta\le H<S$，从而 $\ell<g-\delta$。末步必须给
$$Z_i=1,\qquad i=g+\ell+\delta-3S\ge0.$$
所以 $g\ge3S-H>2S$。看 $i+S$ 的三行。因为 $\ell+\delta+\delta<2S$，$i+S<g-\delta$。首行用中格，g 行用首格 $Z_{v+\ell-2S}$，所以 i 若取方向 1 会占用同一行的末格，不可能。最早的方向 2 位置 t 因而满足
$$0\le t\le i,\qquad t+2\delta\le g+H-3S+2\delta<g-2d.$$
这使 $3g+t+2\delta-e<4g-S-d\le p$，被 R90 的双读数排除。

## 2　应用到 e 与 S

若 $\delta\mid e$，取 $H=e$。有 $H+2\delta\le3e=3S-3d<3S-2d$。故 $Z_e=1$，与 $Z_0=1$ 禁距 e 冲突。此时不必对 H 本身定义方向。

若 $\delta\mid S$ 且 $\delta<S$，则 $\delta\le S/2$，取 $H=S-\delta$，有 $H+2\delta=S+\delta<3S-2d$。第 1 节给 $Z_H=1$。因 $H<g-\delta$，方向在走到 H 时保持为 1。于是
$$Z_{v+H-2S}=Z_{2g-S}=1.$$
但原点方向 1 给 $Z_{g-S}=1$，同一枚骰子上这两个标记相差 g，矛盾。$\delta=S$ 时直接用原点的两个标记 $Z_{g-S},Z_{v-2S}$ 得同一矛盾。

特别地，配合 R90 的 $\delta\nmid r,d,r+d$，三种正余量 $1,2,3$ 都排除。对 2，若 r、d 均奇，则 $r+d$ 为偶数。对 3，若 r、d 均非 0 模 3，则要么 $r+d\equiv0$，要么 $r\equiv d$，此时 $e=2r+d\equiv0$。因此所有剩余 I 型满足
$$\boxed{v\ge2g+4.}$$
若 $v\ge3g$，该式也成立，因为 $g>S=2(r+d)\ge4$。这只是统一下限，未断言余量 4 可达。
