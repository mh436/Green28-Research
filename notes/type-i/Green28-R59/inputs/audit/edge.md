# 审核补证 · 大步长情形的三个接触位置

适用 R53 归约后的 I 型，$U_S=0$。取
$$S/2<x<S,\qquad \delta=x-S/2,\qquad p=2u+S+\theta,\qquad
0\le\theta\le r,\quad \theta<x,\quad x+\theta<S.$$
以下证明 $\theta\in\{0,\delta,2\delta\}$ 不可能。整个论证不预设 $2u$ 是单位。

## 两行共用同一掩码

因为 $p<3u$，R53/third 给 $L\ge0$ 于 $[0,p)$，R54/count 中 $T=p$。R53/finish 的间距引理适用，因为 $u<2S$ 且 $v<2u$ 时 $v+x<2u+S$。故正单位除 u 外皆至少为 $2u$。起点 0 给 $d>r,\ Z_\lambda=1$，其中 $\lambda=d-r$。又 $\lambda<x$，故 $\lambda$ 也是起点，给 $Z_{2\lambda}=1$。

用 R57/paired 的入口，分别令
$$N=p-d,\ p-r,\qquad A=N+S,\qquad \xi=N-2u=e+\theta,\ S-r+\theta.$$
于是 $0<\xi\le S,\ A-p<S$。沿用 $G=RZ,\ F=P^2Z,\ L=G/U,\ Y=F/U^2$。R57 的式 (8) 给
$$(UZ)_A=0,\quad W_A\le-2,\quad L_{A-b}\le1,\quad L_A\le-1.$$
该入口只用两个起点的读数和 $A-u<p$，不涉及 $U_{2u}$。

对任意正单位 t 证明
$$L_{N-t}\ge L_{A-t},\qquad L_{A-t}>0\ \Longrightarrow\ Y_{N-t}\ne0.$$
只需看 $L_{A-t}>0$。因 $Z_{A-t}=0$，
$$1\le L_{A-t}\le G_{A-t}=Z_{N-t}+Z_{N-t-S}\le1.$$
若 $t\ge2u$，则 $N-t\le S<u$，所以 $L_{N-t}=G_{N-t}\ge1$ 且 $Y_{N-t}=F_{N-t}\ge1$。

剩下 $t=u$。$N-u=u+\xi<2u$，故
$$L_{N-u}=G_{N-u}-G_\xi,\qquad Y_{N-u}=F_{N-u}-2F_\xi.$$
$1\le G_{N-u}\le F_{N-u}\le3$，末项用 $PZ$ 的二值性。

* 若 $\xi<S$ 且 $Z_\xi=0$，则 $G_\xi=0$ 且 $F_\xi$ 为偶数，所以两条结论均成立。
* 若 $\xi=S$，则 $G_\xi=1$ 且 $F_\xi=2$。由于 $Z_{N-u-S}=Z_u=0$，必有 $Z_{N-u}=1$。再加上 $Z_{N-u-2S}=Z_x=1$，得 $G_{N-u}=2$，结论仍成立。
* 若 $\xi<S$ 且 $Z_\xi=1$，则 $\theta=0$ 已由距离 $e,S-r$ 排除。若 $\theta=\delta$，两行的 $\xi-x$ 分别为 $r,d$。若 $\theta=2\delta$，则分别为 $x-d,x-r$。这些位置都为空，前者对照 $Z_0$，后者对照 $Z_x$。由于 $S+\xi<2S<2u$，有 $L_{S+\xi}=G_{S+\xi}-Z_{\xi-x}=1$。在 $A-u$ 处，$U_uL_{A-2u}=1$ 已用完 $G_{A-u}\le1$，与 $L_{A-u}>0$ 矛盾。

对所有正单位求和，得到
$$G_N\ge\sum_{t>0}U_t L_{N-t}\ge\sum_{t>0}U_t L_{A-t}\ge G_A+1.$$
但 $G_N=G_A+Z_{N-2S}$，故处处相等，$Z_{N-2S}=1,\ L_N=0,\ L_A=-1$。至少一个正项的 $Y_{N-t}$ 非零使真实 $2p+N$ 行有贡献，故 $W_N\ge0$。

## 两个单位相加的唯一例外

第一行给 $m=p-e,\ L_m=0,\ Z_m+Z_{m-S}=1$。这里用 $W_A\le-2$ 和 $L_{p+d}\le Z_m+Z_{m-S}\le1$。第二行给 $Z_{p-r-2S}=1$，反向的 $q,q+S$ 因而令 $(UB)_{2p-2S}=(UB)_{2p-S}=0$。

若 $Z_{m-jS-t}=1$，其中 $j=1,2$，t 是任一单位，则在 $2p-jS-t$ 行小标签 $p+e$ 读单位。小标签只读整数，需有某个单位 s 读非整数以补足。若 $s+t$ 是单位，前述空位已排除它。若 $s+t>p-jS$，该读数仍是整数。因 $p-S=2u+\theta<3u$，唯一待查的是 $s=t=u,\ j=1$。

此时需 $B_{p+\theta}$ 非整数。由 $\theta\le r<d$ 及 $U$ 的首正位置，这要求 $Z_\theta=1$。但 $x+\theta<S$，前缀传递给 $Z_{x+\theta}=1$，与刚才要求的 $Z_{m-S-u}=Z_{d+x+\theta}=1$ 相距 d，矛盾。

由 $t=0$ 得 $Z_{m-S}=0$，故 $Z_m=1$。对每个正单位 t 又有 $Z_{m-t}=0$ 和上述两个更低的零位，所以 $G_{m-t}=L_{m-t}=0$。于是 $G_m=(UL)_m=0$，矛盾。

## 由此得到的统一界

R58 已给小步长和 $U_S=1$ 两支足够强的下界。剩下 $x>S/2$ 的支由 R56 得 $p\ge4S+2\delta$。若 $p\le4S+4$，则 $\delta=1$ 或 2。

* $\delta=1$ 时 $0\le\theta\le2$。若 $r=1$ 则 $x=e$，违反公开禁整除。故 $r\ge2$，从 $p<3u$ 得 $d>r$，所以 $x+\theta<S$。三个值已全被排除，包括 $\theta=r=2$ 的边界。
* $\delta=2$ 时只需排除 $\theta=0$。若 $S/2=2$，则 $r=d=1$ 已由历史长端排除。否则 $x<S$，直接适用上证。

故 $p\ge4S+5$，$D=2p+r+S\ge9S+r+10$。这是本次审核的书面推导，未声称边界可实现。
