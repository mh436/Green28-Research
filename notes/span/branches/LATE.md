# R112 附证　同正、第一内点、首个正重在 $p$ 之后

这是在 [G112.chart](../lean/Chart112.lean) 末项上的额外纸证。合并版已由 [late_reduction](../lean/LateEnd112R.lean) 完成形式化。下文约定负下标读零。另用 $P,R,Q$ 分别指两个内部掩码和平方差中的六项式。本节证明 `G112.Chart` 的最后一支不可能。证明只用两次额外读数 $3p+j,3p+S$ 和它们之间的实际行，完全不需要 $D\le4q+4$。令 $r=q-p,\ \ell=j-i,\ \gamma=c-p$。

## 同一来源的低位

用 $A$ 表示短端三次整基的辅助多项式，$K=UA$，$L=A/U$ 是原点展开。$F,H$ 分别是 `b.f.F` 和 `b.f.H`。这里 $F$ 是实际二值乘积，$H$ 仅使用换范数后的二值性。[R110](R110.md) 及 [R112](../lean/Chart112.lean) 给出
$$
i=d+2r,\quad d\ge r>0,\quad d+2j\le p,\quad S=j+d<p,\quad
Z_{d-r}=Z_{p-d-2\ell}=Z_{p-d-2j}=Z_{p-i-d}=1 .\tag{1}
$$
其中 $Z_k=B_k=A_k$ 仅在 $0\le k<p$ 定义，区间外取零。任意两个 $Z$ 不能相距 $V$ 的正差，否则真实一行的质量至少 $2a>1$。$W$ 与任意 $B$ 的单位项在 $3p$ 前所占的行必无 $F$，由 [shiftedVoid](../lean/Pair111.lean) 以及 [G109.early](../lean/Cross109.lean) 得出。这里分别使用同一 $B$ 上的反向饱和和正向真实卷积。

写 $E=U-1$。因 $c>p$，在 $0\le h<2p$ 有
$$
 L_h=K_h-2(EZ)_h=F_h-2(EZ)_h,\qquad -1\le L_h\le 1 .
 \tag{2}
$$
第二等号用 [Side.k2](../lean/Base105.lean)。$(EZ)_h$ 为 0 或 1，取 1 必有 $F_h=1$。特别 $L_h=-1$ 当且仅当 $(EZ)_h=1$。在此区间，若有 $V+Z$ 配对，必有 $L_h=1$ 且 $B_h=1-a$。理由是额外重位置只能读整数，轻位置也只读整数，已有一份 $a$ 就只能由第零位补足。故 $L_p=L_{p+j}=1$。若 $W+Z$ 命中，则 $L_h=0$。

令 $P=1+X^i+X^j+X^S$，$R=1+X^d+X^{d+\ell}+X^S$，$Q$ 为 [R111](R111.md) 的六项式。由 $U^2(H-F)=(U(W^2-V^2)+W^3-V^3)A$ 和 [cancel](../lean/Cancel111.lean)，对 $0\le t<p$ 有
$$
 (H-F)_{3p+t}=L_{p+t-2r}-L_{p+t}+(QL)_{p+t-i}
  +(R^3 Z)_{t-3r}-(P^3 Z)_t .
 \tag{3}
$$
三次项只读 $p$ 前的 $A/U^2$，这才可用 $Z$。

## 第一次读数，$t=j$

正平方项的第二、三项系数分别是 $Z_{p-d-\ell}$ 和 $Z_{p-d-2j+\ell}$，因与上述两个已知单位相距 $\ell$ 均为零。负平方项第二、三项只读非负低位。因此
$$
 (QL)_{p+\ell}\le L_{p+\ell-d}-L_{p+\ell-i}.
$$
又 $(P^3 Z)_j\ge3$。因 $j-3r=d+\ell-r<d+\ell$，
$$
 (R^3 Z)_{j-3r}=Z_{d+\ell-r}+3Z_{\ell-r}+3Z_{\ell-d-r}+Z_{\ell-2d-r}.
