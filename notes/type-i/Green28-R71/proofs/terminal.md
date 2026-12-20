# R71 · $4u$ 处的零值空行

沿用 [R69 的定义](../../Green28-R69/proofs/local.md) 和 [R70 的递推](../../Green28-R70/proofs/four.md)。令
$$
 \kappa=\min(b,x).
$$
审核侧指出，末行反证只需假定一个特定位置非负。再保留 $J\ge2S$ 的一个额外读法，去掉 $\lambda<S-x$。对任意 p 和三种选择均得
$$
 s=4u+\lambda,\quad 0\le\lambda<\kappa,\quad U_s=1,\quad G_s=0
 \quad\Longrightarrow\quad Z_\lambda=1 .       \tag{1}
$$
所以 $[0,4u+\kappa)$ 最多四个单位，含常数位。这里 $\kappa$ 严格为正。

## 1. 相邻前驱的符号

若 $L_{s-u}<0$，因为 $s-u-b<3u$，必有 $W_{s-u}<0$。到 $s-u<4u$ 仅有 0、u 及至多一个 $v>2u$，由 R70 式 (3) 得 $Z_\lambda=1$。下文将证明即使 $L_{s-u}\ge0$ 也有 $Z_\lambda=1$。若有两个这样的 s，则两项 $U_{D-s} Z_\lambda$ 在 $D-4u$ 碰撞。其余正单位若 $G_s=1$，只能分别各用一次 S 和 $2S$，故计数成立。以下反设
$$
                         L_{s-u}\ge0 .                          \tag{2}
$$

## 2. 末行降为零时的六格

由 $s-b<4u$，R70 第 4 节的最早 $-2$ 反证给 $L_{s-b}\ge-1$。在 s 的其他正单位前驱处，下标均严格小于 $3u$（因单位大于 $2u$），故非负。这里允许 $[4u,s)$ 已有单位。由 $G_s=0$ 和 $W_s\ge0$ 得 $-1\le L_{s-b}\le L_s\le-1$，故 $L_{s-u}=0$。从 $s-b$ 向下找同余负串的起点，再用 R70 第 3 节推进到
$$
 j=u+\lambda-b,\quad L_{2u+j}\ge1,\qquad
                 Z_j=1\quad\text{或}\quad L_{u+j}\ge1 .         \tag{3}
$$
注意 **此处停止在 $j<u$**。不对 $j+b\ge u$ 套用旧递推。设
$$
 n=s-u,\qquad J=u+\lambda,\qquad K=2u+\lambda,\qquad w=K-v .
$$
有 $L_n=0$，但 $W_n=L_n-L_{2u+j}<0$，真实 $2p+n$ 仍为空。

按六个偏移 $0,e,S,2e,M=e+S,2S$ 的次序用权 $1,2,4,8,16,32$ 编码。下表列出位置 $(\lambda,w,J,u+w,K,n)$ 的必要候选。缺 v 时 w 与 $u+w$ 项为零，$w<0$ 时保留可能非负的 $u+w$。
$$
\begin{array}{c|rrrrrr}
 &\lambda&w&J&u+w&K&n\\ \hline
 1&0&0&0&0&0&0\\
 2&1&0&12&0&34&1\\
 3&1&1&4&4&34&16\\
 4&1&0&34&0&12&1
\end{array}                                                    \tag{4}
$$
第 4 行是让 J 越过 $2S$ 后的新增读法。它本身给出 $Z_\lambda=1$，不需要判它能否实现。以下手证 **仅在 $\alpha=Z_\lambda=0$ 时必须全零**，足够证明 (1)。不依赖程序对其它行的穷尽性。

写 $\beta=Z_w$，由于 $w<\lambda<b<e$，空行给
$$
 F_{u+w}=2\beta,\qquad F_K=2F_J+2\beta,\qquad
 G_n=G_K-G_J-\beta,\qquad
 \mathbf t_n=\mathbf t_K-\mathbf t_J-(\beta,0,0)+\mathbf h_{u+w}.
$$
这里 $L_{u+w}=0$，因 $\beta=1$ 时 u 禁距使 $G_{u+w}\le1$ 且 $L_w=1$，$\beta=0$ 时 $F_{u+w}=0$。

* 若 $\beta=1$，则 $F_J=0,F_K=2$，$\mathbf h_{u+w}=\mathbf t_{u+w}-(1,0,0)$。要首分量非负，$u+w$ 与 K 都要给首分量。$u+w$ 不能用偏移 0 且 $G_{u+w}=1$，所以须用 S。K 的 0 槽由 v 禁距排除，S 槽由 $v-u$ 禁距及 $u+w$ 的 S 槽排除。只余 e 槽，故 $G_K=0$，与 $G_n\ge0$ 矛盾。
* 若 $\beta=0$，则 $\mathbf h_{u+w}=0$。若 $F_J=1$，则 $F_K=2$。J 独用 0 或 $2S$ 时，K 不能复用相同偏移，须有相应的首或末分量且 $G_K\ge1$，只能用 S。故 $\mathbf t_n$ 为 001 或 100，违反 $G_n=0$。J 独用 $2e$ 时 K 须用 e 或 M，故 $G_K=0$，而 $\mathbf t_n$ 为 100 或 001，仍矛盾。

因此 $\alpha=0$ 时只余全零行。特别 K 的 $2e$ 槽为零，即 $Z_{x+j}=0$。这排除了 (3) 的 $L_{u+j}\ge1$ 选项，因它和 $L_{2u+j}\ge1$ 强迫 $Z_{x+j}=1$，见 R70 第 3 节。遂 $Z_j=1$。

## 3. 全零行不能中止传播

现在 $G_J=G_K=0$。由 $Z_j=1$ 沿 $-x$ 回到起点 k，仿 R70 第 3 节。唯一新增的边界是 $J-x=S+\lambda$。若 $Z_{J-x}=1$，u 禁距给 $Z_{S+J}=0$，故 $G_{S+J}=0$，与 $L_{J-x}=1$ 矛盾。又 $Z_\lambda=0$，所以 $G_{J-x}=L_{J-x}=0$。再往下 $J-2x<S$，其余步骤适用原递推。

起点 $L_{S+k}=1$，$F_{2e+k}>0$，且 $2e+k\le S+J<2u$，故 $L_{2e+k}=1$。沿 x 回到 j 得 $L_{S+J}=Z_{S+J}=1$。因此 $G_{u+S+J}\ge1$，因为 $u+S+J<3u$（$\lambda<x$）。第一格由 u 禁距排空，另两格均在 $G_K=0$ 内，矛盾。至此闭合 (1)。
