# R90　临界值及整除族

设实际 I 型的正单位依序为 $g,v,\ldots$，反设 $v=2g+\delta<3g$，其中 $\delta>0$。记 $S=2r+2d,\ e=S-d$。本页得到
$$
                 \delta\nmid r,\qquad\delta\nmid d,\qquad
                 \delta\nmid (r+d).                                  \tag{4}
$$
特别排除 $v=2g+1$。证明只用 [R91 所核的正余量越界引理](../../Green28-R91/proofs/beyond.md)及实际卷积。

先从 $r,d,r+d$ 中取 H，三者都满足 $Z_H=0$。d 是同一端轻标签的禁差。对另两者，若 $Z_H=1$，短端原点轻标签在 $p+H$ 读单位，逼 $UB$ 在该处非空，因为所有轻标签仅读整数且 $H<p$。但反向轻位置 $q=p+r$ 或 $q+d$ 同行命中 $Z_0$，按 U 反射使 $UB$ 在此处为空。具体说，若 $U_sB_{p+H-s}>0$，则 $U_{D-s}$ 配 0 的单位行还要容纳轻标签 $D-p-H$ 配相同的 B，超量。此处只用一份短端 B。

假设 $\delta\mid H$。有 $2\delta\le 2H\le S<g$。若 0 为方向 2，则[双读数](twice.md)的第一节直接使用，$\alpha=\delta<e,\nu<3g$。两个出口均不可能。故 0 为方向 1。

考察 $0,\delta,\ldots,H$ 中首个缺标的点 $\ell+\delta$。在这之前的 t，若 $Z_{t+\delta}=1$，由[第一次换向](first.md)方向保持。于是 $\ell$ 为方向 1，且 $i=g+\delta-3S+\ell$ 必为非负标记。它取方向 2。确实 $i+S<g-\delta$，在从 $i+S$ 出发的三行置换里，首行使用中格，g 行首格是 $Z_{v+\ell-2S}=1$。若 i 为方向 1，则 g 行还会使用末格。

因此最早的方向 2 标记 t 满足
$$
  0\le t\le i\le g-3S+H,\qquad g\ge3S-H,\qquad
  t+2\delta\le g-3S+3H\le g-3S/2<g-2d .
$$
由 $g\ge2S$ 适用 R76 的 $p\ge4g-S-d$，所以 $3g+t+2\delta-e<p$。这正落在 [双读数第二节](twice.md)排除的范围，得证。首个缺标可以就是 $\delta$，若 i 为负已在第一次换向公式矛盾，无须假定 g 很大。
