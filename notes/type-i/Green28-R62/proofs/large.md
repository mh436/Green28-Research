# 大步长时把短端终点推过三倍

在 I 型 $U_S=0,\ S/2<x<S$ 下证明
$$
                         p\ge4S+x+r .                        \tag{3}
$$
本页复核并扩展[审核侧补证](../inputs/large.md)。将 $p<3u$ 放宽到 $p<3u+r$，只对实际所读的 L 使用非负性。最后一个移位可能越过 S，用高位的空行消去。

## 1. 三处必须命中

由 [R56](../../Green28-R56/proofs/close.md) 可写 $p=2u+S+\theta$。反设 $0\le\theta<S-x+r$。于是
$$
 p<3u+r,\quad T=\min(p,\mu+b)=p,\quad \theta<e,\quad x+\theta<S+r .
$$
[公开计数](../../../three-labels/proofs/r54/count.md)及 [R56](../../Green28-R56/proofs/low.md) 给 $d>r,\ Z_\lambda=Z_{2\lambda}=1$，所有 $j<2d$ 的标记都选高。这里只用 $\mu\ge\min(3u,p)$。u 以后的单位至少 $2u$，因 $v<2u$ 会给 $v+x<p$，违反 R53。

写 $n=p-d,\ m=p-e,\ \eta=n-2u=e+\theta,\ N=p-r,\ \nu=N-2u=S-r+\theta$。关键范围为
$$
      n,N<\min(3u,p),\quad \eta,\nu<u,\quad m-2u=d+\theta<S .
$$
令 $E=U-1$。按 [R59/large 第一节](../../Green28-R59/proofs/large.md)，在 $A=p+S+e$ 有
$$
 1\ge4+G_A-Z_m-(EZ)_n-(EZ)_A .
$$
重核截断。起点 0 的 $\Delta_{S+e}=4$，$G_{A-b}=Z_m$ 由反向空位得到。正单位 t 皆有 $D_{A-t}\le G_{A-t}$。确实 $A-t\le p+e-x<p+r$，故 $A-t-b,A-t-u<\min(3u,p)$。若 $A-t\ge p$ 则 $t=u$、$0\le j=e-x<r$，$Z_j=0$ 因加 x 到 e。故三次校正为零，$D_{A-t}=W_{A-t}$。三个扣项各至多 1，因此 $Z_m=(EZ)_n=(EZ)_A=1$。

## 2. 消出一处短端标记

取 $U_t Z_{n-t}=1,\ t>0$。若 $t\ge2u$，$n-t\le\eta<u$，故 $L_{n-t}\ge1,\ Y_{n-t}>0$。若 $t=u$，则 $Z_\eta=0$，$G_\eta=Z_{\theta-d}$。有
$$
 L_{n-u}=G_{n-u}-G_\eta,\qquad Y_{n-u}=F_{n-u}-2F_\eta .
$$
若 $Z_{\theta-d}=1$，因 $\theta-d+x<S$，前缀给 $Z_{n-u-2S}=1$，于是 $G_{n-u}=2,\ F_\eta\ge2$。否则 $F_\eta=2Z_\theta$。两种情况下 $1\le F_{n-u}\le3$，故 $L_{n-u}\ge1,\ Y_{n-u}\ne0$。

这给 $G_n\le1,\ L_n=0,\ W_n\ge0,\ L_m=0$。因 $Z_m=1$ 且每个 $s\ge2u$ 的单位只读 $L_{m-s}=Z_{m-s}=0$，必有 $L_{m-u}\ge1$。如 $Z_\eta=1$，在 $u+\eta$ 用 $U_u L_\eta=1$ 及 $Y_\eta>0$ 得 $L_{u+\eta}=0,\ W_{u+\eta}\ge0$，迫使 $L_{m-u}=0$。故 $Z_\eta=0$。

若 $t=u$ 则 $Z_{n-u-S}=0$ 由 S 禁距。否则 $L_{n-u}=0$，所以 $G_{n-u}=G_\eta$。若右侧为 1，再用 $Z_{n-u-2S}=1$，故仍有 $Z_{n-u-S}=0$。置 $k=d+x+\theta$。若 $Z_{k-S}=1$，则 $0\le k-S<d+r<2d$，高位给 $Z_{2e+k-S}=Z_{n-u-S}=1$，不可能。$Z_{m-u}=0$ 又由 $Z_m=1$ 得到，故 $G_{m-u}\ge1$ 只剩
$$
                            Z_k=1.                              \tag{4}
$$

## 3. 第二入口与跨 S 例外

在 $A'=N+S$ 用 [R57 式 (8)](../../Green28-R57/proofs/paired.md) 得 $(UZ)_{A'}=0,\ L_{A'}\le-1$。这里只用 $A'-b-u<\min(3u,p)$。所有正单位 s 均有 $A'-s\le N-x<\min(3u,p)$，故
$$
  1+Z_N+Z_{N-S}\le\sum_{s>0}U_s L_{A'-s}\le(EZ)_N+(EZ)_{N-S}.
$$
因同格互斥，$Z_N=Z_{N-S}=0$。取某正单位 s 使 $L_{A'-s}>0$，则 $Z_{N-s}+Z_{N-S-s}=1$。若 $s\ge2u$，$N-s\le\nu<u$，故 $L_{N-s}\ge1$。若 $s=u$，$N-u-S$ 与 k 相距 $r+d$，故 $Z_{N-u}=1$，$Z_\nu=0$。而 $Z_{\nu-S}=Z_{\theta-r}=0$，否则沿 x 加至 $\theta-r+x<S$，又与 k 相距 $r+d$。所以 $G_\nu=0$，仍有 $L_{N-u}\ge1$。这给 $G_N\ge1$，故 $Z_{N-2S}=1$。反向 $q+S$ 强迫 $(UB)_{2p-S}=0$。

真实 $2p-S-u$ 行的小权重 $p+e$ 读取 $Z_k=1$。单位 0 被上面的空位排除，所有 $s\ge2u$ 只读 p 前整数（$p-S-3u<0$），故单位 u 必须读到非整数 $B_{p+\theta}$。因 $\theta<e$，只能 $Z_\theta=1$。

读 $u+\theta$，单位 u 占用 $Z_\theta=1$，且 $L_\theta=1$。所以
$$
              Z_{x+\theta}+Z_{x+\theta-S}=1 .
$$
第一位与 k 相差 d，故 $j=x+\theta-S\in[0,r)$ 且 $Z_j=1$。这是新延伸中不能略去的另一项。因为 $j<r<d$ 且 $j<x$，它是高位起点。令 $M=S+e+j<2S$。由 [R54](../../../three-labels/proofs/r54/cubic.md) 的实际读数，$Z_{2e+j}=1$ 排除 $Z_M$，另两项 $Z_{e+j},Z_{j-d}$ 也为零。因此 $L_M=0$，而 $2p+M$ 行有正贡献，故 $L_{S+d+j}=0$。由于 $d+j<d+r<x$，$S+d+j<u$，这就排除 $Z_{S+d+j}=Z_k=1$。矛盾，得到 (3)。在 $\theta=S-x+r$ 时，不能再默认 $\theta-r+x<S$。
