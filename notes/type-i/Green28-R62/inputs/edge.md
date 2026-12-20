# 大步长时再保留 r 的余量

采用 R59 的 I 型记号。补充 [large](large.md) 的端点，允许 $p$ 越过 $3u$。结果为
$$ U_S=0,\quad S/2<x<S\quad\Longrightarrow\quad p\ge4S+x+r .$$

由 large，只需反设 $p=4S+x+\delta$，$0\le\delta<r$。置 $p=2u+S+\theta$，故
$$ \theta=S-x+\delta<e,\quad p=3u+(S-2x+\delta)<3u+r,\quad x+\theta=S+\delta.$$
这里 $\theta<e$ 来自 $x>r+d$。写 $h_0=\min(p,3u)$，$n=p-d,\ m=p-e,\ N=p-r$。L 只在 $h_0$ 前已知非负，仍有 $T=p$。沿 R59/large 第一节得到 $d>r$、$Z_\lambda=Z_{2\lambda}=1$、所有 $j<2d$ 的 Z 标记都选高。于是 $n,m,N<h_0$。$v<2u$ 的第二个单位仍由 $v+x<p$ 排除。

## 一、越过 $3u$ 后的计数

取 $A=p+S+e$。R59/large 第一节仍有 $\Delta_{S+e}=4$。对正单位 t，要用 $D_{A-t}\le G_{A-t}$。$A-t<p$ 时由 $T=p$ 成立。只剩 $t=u,\ j=e-x\ge0$。有 $j<r,\ Z_j=0$，后一结论由加 x 到 e。由交换公式 $D_{p+j}=W_{p+j}$，因为 $j<r<d$，K 的原位及三次项只读零。$p+j-b<h_0$ 与 $p+j-u<h_0$，故上界仍成立。代入原计数，有
$$ Z_m=((U-1)Z)_n=((U-1)Z)_A=1.$$

## 二、用 $k=d+x+\theta$ 读第二行

现在 $\eta=n-2u=e+\theta<u,\ m-2u=d+\theta<S$，因为 $x+\theta=S+\delta$ 且 $\delta<d$。又 $\theta-d+x<S$。按 large 的同一步骤得到 $L_n=L_m=0,\ L_{m-u}\ge1,\ Z_\eta=Z_{n-u-S}=0$。当 $\eta<S$ 时，文中 $G_\eta=Z_{\theta-d}$ 仍有效，负下标取零。这里用到的 L 非负性只到 n。$k-S=d+\delta<2d$，故 $Z_{k-S}=1$ 也会给 $Z_{n-u-S}=1$，依然迫使 $Z_k=1$。

在 $A'=N+S$ 处，R57 式 (8) 只需 $A'-b-u=p-3r-x<h_0$。任意正单位 s 有 $A'-s\le p-r-x<h_0$。又 $\nu=N-2u=S-r+\theta<u$，$\theta-r+x=S+\delta-r<S$。所以 R59/large 第三节仍给 $Z_{N-2S}=1$。这一段的关键是 $L_N\ge0$，已由 $N<h_0$ 保证。

## 三、前缀平移到达或超过 S 的情况

如 $Z_\theta=1$，则 $Z_{\theta+x}=0$，因为与 k 相距 d。$U_u Z_\theta$ 迫使 $Z_{u+\theta}=0$，且 $L_\theta=1$。在 $u+\theta<h_0$ 读 $UL=G$，只余 $Z_{\theta+x-S}=Z_\delta=1$。但 $\delta<r<d<x$，故 $\delta$ 是高位起点。R54/cubic 式 (3) 之前的读数给 $Z_{S+d+\delta}=0$，与 $Z_k=1$ 冲突。确切地，$Z_{2e+\delta}=1$ 使 $G_{S+e+\delta}=0$，同时 $2p+S+e+\delta$ 行有正贡献，故 $L_{S+d+\delta}=0$，移位到 $d+\delta-x<0$，得到所求零位。

因此 $Z_\theta=0$，且 $\theta<e$，故 $B_{p+\theta}$ 整数。反向 $q+S$ 命中 $Z_{N-2S}$，使 $(UB)_{2p-S}=0$。在 $2p-S-u$ 行，单位 0 读到零，单位 u 读到 $B_{p+\theta}$，其余单位只读 p 前的整数，因 $p-3u<S$。三个小标签也只读 p 前整数，而 $p+e$ 恰读 $Z_k=1$。实际读数为整数加正整数倍 a，与二值性矛盾。证毕。

结合另两支，$p\ge9S/2+r+1$，故 $D=2p+r+S\ge10S+3r+2$。对于 $x\ge S$，用 $p\ge5S$ 和 $r+d=S/2,\ d\ge1$。此页为审核侧纸证，依赖各处列明的项目归约。
