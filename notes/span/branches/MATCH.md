# 延迟首差且 $i=c$ 的最后两段

接 [双向读数](DELAY.md) 和 [反射比较](TWO-SIDES.md)。本节说明 [no_equal](../lean/NEnd112R.lean) 的收尾。仍令

$$
 e=p+x=d+2r,\quad j=e+y=c+\ell,\quad S=j+d,\quad n=2q+d,\quad L=p+2M.
$$

这里 $0<d<c<q,\ p<q=p+r,\ 2r\le p,\ x\ge0,\ y>0$。已有 $c\le e$ 与 $2c\le q+d$。负下标读零。$Y=F-K,\ G=H-K$，撇号表示反向独立归一化，$Z_s=A_s=B_s$ 只在 $s<p$ 用作二值读数。用到的正向关键行是 $L$ 与 $n+c$，反向关键行是 $n+q$。

## 1　从 $L$ 处找一个必有的伙伴单位

以下比较在满足

$$
c<p,\quad c<e,\quad j<S<M,\quad d<p,\quad L<3p+2q,\quad
2M<p+c+2q,\quad M<2q,\quad L<4q+d
\tag{1}
$$

时使用。若 $j\le q$，直接由 [k_room](../lean/KRoom112R.lean) 和 $2c\le q+d=2p+x-r$ 得到，因 $x<r$。若 $j>q$，先做第 4 节的工作才能使用它。

设 $\sigma=q+d-j,\ \nu=L-4q=2d+y-q$。在 $L$，$U$ 自反且 $B_p=1-a>0$，所以 $F_{L-u}=1$ 对所有重位置 $u$ 成立。由 [h_table](../lean/HArray112R.lean) 有

$$
 (UG)_L\le (UY)_L=Z_\sigma+2Z_{q-j}+Z_{q-S}.
$$

中间一位必为零。若 $Z_{q-j}=1$，反向轻点 $q+S$ 配此单位在 $n$ 给 $K_n=0$，但 [zero_delay](../lean/Pulse112R.lean) 给出 $K_n=-1$。当 $q-j<0$ 时这一步自动成立。

另一方面，恒等式 $UG=W^2A+WG-W^4 A/U^2$ 在 $L<4q+d$ 截止时末项恰为 $Z_\nu$，因为 $U-1$ 的首项在 $c>d$。由 (1)，$W^2A$ 涉及的每个 $A_s$ 均非负，见 [k_stash](../lean/KRoom112R.lean) 和 [n_compare](../lean/NCompare112R.lean)。又

$$
 (WG)_L=G_{2p+S}+G_{2p+j}+Z_{c-2r}.
$$

第一和第二项分别至少为 1。在 $2p+t$，$t=j,S$ 时，短向偏差中确有来自该轻点的两份贡献，且 $S<M$，因而 $Y_{2p+t}\ge2$，由二值性给出下界。详见 [k_two](../lean/KCuts112R.lean)、[n_two](../lean/NTwo112R.lean)。

合起来有
$$
2+Z_{c-2r}\le Z_\sigma+Z_{q-S}+Z_\nu .
$$

若 $S\le q$ 则 $L<4q$。若 $S>q$ 则 $Z_{q-S}=0$。所以后两位至多一位为 1，**必须 $Z_\sigma=1$**。同时 $Z_{c-2r}=0$，且 $S\le q$ 或 $4q\le L$。详见 [k_budget](../lean/KBoundary112R.lean) 和 [n_sigma](../lean/NEnd112R.lean)。

## 2　为什么 $c<p,\ c<d+\ell$ 与这个单位冲突

假设 $c<p,\ c<d+\ell$。此时 $x<p$，故 $Z_x=1$，$B_e=1-a$。在 $e+c$，重位 $c$ 与 $B_e$，轻位 $p+c$ 与 $B_x$ 恰好填满。故重贡献为 $1-a$，$K_{e+c}=1$。同时 $K_{x+c}=1$。用这两项在 $n+c$ 展开短向读数，若 $M$ 项进入，刚才的满行让它为零。由 [m_total](../lean/MTally112R.lean)，$Y_{n+c}\ge2$，故 $G_{n+c}\ge1$。这里保留不等式，未把其他可能出现的正项直接删去。

换方向的平方展开给
$$
3\le G_{n+c}+2=A_{d+c}+2Z_{c-\ell}+Z_{c-d}+Z_{d+c-q}.
$$

首项与末项之和至多为 1。若末项为 1，反向轻点 $q$ 已迫使 $B_{d+c}=A_{d+c}=0$。否则 $d+c<2p$ 给 $A_{d+c}\le1$。因此 $Z_{c-\ell}=Z_{2c-j}=1$，特别 $j\le2c$。见 [m_price 和 m_place](../lean/MPlace112R.lean)。

令 $s=p+q+d=D-j$。重位 $D-c$ 与该单位已填满 $c+s$，所以 $B_s=0$，进而 $P_s=0$。反向轻点 $q+d$ 又给 $A_{q+d}=0$。令 $R=P-X^p A$，则 $R_s=0$。由 $UR=(V-X^pU)A$，$R$ 在 $p+\min(j,M)$ 前为零。对 $t<M$ 有

