# 短端空段延至 $u+2S$

设实际 I 型第一正单位为 S，且 $S<x<2S$。按[上一轮](../../Green28-R79/proofs/audit.md)和 R62，令
$$
 u=3S+w,\quad v=4S+t,\qquad 0\le t<w<S.
$$
**v 后任意单位 $s\ge5S+w=u+2S$。** 以下加强[同期审核稿](../inputs/current/full.md)的 $v+S$ 界，在跨过 v 后保留它的扣项。只用短端的 $Z_i=[B^+_i=1]$。取
$$
 E=U-1-X^S,\quad G=(1+X^S+X^{2S})Z,\quad
 L=G/U,\quad W=(1-X^b)L,\quad
 Y=((1+X^e+X^S)/U)^2 Z .
$$
短端 $2p+j$ 实际非空时 $W_j\ge0$（$0\le j<p$）。$Y_i\ne0$ 保证 $B^+_{2p+i}>0$（$0\le i<p$）。全部展开在 $5S+w<p$ 之前。

## 1. 前段接口的范围

[R77 的短端归纳](../../Green28-R77/proofs/contact-check.md)在此给
$$
 \begin{gathered}
 Z_x=Z_t=1,\quad [4S,5S)\cap\operatorname{supp} U=\{v\},\\
 L_{4S+j}\ge-1,\quad L_{4S+j}<0\ \Rightarrow\
        Z_{S+j}=1,\quad Z_{j-w}=0\qquad(0\le j<S).
 \end{gathered}                                                     \tag{1}
$$
这里所需的扩展是 $w<e$ 放到 $w<S$。逐项核对如下。

* [R62 的三次段](../../Green28-R62/proofs/ladder.md)在 $3S+j<4S$ 不见 v，$L_{3S+j}=Z_{3S+j}+Z_{S+j}-Z_j-Z_{j-w}$。其负值只能是 −1，且要求 $Z_j=1$。这一步只用 $j<S<x$ 和二选一的起点 $j-b<2d$。取 $j=w$ 即得 $Z_x=1$。
* R77 的展开用 $\gamma=j-w$，现在仍有 $-S<\gamma<S$ 且 $4S+j<u+2S$。负 W 时由 $Y_{S+\gamma}\ne0$ 排掉 $Z_{S+\gamma}=1$，包括 $\gamma<0$ 的情况。非负 W 的负段归纳只读 $Y_{2S+j}$，其展开已含 $2Z_{j-e}$。在 $j<b$ 时前驱 $3S+j-b$ 的 $j-b-w<0$，没有新项。R77 在单位处用 $s-u=S+j-w$ 和 $Z_x=1$ 得 $Z_{2S+j}=0$，于是必须 $Z_j=1$，这样的 j 不可能有两处。以上均不要求 $w<e$。由严格间距已知 $v<5S$，没有把 R77 长端所用的 $d+w<S$ 一同外推。

## 2. 保留 v 项的负段

反设首个后继为 $s=5S+y,\ 0\le y<w$。取 $0\le i\le y,\ n=5S+i$。因 $n-u<2S$，所有 E 槽只读 $L_j=Z_j$。且 $i<w$ 给
$$
 \begin{aligned}
 L_n+L_{n-S}&=G_n-(EZ)_n,\\
 L_{n-S}&=Z_{4S+i}+Z_{2S+i}-Z_{S+i}+Z_i-Z_{S+i-w}-Z_{i-t}.
 \end{aligned}                                                     \tag{2}
$$
其中 $-Z_{i-t}$ 从 $i=t$ 开始出现。

归纳证明
$$
 L_n<0\quad\Rightarrow\quad
 L_n+L_{n-S}\ge0,\qquad Z_{2S+i}+Z_i\ge1 .                         \tag{3}
$$
若 $W_n<0$，真实行为空。任何 $j<2S,\ Z_j=1$ 都给
$Y_j=1+Z_{j-2e}-2Z_{j-S-e}\ne0$，因后两项不能同时有标记。故 $(EZ)_n=0$，两项和非负。

其余取 $L_n<0,\ W_n\ge0$，必有 $L_{n-b}<0$。若 $i\ge b$，按归纳有前驱两项和非负，且 $Z_{2S+i-b}+Z_{i-b}\ge1$。若 $i<b$，由 (1) 得 $L_{n-b}=-1,Z_{2S+i-b}=1,Z_{S+i-b-w}=0$。故
$L_{n-b-S}=Z_{4S+i-b}+Z_{2S+i-b}-Z_{S+i-b}-Z_{S+i-b-w}\ge1$。
首步也满足同一条件。

此时 $3S+i<u$。完整的二次坐标为
$$
 Y_{3S+i}=Z_{3S+i}+2Z_{2S+d+i}+Z_{2S+i-b}
 -2Z_{S+d+i}-2Z_{S+i-b}+2Z_{d+i}+3Z_{i-b}-2Z_{i-e}.             \tag{4}
$$
若 $Z_{i-b}=1$，两处扣项由 S、d 禁距消失，余下至多扣 2，故为正。否则 $Z_{2S+i-b}=1$，前两处扣项由 d、S 禁距消失。若 (4) 为零，则必有 $Z_{i-e}=Z_{3S+i}=1$，后一项由奇偶性得到。此时 $Z_i=Z_{4S+i}=Z_{2S+i}=0$，由 (2) 第二式得 $L_{n-S}\le0$。但 $G_n\ge1$ 且 $(EZ)_n\le1$，所以 $L_n\ge0$，矛盾。这样直接处理了 $i\ge e$ 的抵消。

故 (4) 非零，S 槽使 $2p+n-S$ 非空，$W_{n-S}\ge0$。前驱两项和非负，于是本步两项和也非负。

最后，负的 $L_n$ 已迫 $L_{n-S}>0$。若 $Z_{4S+i}=0$，用 (2) 得 $Z_{2S+i}+Z_i\ge1$。若为 1，S 槽在 n 处占满 UZ，故 $(EZ)_n=0,\ G_n\ge1$，此时 $L_{n-S}\ge2$，同样得第二结论。归纳中 v 的新项只有减号，不会削弱这一步。

## 3. 终点

在 s 处，$Z_s=Z_{s-S}=0$，且 $Z_{s-2S}=0$ 因 $Z_x=1$ 和单位差 $s-u$。所以 $G_s=0,\ (EZ)_s=1$，两项和等于 −1。(3) 迫 $L_s\ge0$，于是 $L_{s-S}<0$。(1) 给 $Z_{S+y}=1$，与 $Z_t=1$ 相差 $s-v=S+y-t>0$，矛盾。

证明在 $y=w$ 前停止。到 $n=u+2S$ 时 u 槽由 $Z_{2S}$ 改读 $L_{2S}=Z_{2S}+1$。[长端](close.md)保留了从这一点开始的所有可能接手。
