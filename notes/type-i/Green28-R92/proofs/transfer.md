# R92　两次传递，覆盖 $g\ge2S$ 的全部小余量

**定理。** 在实际 I 型，$2g<v<3g$ 时令 $x=g-S$。下列三式不能同时成立。
$$
                 4\delta<b,\qquad x>2d+4\delta,\qquad
                 2x>S+d+4\delta .                                  \tag{12a}
$$
特别当 $g\ge2S$ 时
$$
                         4(v-2g)\ge b=2r .                          \tag{12}
$$
本页将审核侧[两次传递](../inputs/current/relay.md)中的大 g 条件去掉，代价是多读一次低位，共用到 $4\delta$。保留该稿的较强区间，二者可分别应用。

用 [R91](../../Green28-R91/proofs/four.md) 的 $p>4g$、第四单位至少为 $4g$、置换延长，以及[等差标记](ap.md)。反设 (12a) 全成立。于是 $4\delta+2d<S,\ S+4\delta+2d<g,\ 2S+4\delta+d<2g$。以下所有置换都要求起点小于 $2g$、末行小于 $4g$。

## 1　两排零

对 $j=0,\delta,2\delta,3\delta,4\delta$，有 $Z_j=1$，位置 j 取方向 1，且 $j+S<g$。在 j 和 $j+S$ 的两组置换中，g、v 两行均在 $3g$ 以前时，$L_j=L_{j+S}=1$ 已占满相应的 G 行。g 行总在此范围。v 行只需 $j\le3\delta$，故 $v+j+S<3g$。若 $s=g,v$ 且在上述范围，真实 $2p+s+j$ 和 $2p+s+j+S$ 行均由单位 s 配非零二次坐标激活，所以
$$
                   L_{s+j-b}=L_{s+j+2d}=0 .
$$
因 $j<b$，有 $G_{g+j-b}=0$，这已排掉 $G_{g+j+2d}$ 的中、末两格。若 $Z_{j+2d}=1$，首格又因 g 禁止，违反 $G_{g+j+2d}\ge L_{j+2d}=1$。故 $Z_{j+2d}=0$，从而
$$
 G_{g+j+2d}=0\quad(0\le j\le4\delta),\qquad
 G_{v+j+2d}=0\quad(0\le j\le3\delta).                                \tag{13}
$$
此处和下文涉及这些区间的 j 只取 $\delta$ 的倍数。第二式合用第一排在 $j+\delta$ 的零位。由于 $W$ 的使用都在 p 前，不用对更高行外推。

## 2　从一对标记得到一个新标记

若 $Z_k=Z_{k+\delta}=1,\ k+\delta<S$，并且 $k+\delta+S<g$，且两标记取方向 1，则
$$
                             Z_{g+k+\delta+d}=1 .                    \tag{14}
$$
事实上，$k+S$ 的置换首行用中格，g 行用末格，故 $Z_{v+k+S}=1$。在 $p+v+k+S$ 真实行已有首轻槽 a 和 v 的 $c_{k+S}=h$，故 $c_{g+k+\delta+S}=0$。回读同一系数所在的真实行 $p+g+k+\delta+S$，g 给 $c_{k+\delta+S}=h$，其余正单位只读整数。轻槽须补 a。首格与末格都禁掉，因 $g+k+\delta+S$ 行在置换中用末格，而 $Z_{g+k+\delta}$ 禁差 g。只剩 (14)。本节只用 $k+S+v,k+\delta+S+v<4g$。

这已给 $Z_{g+j+d}=1$ 于 $j=\delta,\ldots,4\delta$。后面还会用 (14) 于非倍数 k。凡 $0\le k,\ k+\delta<e,\ k+2\delta<\min(2e,g)$，若 $Z_k=1$，就有 $Z_{k+\delta}=1$ 且两者皆取方向 1。理由如下。在 $k+\delta<e$ 时，k 不能是方向 2，见 (7)。若下一位缺失，(9) 使最早方向 2 出现在 $i\le g+k+\delta-3S$，而 $i+2\delta<g$，违反 (8)。$k+2\delta<\min(2e,g)$ 时对下一位也可用 (7)。

## 3　先排掉正好跨过 g 的修正

取 $j=\delta,2\delta,3\delta$，写
$$
                  \beta_j=j+2S+d-g .
$$
证明 $Z_{\beta_j}=0$。这是 $j+2S+d$ 已跨过 g 时必须处理的一格。先证明
$$
      G_{S+j+\delta+2d}=0\quad\Longrightarrow\quad Z_{g+S+j+\delta+2d}=0.                          \tag{15}
