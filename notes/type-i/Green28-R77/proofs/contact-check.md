# R77 · 复核接触点并越过 x=S

## 输入与额外范围

记号见 [R75](../../Green28-R75/proofs/transfer.md)。当 $g=S$ 时，本文按 R62 记 0、S、$u=2S+x$、v 为前四个单位。由 [R62](../../Green28-R62/proofs/ladder.md) 有
$$
 x>e,\quad 4S\le v<u+S+d,\qquad p\ge4S+2x+r+d.
$$
[R53](../../../three-labels/proofs/r53/progression.md) 排除了 $x=S$。对审核侧 [contact.md](../inputs/current/contact.md) 的检查如下。第一部分还适用于
$x=S+w,\ 0<w<e$。设 $\rho=S-x$，在扩展区间它是负数。用
$$
       a_0=\min(x,S),\qquad v=4S+t.
$$
有 $0\le t<d-\rho<a_0$。下文短端记 Z，长端明确写 $Z^-$。

## 短端归纳

写 $E'=U-1-X^S-X^u$，$P=1+X^e+X^S$，$R=1+X^S+X^{2S}$，
$L=RZ/U,\ Y=P^2 Z/U^2,\ W=(1-X^b)L$。在 $0\le y<a_0,\ \gamma=\rho+y<S$，有
$$
 \begin{aligned}
 L_{3S+y}&=Z_{3S+y}+Z_{S+y}-Z_y-Z_\gamma,\\
 L_{4S+y}&=Z_{4S+y}+Z_{2S+y}-Z_{S+y}+Z_y-Z_{S+\gamma}+Z_\gamma-(E'Z)_{4S+y}.
 \end{aligned}
$$
这是把 $R/(1+X^S)$ 展至四次 S，并把 u 项保留到 $u+S$。有 $4S+y<\min(u+2S,2u,5S,p)$。在本范围全部 $Z_x=1$。当 $x<S$ 用 R53。若 $x=S+w$，把 R62 中小于 $4S$ 的负位归纳用于 $u=3S+w$。若 $Z_x=0$，则 $L_u=-1-Z_w$ 迫 $Z_w=1$，违反 $L_u\ge-1$。该归纳成立，因为 v 尚未进入。

归纳 $L_{4S+y}\ge-1$，且负时 $Z_{S+y}=1,Z_\gamma=0$。

1. $W_{4S+y}<0$ 时，真实 $2p+4S+y$ 行为空。若 $(E'Z)_{4S+y}>0$，单位会读到某个二次坐标 $Y_i>0$，其中 $0\le i\le y<S,Z_i=1$。同理 $Z_{S+\gamma}=1$ 不行，因 u 会读到非零二次坐标。对 $\gamma<0$ 直接有 $Y_{S+\gamma}>0$，对 $0\le\gamma<S$ 它为 $1+Z_{\gamma-b}-2Z_{\gamma-e}$，不可能为零。这里 $S+\gamma<u$，且 $Z_{d+\gamma}=0$ 来自禁距 e。故展开式只余一个可能的负项，结论成立。
2. 若 $L_{4S+y}<0$ 而 $W_{4S+y}\ge0$，则 $L_{4S+y-b}<0$。当 $y<b$ 用 R62 的三次段，否则用前步，均得前驱为 $-1,\ Z_{S+y-b}=1,\ Z_{\gamma-b}=0$，故本位也是 $-1$。有 $L_{3S+y-b}\ge1$。若 $y<b$，此处展开为 $Z_{3S+y-b}+Z_{S+y-b}-Z_{\gamma-b}$，若 $y\ge b$ 则用上面的第一式，$Z_{y-b}=0$。
   同时
$$
   Y_{2S+y}=Z_{2S+y}+2Z_{S+d+y}+Z_{S+y-b}-2Z_{d+y}-2Z_{y-b}+2Z_{y-e}>0.
$$
   两个扣项由 $Z_{S+y-b}=1$ 的 d、S 禁距排除。S 槽激活 $2p+3S+y$，所以 $L_{3S+y}\ge1$。若 $Z_{3S+y}=0$，第一式即给所需标记。若为 1，则 $Z_\gamma=Z_{S+\gamma}=0$ 来自 u、$u-S$ 禁距，且 $U_S Z_{3S+y}$ 迫 $(E'Z)_{4S+y}=0$，由第二式亦得结论。

对任一单位 $s=4S+y$ 有 $Z_s=Z_{s-S}=Z_{s-u}=0$，又 $Z_{2S+y}=0$ 因其与 $Z_x$ 相差 $s-u$。**注意** $s-u=S+\gamma$，不是 $\gamma$。若 $L_s<0$，上段得 $Z_{S+y}=1,Z_y=Z_\gamma=0$，再计 $(E'Z)_s=1$ 将得 $-2$。故 $L_s\ge0$，而 $L_s+L_{s-S}=-1$，故 $L_{s-S}=-1$。R62 强迫 $Z_y=1$，于是 $Z_{S+y}=0$，第一式给 $Z_\gamma=0$。两个这样的 y 不可能并存，因为差同为 U 差和 Z 差。因此
$$
     [4S,4S+a_0)\cap\mathcal U=\{v\},\qquad Z_t=1,\quad Z_{t+\rho}=0. \tag{C}
$$

## 两端配合

在长端调用 [R75 (7)](../../Green28-R75/proofs/transfer.md)，前三点为 $0,S,u$，取 $\eta=d$。[R53](../../../three-labels/proofs/r53/supplement/shift.md) 给 $T^-_d=1,T^-_{S+d}=0$，$T^-=(1+X^d+X^S)Z^-$，且 $J_x=[Z^-/(1+X^S)]_x=1$，所以 $x<2S$ 时 $Z^-_x=1$。有 $2S+d<u,\ u+d<q+S,\ u+S+d<2q$。因 $u+S+d<4S+a_0$ 只有 v 能补，得到 $T^-_{d-\rho-t}=1$。

* $x<S$ 时必有 $Z^-_{d-\rho-t}=1$。$t=0$ 会使它与 $Z^-_x$ 相差 e。
* $x=S+w$ 时若 $t=0$，$T^-_{d+w}=Z^-_{d+w}+Z^-_w=0$，两项分别和 $Z^-_x$ 相距 e、S。故此段也必 $t>0$。这一步没有把 $T^-_{d+w}$ 简化为单个 Z。

以下两项只在 $x<S$ 使用。若 $Z_{S+e+t}=0$，短端 $T_{e+t}=1,T_{S+e+t}=0$，取 $\eta=e+t<x$ 用 (7)，有 $u+S+\eta<u+2S$，只能由 v 给 $T_{e-\rho}=1$，与 $Z_x$ 距 d 矛盾。故 $Z_{S+e+t}=1$。于是 $Z_{2S+b+t}=0$ 由禁距 e，经 [R54 的短端选择式](../../../three-labels/proofs/r54/supplement/two.md) 得 $Z_{b+t}=1$。该式只在 $t<d$、$Z_{t-x}=0$ 应用。以上支持审核侧原结论，并将 (C) 及 $t>0$ 延伸到 $S<x<S+e$。
