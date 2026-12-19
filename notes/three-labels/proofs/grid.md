# R54 复核补充 · 再用一次二选一

**范围。** 仅限 I 型、$U_S=0,\ p<2u+S$。记号见[原始归约](r53/setup.md)。设
$$
 b=2r,\quad e=b+d,\quad S=b+2d,\quad u=S+x,\quad
 \lambda=d-r,\quad \eta=p-d-2u .
$$
从短端读第二枚的单位位置 Z。由[研究稿的窄段证明](r54/narrow.md)，$d>r,\ 0<x\le\eta<e,\ x<d$（$x=d$ 由禁整除排除），
$$
 Z_\lambda=Z_{2\lambda}=1,\quad Z_{\lambda-x}=0,\quad Z_{2d}=0.
$$
最后一个零来自 $2d-\lambda=r+d$ 的交叉禁距。负下标取零。记 $R=1+X^S+X^{2S},\ L=RZ/U,\ W_i=L_i-L_{i-b}$。

**结论。** 在上述窄段，
$$
 \boxed{Z_{2S-b}=1,\quad Z_{S-x}=0,\quad x\ge14.}
$$
更精确地，若 $Z_{2\lambda-x}=1$，则 $Z_{\eta+\lambda}=0$，$Z_{\eta-x}=Z_\eta=Z_{\eta+x}=1$，$\eta\ge d+x$，且 $r<x<2r$。本页是冻结研究包以后的审核侧推导，依赖前轮纸面引理。

## 1. 第二个起点的等号

先假设 $Z_{2\lambda-x}=1$。取 $k=\lambda<d$。因 $Z_{\lambda-x}=0$，它是起点。窄段中 $p<3u$，L 在 $[0,p)$ 非负，[计数证明](r54/count.md)的 $T=p$。取高位且有补偿的等号情形。令
$$
 N=p-d+\lambda=p-r=2u+\nu,\qquad \nu=\eta+\lambda<S,\qquad M_0=N-b=p-e+\lambda.
$$
这里把 $p-e+\lambda$ 记作 $M_0$，与研究稿的 $M=e+S+\lambda$ 区分。该等号情形给
$$
 Z_{M_0}=1,\quad U_v Z_{N-v}=1\quad\text{对某个 }v>e+S+\lambda .
$$
特别地 $v>u$。[R53 窄段](r53/progression.md)在 $(0,2u)$ 只有 u 一个单位，故 $v\ge2u$。而 [R53 的非负性与计数](r53/third.md)使 u 和 v 成为 p 前仅有的正单位。

设 $\zeta=N-v\in[0,\nu]$。有 $L_\zeta=1$，因为 $\zeta<S$ 且 $Z_\zeta=1$。配对唯一性给 $Z_N=Z_{N-u}=0$。由于 S 是禁距，$(RZ)_N\le1$，故
$$
 1\ge(UL)_N=L_N+L_{N-u}+L_\zeta,\qquad L_N=L_{N-u}=0.
$$
单位 v 在 $2p+N$ 处读到 $B_{2p+\zeta}$，其二次坐标为 $(P^2Z)_\zeta\ge1$，所以 $W_N\ge0$，从而 $L_{M_0}=0$。又 $Z_{M_0}=1$，故 $Z_{M_0-v}=0$。因 $M_0-v=\zeta-b<S$，有 $L_{M_0-v}=0$。比较 $(UL)_{M_0}\ge1$ 得
$$
 L_{M_0-u}\ge1,\qquad W_{N-u}=L_{N-u}-L_{M_0-u}<0 .
$$
于是真实行 $2p+N-u$ 必为空。若 $Z_\nu=1$，单位 u 会在此处读到二次坐标至少为 1 的 $B_{2p+\nu}$，矛盾。所以 $Z_\nu=0$。