$$
若前件成立而后件的标记为 1，则 $L_{g+S+j+\delta+2d}\ge1$（因为 $S+j+\delta+2d<g$）。这会使 $G_{v+j+S+2d}\ge1$。该行小于 $3g$，首格禁差 g，余两格在 (13) 之内，矛盾。

反设 $Z_{\beta_j}=1$。有 $\beta_j+\delta\le4\delta+S+d-x<e$，且 $\beta_j+2\delta<e+\delta<\min(2e,g)$。由 (12a) 末式又有 $\beta_j+\delta+S<g$。由第 2 节及 (14) 得
$$
       Z_{\beta_j+\delta}=1,\qquad Z_{2S+j+\delta+2d}=1.
$$
第一式还给 $Z_{S+j+\delta+d}=1$，因为 $\beta_j+\delta$ 取方向 1。故 $G_{S+j+\delta+2d}=0$（首格禁 d，中格由 (13) 前的低零，末格为负）。于是 (15) 适用。

在 $2S+j+\delta+2d$ 行，g 的修正为 $L_{\beta_j+\delta+d}=0$，因该指标小于 S 且禁 d。v 的下标为负。故此行 L 为正，进而 $G_{g+2S+j+\delta+2d}\ge1$，这里 $2S+j+\delta+2d< S+g<2g$。首格被 g 禁掉，末格被 (13) 禁掉，迫使中格为 1，与 (15) 矛盾。

## 4　再排掉第二层的两个位置

取 $j=\delta,2\delta$，写 $k=j+S+d$。若 $Z_k=1$，则 $k<g$，第 2 节使 $Z_{g+k-S}=1$。在 $k+v<3g$，$L_k=1$ 用尽 G，故 $L_{g+k+\delta}=0$。其 G 已有中格 $Z_{g+j+\delta+d}=1$，故 $G_{k+\delta}\ge1$。中格与 $Z_{j+\delta}$ 差 d，末格负，故 $Z_{k+\delta}=1$，也取方向 1。于是 $G_{S+j+\delta+2d}=0$，可用 (15)。

此时 $n=k+S$ 可达到 g。对 $n,n+\delta$，减 g 后分别是 $\beta_j,\beta_{j+\delta}$，两者均小于 e 且由上节无标记，故相应的 c 为整数，L 为零。因而
$$
     L_n=L_{n+\delta}=1,\qquad c_n=c_{n+\delta}=h .
$$
这里 $G_n,G_{n+\delta}$ 都用中格。两行的三行置换仍成立，因为 $n+\delta<2g,\ n+\delta+v\le 2g+2S+4\delta+d<4g$。g 行各用末格，故 $Z_{v+n}=1$。在 $p+v+n$ 里已满，故 $c_{g+n+\delta}=0$。回到 $p+g+n+\delta$ 行，g 给 h，v 读的 $c_{n-g}$ 是整数，不能遗漏它。轻槽补 a，首、末格分别由置换和 g 禁距排掉，故 $Z_{g+j+\delta+S+2d}=1$，违反 (15)。因此
$$
                         Z_{j+S+d}=0,\qquad j=\delta,2\delta.        \tag{16}
$$

## 5　最后的满行

对同样两个 j 置 $n_j=g+j+d+S$。有 $Z_{g+j+d}=1$，且 $G_{j+d}=0$。故 $L_{g+j+d}\ge1$，迫使 $G_{2g+j+d}\ge1$。首格被 g 禁，末格距 $Z_{v+j-\delta-2S}$ 为 d，故 $Z_{2g+j+d-S}=1$。

由 (16)、$Z_{j+2d}=Z_{j+d}=0$ 及 $j+d<S$ 得 $G_{j+S+d}=T_{j+S+d}=0$。所以 $L_{n_j}=1,\ c_{n_j}=h$，在 $n_j,n_j+g,n_j+v$ 的置换中依次使用中、末、首格。所需最远一行 $n_{2\delta}+v=3g+S+d+3\delta<4g$，这里用 $d+3\delta<x$。

$p+n_\delta+v$ 行已由首轻槽和 v 填满，故 $c_m=0$，其中 $m=n_\delta+v-g=n_{2\delta}+g$。在 $p+m$ 行 g 读 h，v 读整数 $c_{\delta+d+S}$，其后也只读整数。轻槽必须补 a。由置换首格禁用，末格与 $Z_{g+2\delta+d}$ 禁差 g。故必须 $Z_{m-e}=Z_{v+\delta+2d}=1$，与 (13) 冲突。(12) 得证。
