# 不要求整除的小余量排除

在 R90 的实际 I 型中取 $v=2g+\delta,\ 0<\delta<g$。沿用短端记号 $b=2r,\ S=b+2d,\ e=b+d$。本页证明
$$\boxed{3\delta<b,\qquad g>2S+3\delta+2d\quad\Longrightarrow\quad\bot.}$$
证明不假定 $\delta$ 整除任一固定禁距。输入是 R90 的首次换向、第二方向双读数和[正余量越界引理](positive.md)。所用 $p\ge 4g-S-d$ 由 R76。设 $R=\min(p,4g-S)$。所有在 $3g$ 以上调用的置换都核对到严格小于 R。

## 1　连续四个方向 1 和两排空位

R90 双读数的推论是，只要 $\delta\le S$，便不存在满足
$$t+2\delta<g-2d$$
的方向 2 标记 t。确实有则取最早者，$3g+t+2\delta-e<4g-S-d\le p$，正落入双读数。下文说方向时，均按三行置换在偏移 $0,S,2S$ 的列号。

在 $t=0,\delta,2\delta$ 依次应用首次换向。若 t 是标记，则它取方向 1，因 $t+2\delta\le4\delta<g-2d$。又 $t+\delta\le3\delta<b<S$。若 $Z_{t+\delta}=0$，必须有标记 $i=g+t+\delta-3S$，它不能为负。由 $i+S<g-\delta$，在 $i+S$ 的三行中，首行用中格，g 行用首格 $Z_{v+t-2S}$，所以 i 不能取方向 1，否则同一行的末格也命中。然而 $i+2\delta\le g+5\delta-3S<g-2d$ 也排掉方向 2。故
$$Z_j=1,\quad \sigma(j)=1,\quad j=0,\delta,2\delta,3\delta.$$
这里最后一处用 $5\delta<g-2d$。

这些 j 及 $j+S$ 小于 $g-\delta$。对 $s=g,v$，有 $L_{s+j}=L_{s+j+S}=0$，因为 $L_j=L_{j+S}=1$ 已用尽相应的 G 行。真实 $2p+s+j,2p+s+j+S$ 行由单位 s 配二次坐标 $Y_j=F_j>0,Y_{j+S}=F_{j+S}>0$ 激活，所以 W 非负。于是
$$L_{s+j-b}=L_{s+j+2d}=0.\tag{1}$$
由 $j<b$ 得 $G_{g+j-b}=0$。若 $Z_{j+2d}=1$，它不能是方向 2，因 $5\delta+2d<g-2d$。方向 1 又要求 $Z_{g+j-b}=1$。因此 $G_{j+2d}=Z_{j+2d}=0$。由 (1) 和 $v-g=g+\delta$，
$$G_{g+j+2d}=0,\qquad G_{v+j+2d}=0\quad(j=0,\delta,2\delta).\tag{2}$$
第二式还用了 $j+\delta$ 处的 (1)。

## 2　两组相邻标记传递一次

若 $Z_k=Z_{k+\delta}=1$，两者方向 1，且 $k+\delta+S<g,\ k+\delta+S+v<R$，则
$$Z_{g+k+\delta+d}=1.\tag{3}$$
确实，$k+S$ 行用中格，$g+k+S$ 行用末格，故 $Z_{v+k+S}=1$。在实际 $p+v+k+S$ 行，v 读 $c_{k+S}=h$，首轻项给 a，故 $c_{g+k+\delta+S}=0$。回到 $p+g+k+\delta+S$，g 读 $c_{k+\delta+S}=h$，v 及以后只读整数，必须 $T_{g+k+\delta+S}=1$。首格因与已知 $Z_{g+k+\delta-S}$ 同时属于 $G_{g+k+\delta+S}$ 而排除，末格因与 $Z_{k+\delta}$ 差 g 排除，故得 (3)。这里 $k+\delta+S$ 的三行置换可由越界引理保证。

取 $k=0,\delta,2\delta$，得
$$Z_{g+j+d}=1,\quad j=\delta,2\delta,3\delta.$$

## 3　第二层的标记一个也不能有

写 $X_j=Z_{j+S+d}$。取 $j=\delta,2\delta$。若 $X_j=1$，它用方向 1，因 $Z_{g+j+d}=1$。在 $v+j+S+d$ 行，$L_{j+S+d}=1$ 已用尽 G，故 $L_{g+j+\delta+S+d}=0$。该 G 行已有中格 $Z_{g+j+\delta+d}=1$，所以
$$G_{j+\delta+S+d}\ge1.$$
其余两格 $Z_{j+\delta+d}$ 与 $Z_{j+\delta}$ 差 d，$j+\delta+d-S<0$，故 $X_{j+\delta}=1$。它也为方向 1。这些置换使用的下标都够低，因为 $j+2\delta+S+d<g$。

取 $k=j+S+d$ 再用 (3)，给出 $Z_{g+j+\delta+S+2d}=1$。所需 $k+\delta+S\le2S+3\delta+d<g$，且 $k+\delta+S+v\le2g+2S+4\delta+d<R$，最后一步可由 $g>2S+3\delta+2d$ 推出。又 $G_{j+\delta+S+2d}=0$，首格与 $X_{j+\delta}$ 差 d，中格在第 1 节已排掉，末格因为 $j+\delta<b$ 越过零点。故 $L_{g+j+\delta+S+2d}\ge1$，于是
$$G_{v+j+S+2d}\ge1.$$
这里 $v+j+S+2d<3g$。其首格与刚证的标记差 g，另两格均在 (2) 的 $G_{v+j+2d}$ 内。矛盾，故
$$X_\delta=X_{2\delta}=0.\tag{4}$$

## 4　都为空也不可能

取 $j=\delta,2\delta$，写 $k_j=g+j+d,\ n_j=k_j+S$。第 2 节给 $Z_{k_j}=1$。因 $G_{j+d}=0$，$L_{k_j}\ge1$。故 $G_{2g+j+d}\ge1$，其首格因与 $Z_{k_j}$ 差 g 被禁，末格与 $Z_{v+j-\delta-2S}$ 差 d 被禁（$j-\delta$ 方向 1）。于是
$$Z_{2g+j+d-S}=1.$$
又 (4) 给 $G_{j+d+S}=T_{j+d+S}=0$，因为还用到 $Z_{j+d}=Z_{j+2d}=0$ 及 $j+d-S<0$。故 $L_{n_j}\ge1,\ c_{n_j}=h$。在 $n_j,n_j+g,n_j+v$ 的置换阵中，第一行用中格，第二行用末格，第三行用首格。此处关键余量是
$$n_j+v\le3g+3\delta+d+S<4g-S-d\le p,\qquad n_j+v<R.$$

现在在 $p+n_\delta+v$ 行，首轻项给 a，v 读 h，所以 $c_{n_\delta+v-g}=0$。令 $m=n_\delta+v-g=n_{2\delta}+g$。在 $p+m$ 行，g 读 $c_{n_{2\delta}}=h$，v 读整数 $c_{\delta+d+S}$，更远只读整数。故 $T_m=1$。上段 $n_{2\delta}$ 置换的第二行已用末格，禁止 $Z_m$。又 $Z_{m-S}=0$，因与 $Z_{k_{2\delta}}$ 差 g。唯一余下的 $Z_{m-e}=Z_{v+\delta+2d}$ 与 (2) 矛盾。

证明只用实际概率和补足 1，不要求有统一的支撑间距，也没有给 g 设上界。
