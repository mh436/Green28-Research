# 首负位和下一单位必须分离

沿 [carry](carry.md)，先令 $U_{2u}=1$。当前不设 p 上界。

## 一、$s\ge\min(p,\mu+b)$

每个 $s>2u$ 的单位若在 p 前，实际有 $s\ge\mu+b$。因为 $Z_s=0$，而两个距离 $S,2S$ 已分别由 $U_u Z_x,U_{2u}Z_{2x}$ 用掉（按 U 镜像计同和），故 $G_s=0$。若 $s<\min(p,\mu+b)$，则正单位 t 均使 $s-t<\mu$，于是 $L_s\le-L_0=-1$。但 $L_{s-b}\ge0$，真实 $2p+s$ 行有 $U_sB_{2p}>0$，矛盾。特别对任何 $2u<s<p$ 的单位，均有
$$
                  L_{s-b}\le L_s\le -1\qquad(s<\mu+u).
$$
注意这不是把 $L\ge0$ 延长到 $\mu+b$。

## 二、无界的距离界

有
$$
                   p\ge\mu+b+\min(r,d+2x).                     \tag{2}
$$
反设严格小于右端。由 [R58](../../Green28-R58/proofs/four.md) 及 carry 有 $\mu\ge4u$。所有 $j<2d$ 的 Z 标记必选高。否则 [R56](../../Green28-R56/proofs/low.md) 给 $p-\mu\ge\mu+1-S-j>2S>b+r$。对于起点 0，若无补偿，则公开 [R54 计数](../../../three-labels/proofs/r54/count.md) 给 $p-\mu\ge 2u-S-d=b+d+2x$。故 $d>r,\ Z_\lambda=1$。沿 $\lambda$ 回退的起点 $k\le\lambda<d$ 如无补偿，同理 $p-\mu\ge b+d+2x-k\ge b+r+2x$。故 $Z_{2\lambda}=1$。

现在 $p<\mu+b+r$，除 $0,u,2u$ 外每个单位 s 都有 $s>p-r$。按 [审核侧 zero](../inputs/zero.md) 的真实行，复查 [carry](carry.md) 的空位可延至这里。

* $\lambda+x<S$，R60 第一节只读低于 $3u$ 的位置，即可得 $Z_{\lambda+x}=Z_{\lambda+2x}=1$。两处反向空位不变。即使 s 在 p 前，$s>\mu\ge4u$，在 $p+2u$ 及之前的行也只读 p 前整数。
* $A=p+S-r$，$A-b-u=p-3r-x<\mu$。故 $L_{A-b}\le1$，同样 $L_A\le-1$。$A-3u<\mu$，而每个 $s>2u$ 的单位有 $A-s<S$。所以两项 E 修正仍为零，$G_{A-u}=1$，$l_1=l_2=0$。
* 分别取 $g=p-s<r$。若 $g\ge0$，$U_s Z_g$ 会与小标签 p 撞，故 $Z_g=0$。因 $g<r<d$，$c_g$ 为整数。若 $g<0$ 同样为整数。由此 $R_0=0$，和 (1) 矛盾。事实上只用 $A_0=0$ 即可，无须求 $R_1$。

式 (2) 得证。这里最后一步严格使用 $s>p-r$，等号处 $A-s=S$，即使 $Z_S=0$ 也有 $L_S=1$。

## 三、对首次低位的另一种使用

若 k 是 [R56](../../Green28-R56/proofs/low.md) 所述首次低位，令 $\sigma=Z_{k-x}$。在 $[0,p+S+k-\mu]$ 内至少有 $4+\sigma$ 个单位。因此
$$
           p\ge2\mu+b-S-k,\qquad
           \#\{s:\mu+b\le s\le p+S+k-\mu,\ U_s=1\}\ge1+\sigma .
$$
这是对所有 p 的定位。R54 原计数中的 $\mu+1$ 在已占满两个距离时可换成 $\mu+b$。
