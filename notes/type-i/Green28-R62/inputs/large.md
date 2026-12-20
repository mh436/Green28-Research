# 大步长的延伸

**命题。** $U_S=0,\ S/2<x<S$ 时，$p\ge 4S+x$。这是对 R59 大步长证明的补充，采用该文稿的全部记号。

写 $p=2u+S+\theta$，$\theta\ge0$ 已由 R56 证明。反设 $\theta<S-x$。本页唯一需补的是 $\theta\ge d$，此前 $\theta<d$ 已由 R59 排除。仍有
$$\theta<S/2<e,\qquad p<3u,\qquad n=p-d,\quad m=p-e,\quad S\le\eta=n-2u=e+\theta<u,\quad m-2u=d+\theta<S.$$
R59/large 第一节只使用 $p<3u,\ x>S/2,\ x<S,\ p\ge 2u+S$。所以 $d>r$，p 前 L 非负，除 u 外正单位至少 $2u$，所有 $j<2d$ 的 Z 标记都选高，且 $Z_m=((U-1)Z)_n=1$。

取正单位 t 命中 $Z_{n-t}=1$。若 $t\ge2u$，则 $n-t\le\eta<u$，直接有 $L_{n-t}=G_{n-t}\ge1,\ Y_{n-t}=F_{n-t}>0$。若 $t=u$，则 $Z_\eta=0$，$n-u=u+\eta<2u$。此时
$$ L_{n-u}=G_{n-u}-G_\eta,\qquad Y_{n-u}=F_{n-u}-2F_\eta,\qquad G_\eta=Z_{\theta-d}.$$
若 $G_\eta=1$，则 $\theta-d+x<S$，前缀平移得 $Z_{\theta-d+x}=Z_{n-u-2S}=1$。因此 $G_{n-u}=2$，而 $F_\eta\ge2$，$F_{n-u}\le3$。若 $G_\eta=0$，则 $F_\eta=2Z_\theta$，因为 $\theta<e$。此时 $1\le F_{n-u}\le3$。故无论如何，$L_{n-t}\ge1,\ Y_{n-t}\ne0$。

照原文有 $G_n\le1$，$L_n=L_m=0,\ L_{m-u}\ge1$。第三个结论用 $m-2u<S$。若 $Z_\eta=1$，因 $\eta<u$ 有 $L_\eta=1,\ Y_\eta>0$。在 $u+\eta$ 读 $UL=G$ 和 $W$，推出 $L_{m-u}=0$，矛盾。所以 $Z_\eta=0$。

仍有 $Z_{n-u-S}=0$。若 $t=u$，它与 $Z_{n-u}$ 相距 S。若 $t>u$，$L_{n-u}=0$，于是 $G_{n-u}=G_\eta$。当 $G_\eta=1$ 时再由前缀平移得 $Z_{n-u-2S}=1$，同样排除 $Z_{n-u-S}$。

置 $k=d+x+\theta$。因 $k-S<d$，若 $Z_{k-S}=1$，则高位 $Z_{2e+k-S}=Z_{n-u-S}=1$，不可能。$Z_{m-u}=0$，故 $G_{m-u}\ge1$ 只余 $Z_k=1$。

R59/large 第三节用 $N=p-r,\ \nu=N-2u=S-r+\theta$。仍有 $\nu<u$，因为 $\theta<S-x<x$。$Z_{N-S-u}$ 的位置与 k 相距 $r+d$，而 $Z_{\nu-S}=1$ 也可加 x 到与 k 相距 $r+d$ 的位置，均不允许。这里 $\theta-r+x<S$。故原论证仍给 $Z_{p-r-2S}=1$。最后一节也只需 $x+\theta<S$、$\theta<e$。前者迫使 $Z_\theta=0$，否则 $Z_{x+\theta}=1$ 与 $Z_k$ 冲突；后者使 $B_{p+\theta}$ 为整数。真实行 $2p-S-u$ 中小标签 $p+e$ 读 $Z_k=1$，其余单位槽全为整数，矛盾。

以上给 $p\ge4S+x$。在 $x\ge S$ 时 R56 的 $p\ge3S+2x$ 同样给 $p\ge4S+x$。因此 $x>S/2$ 的全部情形都有 $p\ge9S/2+1$，因 S 为偶数。此结论不处理 $U_S=1$。