[R53 的三点链](r53/progression.md)在 $\eta,\eta+\lambda$ 中至少一处有三项。现在只剩 $Z_{\eta-x}=Z_\eta=Z_{\eta+x}=1$。若 $\eta-x<d$，[研究稿的传递律](r54/residues.md)先给 $Z_{\eta-x+\lambda}=1$，再沿 x 前进一格给 $Z_{\nu}=1$，因为 $\nu<S$。所以
$$
              \eta\ge d+x,\quad x<b,\quad p>3S-b .
$$
最后一式用 $p=2u+d+\eta$ 以及 $3S-b=2S+2d$。

还可得到 $x>r$。设 $w=x+\nu-b$。因 $\nu<e+\lambda=S-r$ 且 $x<b$，有 $w<S$。在 $M_0-u=S+w<2S$，$Z_{M_0-u}=0$，故
$$
                  1\le L_{M_0-u}=Z_w-Z_{w-x}.
$$
这一步从等式本身才推出 $w\ge0$。若 $w<2d$，则 $w+b=x+\nu<S$。在 $N-u=S+w+b$ 处，已知 $Z_{N-u}=Z_\nu=L_{N-u}=0$，代入同一展开得 $Z_{w+b}=0$。这与起点 w 的[二选一](r54/first.md)矛盾，因为另一位置 $2e+w=N-u$ 亦为零。因此 $w\ge2d$，即 $x+\eta\ge d+3r$，配合 $\eta<d+2r$ 得 $x>r$。

## 2. 不论是否为起点，都要填上同一格

从 $2\lambda$ 沿 x 后退，只要前一位仍有单位就继续。终得一个起点 $k=2\lambda-mx$，其中 $m\ge0$。因 $k\le2\lambda<2d$ 且 $b+2\lambda=2d<S$，$Z_{2d}=0$ 使 $Z_{b+k}=0$。二选一给 $Z_{2e+k}=1$。

若 $m=0$，便有 $Z_{2e+2\lambda}=Z_{2S-b}=1$。若 $m>0$，第一节已证 $p>3S-b$，恰好够把高位向前逐格推至同一终点。具体地，对
$$
              j=2e+k+x,\ldots,2e+2\lambda=2S-b
$$
每次增加 x，设 $Z_{j-x}=1$。因 $j-x<2S$，在该点 S 前驱与正单位配对都被禁止，故 $L_{j-x}=1$。又 $S+j=u+(j-x)$，故 $Z_{S+j}=0$。因 $j-S\le2d$ 且与 $2d$ 同余模 x，前缀递推的逆否命题给 $Z_{j-S}=0$。此处 $S+j\le3S-b<p<3u$，故
$$
               1\le(UL)_{S+j}=Z_j .
$$
归纳完成。两种情形都得到 $Z_{2S-b}=1$，因此 $L_{2S-b}=1$。

反设 $Z_{S-x}=1$。在 $2S=u+(S-x)$ 有单位配对，故 $Z_{2S}=0$。又 $Z_S=0$，且 $2S<2u$，所以 $L_{2S}=1-Z_{S-x}=0$。这使 $W_{2S}=-1$。然而 $2S<p$，在真实行 $2p+2S$ 中 u 读 $B_{2p+S-x}$，二次坐标至少为 1。矛盾。故
$$
 Z_{S-x}=0,\qquad Z_z=0\quad(0\le z<S,\ z\equiv S\bmod x).
$$
后一式由前缀递推得到，特别有 $x\nmid S$。

## 3. 步长 11、12、13

另有 $Z_{2d-r}=0$，因为 $2d-r=\lambda+d<S$，与 $\lambda$ 相距 d。因此 $x\nmid(2d-r)$。把这条与 $x\nmid S$ 加入[研究稿的余数条件](r54/residues.md)。下表中计数为有序余数对 $(r,d)\bmod x$，逐对穷尽的逻辑见 [arith.py](../checks/grid.py) 中的 modtests。

| x | 原筛选 | 加两条禁整除 | 结果 |
|---|---:|---:|---|
| 6 至 10 | 各 0 | 各 0 | 原排除保留 |
| 11 | 10 | 0 | 原剩余全有 $r\equiv2d$ |
| 12 | 12 | 4 | 还需使用 $\eta$ |
| 13 | 12 | 0 | 原剩余全有 $r\equiv2d$ |
| 14 | 42 | 24 | 仅表示筛选未穷尽 |

