# 在 S 处有单位时，越过 $4S$ 的第一段

只取 R62/ladder 的 $U_S=1$。S 后的第一处单位为 $u=2S+x$。本页处理 $x<S$，因前作已知 $x>e$，可记 $x=S-\rho,\ 0<\rho<d$。其后第一个单位为 v，已知 $4S\le v<u+S+d$。其余记号与 R59/BASELINE 一致。用 $Z^+, Z^-$ 区分第二枚两端的单位掩码。**结论**
$$
 \begin{gathered}
 [4S,4S+x)\cap\mathcal U=\{v\},\qquad v=4S+t,\quad 1\le t<d-\rho,\\
 Z^+_t=1,\quad Z^+_{t+\rho}=0,\qquad
 Z^-_x=Z^-_{d-\rho-t}=1.
 \end{gathered}
$$

## 一　短端再前进一步

本节 $Z=Z^+$。取 $0\le y<x$，$\gamma=\rho+y<S$。$p>4S+x$ 由 R62 已知。$F=P^2Z,\ Y=F/U^2$。对 $i<4S+x$，$E'=U-1-X^S-X^u$，在 $G/U$ 展开中 $2u$ 及 $u+2S$ 的项尚未进入，因为 $u=3S-\rho$ 且 $x>0$，实际 $u+2S=4S+x$。得
$$
\begin{aligned}
 L_{3S+y}&=Z_{3S+y}+Z_{S+y}-Z_y-Z_\gamma ,\\
 L_{4S+y}&=Z_{4S+y}+Z_{2S+y}-Z_{S+y}+Z_y-Z_{S+\gamma}+Z_\gamma-(E'Z)_{4S+y}.
\end{aligned}
$$
R62/ladder 在 $[3S,4S)$ 的归纳仍可逐项用，因为在 $4S$ 以前已无 v 及以后单位。该归纳给 $L_{3S+k}\ge-1$，负位必有 $Z_k=1,\ Z_{k-x}=0$。具体地，负串起点由 $W<0$ 与 $U_u$ 的非空排除 $Z_{S+k-x}$；若 $k+b<S$，由 R54/supplement/two 及 $Z_{S+k+b-x}$ 的单位差禁位把结论向前传。归纳不需要假定 $x\ge S$。

**向前的关键步。** 若 $L_{4S+y-b}<0$ 且已有 $Z_{S+y-b}=1,\ Z_{\gamma-b}=0$，则 $L_{3S+y-b}\ge1$。当 $y\ge b$，用第一式及 $Z_{y-b}=0$（S 禁距）。当 $y<b$，在 $2S+(S+y-b)$ 直接展开，得到 $Z_{3S+y-b}+Z_{S+y-b}-Z_{\gamma-b}\ge1$。并且
$$
 Y_{2S+y}=Z_{2S+y}+2Z_{S+d+y}+Z_{S+y-b}-2Z_{d+y}-2Z_{y-b}+2Z_{y-e}>0 .
$$
因为 $S+y-b=2d+y$，两项负号分别由 d、S 禁距消去。这一式只需 $2S+y<u$。因此在 $2p+3S+y$ 的 S 槽实际非空，$W_{3S+y}\ge0$，即
$$
                        L_{3S+y}\ge1 .                       \tag{1}
$$

现在依 y 归纳 $L_{4S+y}\ge-1$，若负则 $Z_{S+y}=1,\ Z_\gamma=0$。分两种情况。

* 若 $W_{4S+y}<0$，必有 $(E'Z)_{4S+y}=0$。否则某个晚单位在该处读到 $Y_j=F_j>0,\ 0\le j\le y<x<S$。也必有 $Z_{S+\gamma}=0$。否则 $Y_{S+\gamma}=1+Z_{\gamma-b}-2Z_{\gamma-e}$ 非零，这里 $Z_{d+\gamma}=0$ 由 e 禁距，$\gamma-b,\gamma-e$ 相距 d，不能同时为 1。单位 u 会使实际行非空。于是由展开式，负值只能是 $-1$，且必须有 $Z_{S+y}=1,\ Z_\gamma=0$。
* 若 $W_{4S+y}\ge0$ 但 $L_{4S+y}<0$，则前驱负且已满足归纳条件，包括 $y<b$ 时由 R62 给出的条件。因此 $L_{4S+y}=-1$ 且 (1) 成立。若 $Z_{3S+y}=0$，第一式立即得 $Z_{S+y}=1,\ Z_\gamma=0$。若 $Z_{3S+y}=1$，由 u 及 $u-S$ 禁距得 $Z_\gamma=Z_{S+\gamma}=0$，且 $U_S Z_{3S+y}$ 占满 $4S+y$，故 $(E'Z)_{4S+y}=0$。第二式的负值仍须 $Z_{S+y}=1$。

## 二　同一个 v 只能取一次

若 $s=4S+y$ 为单位，则 $Z_s=Z_{s-S}=Z_{s-u}=0$，且 $Z_{2S+y}=0$，因为 $Z_x=1$ 且 $2S+y-x=s-u$。$(E'Z)_s=1$。实际 $U_sB_{2p}>0$ 迫 $W_s\ge0$。若 $L_s<0$，上节给 $Z_{S+y}=1,Z_\gamma=0$，$Z_y=0$ 由 S 禁距。第二式将给 $L_s=-2$，矛盾。因此 $L_s\ge0$。用两式相加得到
$$
                  L_s+L_{s-S}=-1 .
$$
故 $L_{s-S}=-1$，由 R62 负位归纳必有 $Z_y=1$，从第一式再得 $Z_\gamma=0$。两处 s 若同时出现，两个 y 之差就是两个单位的差，矛盾。故只剩 v。

## 三　从另一端排等号

换用长端。R53/supplement/shift 给 $J_x=1$，其中 $J=Z^-/(1+X^S)$。因 $x<S$ 有 $Z^-_x=1$。在 $Q=q+d$ 的记号下，$B^-_Q=h,\ B^-_{Q+S}=a,\ B^-_{Q+2S}=h$。由 R75/transfer 的式 (7) 取 $g=S,\ \eta=d$，第三个单位为 u。所需 $2S+d<u,\ u+d<q+S,\ u+S+d<2q$ 均由 $x>e$ 和前作成立。于是 $u<s\le u+S+d$ 内至少有一次命中。此区间内只有 v，因为 $u+S+d=4S+d-\rho<4S+x$ 且前作给 $v\ge4S$。故
$$
      (Q_{\rm mask} Z^-)_{d-\rho-t}=Z^-_{d-\rho-t}=1,\qquad Q_{\rm mask}=1+X^d+X^S .
$$
它与 $Z^-_x$ 的距离是 $e+t$。若 $t=0$，违反 e 禁距。证毕。以上没有将 $Z^+$ 与 $Z^-$ 视为同一掩码。

## 四　两端的附加强制位置

对短端取 $\eta=e+t$，则 $\eta<x$ 来自 $t<d-\rho$。$T_\eta=1$，且 $T_{S+\eta}=Z_{S+\eta}$，因为 $Z_{S+t},Z_{e+t}$ 都由 $Z_t=1$ 排除。若后者是零，用 R75 的式 (7)，$u+S+\eta<u+2S$ 内只能用 v，所以
$$
                  1=T_{S+\eta-(v-u)}=T_{e-\rho}=Z_{e-\rho}.
$$
然而 $x-(e-\rho)=d$，违反 $Z_x=1$。故有 $Z^+_{S+e+t}=1$。

再取长端任一 $0\le k<x-d$ 的 $Z^-_k=1$，$\eta=d+k$。则 $T^-_\eta=1$，其中 $T^-=(1+X^d+X^S)Z^-$。由 R53/supplement/shift 中三行阻断 $Z^-_{S+d+k}=0$（$k+2S<u$，且 $J_k=1$）；另外两项由 S 和 d 禁距为零。因此 $T^-_{S+\eta}=0$。R75 的式 (7) 必由 v 提供，于是
$$
                 Z^-_{k+d-\rho-t}+Z^-_{k-\rho-t}=1 .
$$
这是同一枚长端 Z 的条件平移关系。两端的两次调用都用到了 $\eta<x<S,\ 2S+\eta<u,\ u+\eta<p+S,\ u+S+\eta<2p$，长端则以更大的 q 代 p。