$$
中间两项均为零。若 $Z_{\ell-r}=1$，则 $V_{p+i}$ 配该单位，恰在 $W_{q+d+\ell}$ 处。若 $Z_{\ell-d-r}=1$，则 $V_p$ 配该单位给 $B_{p+\ell-d-r}=1-a$，继而 $V_p$ 再配这个正项，在 $2p+\ell-d-r$ 产生正质量。该行已经由 $W_{q+d+\ell}$ 配 $Z_{p-i-d}$ 禁掉，且小于 $3p$。

首尾两项由 $W_q,W_{q+d}$ 分别给
$$
 L_{p+d+\ell}+Z_{d+\ell-r}\le 1,\qquad
 L_{p+\ell-d}+Z_{\ell-2d-r}\le 1 .
$$
故 $-1\le(H-F)_{3p+j}\le -2-L_{p+\ell-i}$，只能 $L_{p+\ell-i}=-1$。式 (2) 迫使 $p+\ell-i\ge c$，特别 $\ell>i$。


## 等号必迫真实单位

上式从 $-1$ 到 $-1$，所用各上界都取等。$Z_{d+\ell-r}=0$，因为它和 $Z_{d-r}=1$ 相距 $\ell$。因此 $L_{p+d+\ell}=1$。该行第零位之外不能有重贡献，只可能 $B_{p+d+\ell}=1$ 或有 $V+Z$ 配对。

第一种不可能。$W_{q+d}$ 配该单位在
$$
 q+d+(p+d+\ell)=p+j+(p+d-r)<3p
$$
禁止 $F$，而 $B_{p+d-r}=1-a>0$ 由 $V_p Z_{d-r}$ 保证。注意这里 `shiftedVoid` 的单位允许在 $p$ 后。

所以必有 $V+Z$。轻点 $p$ 不行，因为 $Z_{d+\ell}=0$ 来自 $S-i=d+\ell$ 这个禁距。另两点 $p+j,p+S$ 均超出，只剩 $p+i$。故
$$
 Z_{\ell-2r}=1,\qquad L_{p+\ell-2r}=1 .
$$

## 第二次读数，$t=S$

先看 $Z_{p-\ell}$。若是 1，则 $2p+i$ 行在 $p,p+i,p+j$ 三个轻点处已有 $a(1-a+1-a+1)>1$，用 [strongLight](../lean/Pairing112.lean)。因此 $Z_{p-\ell}=0$。

在式 (3) 中 $p+S-i=p+d+\ell$，将 $Q$ 的六个位置按顺序写全，
$$
 (QL)_{p+d+\ell}
 =L_{p+\ell}+Z_{p-\ell}+Z_{p+\ell-2j}
   -L_{p+\ell-2r}-Z_{p-\ell-2r}-Z_{p-\ell-2r-2d}
 \le 1.
$$
短端 $(P^3Z)_S\ge6$，三份来自 $S+0+0$，另三份来自 $i+i+0$ 读到 $Z_{S-2i}=Z_{\ell-2r}=1$。长端 $S-3r=2d+\ell-r$，故
$$
 (R^3Z)_{S-3r}
 =Z_{2d+\ell-r}+3Z_{d+\ell-r}+3Z_{\ell-r}+Z_{\ell-d-r}+3Z_{d-r}
 =Z_{2d+\ell-r}+3 .
$$
这里 $d+(d+\ell)$ 已经越界。又 $L_{p+S}=1$，$W_q$ 给 $L_{p+2d+\ell}+Z_{2d+\ell-r}\le1$。综上
$$
 (H-F)_{3p+S}\le 1-1+1+3-6=-2 ,
$$
与二值性冲突。整个推导只要求 $H$ 二值，没有用到 $H$ 的非负分解。两侧 $B$ 未假定相同或自反。
