# 第二项高位可以越过原来的第三项上限

本页 $U_S=0,\ p\le3u+b,\ x<S/2$。由公开 r53/third 及 r54/count，$T=p$，起点 $k=0$ 强迫 $d>r$。因此
$$
 x<r+d<2d,\quad Z_0=Z_x=Z_{2x}=1,\quad p>2u+b .
$$
最后一式也可独立于 R56 收尾验证。若 $p\le2u+b$，则进入窄段，R54 给 $\eta>b$，矛盾。且 $(0,2u)$ 仅 u 一个单位。否则 v 在 u 与 $2u$ 之间，$u+v-S<2u+x<p$ 违反公开 r53/finish 的间距引理，所用 $x<e$ 和 $p\ge2u+d+x$ 由本页条件与 R53 给出。

仅用 [R56 首次低位计数](../../Green28-R56/proofs/low.md)，得 $Z_b=Z_{b+x}=0$。由公开 switch，$Z_{2e+x}=1$，因 $x<2d$ 且 $2S+b+x<p$。

**只对第二项使用该范围。** 置 $J=2e+2x$。这里 J 可以达到或超过 $2S$，不能直接要求 $Z_J+Z_{J-S}=1$。但 $J-x<2S$，$L_{J-x}=1$，而 $S+J=2u+b<\min(p,3u)$。$U_u Z_{J-x}$ 迫使 $Z_{S+J}=0$。由 S 禁距，
$$
          1\le (UL)_{S+J}=Z_J+Z_{J-S}\le1 .
$$
故 $L_{S+J}=0$。因 $(P^2Z/U^2)_{J-x}=(P^2Z)_{J-x}-2(P^2Z)_b>0$，真实行非空，$L_{2u}=0$。由 $L_u=0$ 及 $(RZ)_{2u}\ge Z_{2x}=1$，得到 $U_{2u}=1$。这与[两个平移行](paired.md)矛盾。因此
$$
           \boxed{\ U_S=0,\ x<S/2\quad\Longrightarrow\quad p>3u+2r\ } .
$$