当 $x=12$，四对依次为 $(1,7),(5,11),(7,1),(11,5)$。r 可逆，$d\equiv7r$，$\lambda\equiv6r$。由于 $2\lambda$ 是正的 12 倍数且 $2\lambda<S$，必有 $Z_{2\lambda-x}=1$。第一节给 $Z_\eta=1,\ Z_{\eta+\lambda}=0$。下面只在模 12 的表中以 r 为单位列余数，位置本身始终用实际下标。

| $\eta/r$ 的禁余数（模 12） | 理由 |
|---|---|
| $1,7,8,9,3,5$ | 分别来自 $r,d,r+d,e,S-r,S+r$ 的前缀与[越界禁位](r54/supplement/wrap.md) |
| $4$ | 第二节排除了 S 的余数类 |
| $0,6$ | 若 $\eta$ 命中任一，则 $\eta+\lambda<S$ 可从 $\lambda$ 或 0 沿 x 到达 |
| $2$ | 对应 $2d$。若 $\eta\le2d$，将 $\eta$ 移至 $2d$。若 $\eta>2d$，从 $\lambda$ 移至 $\eta-(r+d)$，再用禁距 $r+d$ |
| $10$ | 对应 $3r+d>\eta$。从 $\eta$ 移至该处会与 $2e$ 相距 $r+d$，且 $3r+d<S$ |
| $11$ | 对应 $\lambda-d$。从 $\lambda$ 移至 $\eta+d<S$ 会违反禁距 d |

十二个余数全部排除。这证明原始步长 $x\ge14$。这里只对原始 $x=12$ 使用了 $\eta$ 的整张表，不能假设所有下标都能整除某个共同因子。

## 4. 从单个起点扩展到一整段

在窄段中还有
$$
 \boxed{\ 0\le j,\ b+j<d,\ Z_j=1\quad\Longrightarrow\quad Z_{2e+j}=1\ },\qquad x\nmid(d-5r).
$$
若 $Z_{b+j}=1$，研究稿的传递律会给 $Z_{b+j+\lambda}=1$，它与 j 相距 $r+d$，故 $Z_{b+j}=0$。从 j 沿 x 后退到起点 k，途中每个单位 i 都有 $b+i<d$，所以 $Z_{b+i}=0$。起点的二选一给 $Z_{2e+k}=1$。然后沿 x 前进，对每个后续位置取 $s=2e+i$。有 $s-S=b+i$，$S+s=2S+b+i<2S+d<p$，且 $s<2S$。由 $Z_{s-x}=1$ 得 $L_{s-x}=1$、$Z_{S+s}=0$，所以
$$
                   1\le (UL)_{S+s}=Z_s+Z_{b+i}=Z_s .
$$
这就逐项推至 $2e+j$。

若 $x\mid(d-5r)$，分两种情况。若 $d\le5r$，则 $2\lambda\le 3r+d<S$，从 $2\lambda$ 沿 x 移至 $3r+d$ 会与 $2e$ 冲突。若 $d>5r$，用 $j=d-5r$。它是 S 之前的 x 倍数，且 $b+j=d-3r<d$。刚证的整段平移给 $Z_{2e+j}=1$，而 $2e+j-2\lambda=r+d$，再次冲突。所用交叉位置均低于 $2p$。

**边界示例。** $r=1,d=19,x=14,\eta=14,p=141$ 能通过第三节的余数表和研究稿的数值界。此时 $\lambda=18,\ e=21$，已有 $Z_{36}=Z_{14}=1$。整段平移使 $Z_{56}=1$，这与 36 相距 20，正是 $r+d$。这一组因而被排除。表中步长 14 的 24 对余数加入本节条件后还有 18 对。通过余数筛选不能保证存在真实分解。

[算术复核记录](../checks/grid.txt) · [复核与阶段判断](../README.md)