$$
 R_{p+t}+R_{p+t-c}=A_{t-j}+A_{t-S}.
$$

先取 $t=q+d$。这里 $q+d<M$，右侧至少为 $Z_\sigma=1$，故 $R_{s-c}\ge1$。再取 $t=q+d-c$，此时 $R_{s-2c}=0$，$q+d-c<S$，所以 $R_{s-c}=Z_{\sigma-c}$。若此值为 1，就有相距 $c$ 的两个伙伴单位，在重位 $0,c$ 平移下相撞。矛盾。详见 [m_trace](../lean/MTrace112R.lean) 和 [m_no](../lean/MEnd112R.lean)。

## 3　处理 $j\le q$，包括端点

由第 1 节已有 $c<p$ 与 $Z_\sigma=1$。为应用第 2 节只需排掉 $d+\ell\le c$。在这个反设下，$y<\ell,\ d+y<\min(c,p),\ 2d+y<\min(M,2c,c+p)$。若 $S\le q$ 还可得 $2d+y<c$，见 [z_width](../lean/ZWidth112R.lean)。

将 $L=3q+2d+y$ 代入 $UG=W^2A+W^3 A/U$。三次部分只需算到 $2d+y<2c$，负项至多有 $-Z_{2d+y-c}$。若 $S\le q$ 它为零，否则 $(UY)_L\le1$ 可以吸收该项。故三个有系数 3 的低位
$$Z_{d+y},\quad Z_y,\quad Z_{d+y-\ell}$$
均为零。由 [z_budget](../lean/ZFloor112R.lean) 和 $Y_{n+y}\ge2$，此处 $G_{n+y}=Z_{d+y}+2Z_y+Z_{y-d}$ 至少为 1，故 $d\le y$。此时 $d\le y<p-d\le2r$。由 $d+\ell\le c$ 得 $2d+2r+y=d+j\le2c\le q+d$，故 $2d+y<q$，第 1 节的二选一便只剩 $S\le q$。于是 $2d+y<c$。又 $S\le q$ 意味着 $2d\le d+y\le r-x$，故 $2c\le q+d=2d+3r-x\le4r$。若 $c=2r$ 则 $d+y-\ell=0$，与 $Z_0=1$ 矛盾。若 $x>0$，由 `f_gap` 还须 $j\le p+d$，与 $j=p+x+y$ 矛盾。

现在 $x=0,\ y+d<\ell,\ 2d+y<c$。对 $t=y,y+d$ 分别读反向 $n+t$ 行，得到
$$
 T_{d+t}+2T_t+T_{t-d}=Y'_{n+t}\ge G'_{n+t}\ge 2+T_t.
$$
若 $T_t=1$，相距 $d$ 的两位都必须为零。故两次都迫使 $T_t=0,\ T_{t+d}=1$，于是 $T_{y+d}$ 同时为零和一。见 [z_switch](../lean/ZEnd112R.lean)。由第 2 节得到 [m_short](../lean/MEnd112R.lean)，即 $j>q$。

## 4　处理 $j>q$

先证 $c+d\le q$。若 $q<c+d$，记 $J=n+q$，长方向的 [n_tally](../lean/NTally112R.lean) 给出

$$
 Y'_J+2Y'_{J-c}+Y'_{J-2c}
 =6+2K'_{q-\ell}+K'_{q-d}+2K'_{q-d-\ell}+K'_{q-d-2\ell}\ge6 .
$$

另一方面 $G'_J\le4$，故 $Y'_J\le5$。在 $J-c$ 用轻点 $q,q+d$ 已排除的两个低位展开，得到 $Y'_{J-c}+Y'_{J-2c}=0$。又 $J-2c<n$，此处 $Y'_{J-2c}\ge0$。合起来左侧至多为 5。见 [n_floor](../lean/NFloor112R.lean) 和 [n_limit](../lean/NPay112R.lean)。

现由 $2c\le q+d,\ c+d\le q,\ p\ge2r$ 得 $c\le p$。等号使重轻同位，故 $c<p$。又 $j>q$ 给 $c<d+\ell$。第 2 节的前半段已经给 $j\le2c$，于是 $2M\le p+c+2q$。若等号成立，则 $j=2c,\ c+d=q,\ d+\ell=q$。在反向 $2q$ 行，$W_{2q}B'_0$ 的实际贡献为 $a$，重位 $c$ 读取 $B'_{q+d}=1-a$，此外还有严格正的 $aB'_q=a(1-a)$，矛盾。于是严格不等式成立，其余 (1) 均由 [n_room](../lean/NExact112R.lean) 给出。第 1 节再给 $Z_\sigma=1$，第 2 节随即排除此支。

因此延迟时 $i=c$ 的两段都不可能。剩下的 $i<c$ 见 [严格内点的反射证明](STRICT.md)。
