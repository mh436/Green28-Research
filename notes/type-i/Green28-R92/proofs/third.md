# R92　用末段负值追第三步的补项

[四步证明](transfer.md)有一处可以提前停止。假设 $3\delta<b$，且
$$
               x>2d+3\delta,\qquad 2x>S+d+3\delta,\qquad x=g-S .
                                                               \tag{21}
$$
则必有
$$
 \boxed{\ 0\le\gamma=2S+3\delta+d-g-b<d,\qquad
          Z_\gamma=Z_{\gamma+b}=1,\qquad L_{3g+\gamma}=L_{3g+\gamma+b}=-1.\ }       \tag{22}
$$
特别若 $g\ge2S+d$，则 **$3\delta\ge b$**。事实上此时 $3\delta<b$ 会保证 (21)，却使 $\gamma<0$。这比审核稿[大 g 区间](../inputs/current/relay.md)少要求 $3\delta+d$ 的余量。

## 1　哪些行保持不变

在[四步证明](transfer.md)中只取前三步。首节在 g 行用到 $j=0,\delta,2\delta,3\delta$，v 行用到 $j=0,\delta,2\delta$。式 (13) 相应只取这两段。式 (14) 仍给出 $Z_{g+j+d}=1$ 对 $j=\delta,2\delta,3\delta$。式 (15) 及其后的 $\beta_j$ 零位只取 $j=\delta,2\delta$。各自最大读数都少了一步，由 (21) 及 $3\delta<b$ 给出原来的严格余量。例如 $\beta_{2\delta}+\delta=\beta_{3\delta}<e,\ \beta_{3\delta}+S<g$。

记 $k_j=S+j+d,\ N_j=k_j+S,\ \beta_j=N_j-g$。代入四步证明第 4 节得到 $Z_{k_\delta}=0$。若 $Z_{k_{2\delta}}=0$ 也成立，第 5 节逐项可用，尤其 $3g+S+d+3\delta<4g$，矛盾。所以 $Z_{k_{2\delta}}=1$。如第四节前半，推出 $Z_{k_{3\delta}}=1$，它也取方向 1。

## 2　末行回退

写 $\xi=\beta_{3\delta}$。有 $\xi<e,\ \xi+\delta<g$，因为 $e+\delta<g$。故即使 $\xi\ge0$，也有 $N_{3\delta}+v=3g+\xi+\delta<4g$。若 $Z_{\xi}=0$，则 $L_{N_{2\delta}}=L_{N_{3\delta}}=1$，两组置换仍可用。四步证明第 4 节余下的满行矛盾仍成立。于是必有 $Z_{\xi}=1,\ 0\le \xi<e$。

此时 $G_{N_{3\delta}}=1$ 由中格给出，$L_{N_{3\delta}}=1-L_{\xi}=0$。同时 $G_{g+N_{3\delta}}$ 有末格 $Z_{g+3\delta+d}=1$，而
$$
       g+N_{3\delta}-v=\xi-\delta=\beta_{2\delta},\qquad
       L_{\beta_{2\delta}}=0.
$$
所以 $L_{g+N_{3\delta}}\ge1$。置 $m=N_{2\delta}+v=3g+\xi$。在 $N_{2\delta}$ 的置换中 $G_m=1$，但 v 的 $L_{N_{2\delta}}=1$ 之外，g 还读 $L_{g+N_{3\delta}}\ge1$。故 $L_m=-1$。

又 $Y_{N_{2\delta}}=F_{N_{2\delta}}-2F_{\beta_{2\delta}}>0$，因为 $Z_{k_{2\delta}}=1,\ \beta_{2\delta}<e,\ Z_{\beta_{2\delta}}=0$，且 $N_{2\delta}<2g$。实际 $2p+m$ 行由 v 激活，故 $W_m\ge0$。于是
$$
                 L_{m-b}=-1,\qquad \xi\ge b .
$$
由[负串引理](../../Green28-R91/proofs/beyond.md)有 $G_{g+\xi-b}>0$。另一方面，$Y_{\xi}=1$ 使 $W_{g+\xi}\ge0$，而 $L_{g+\xi}=0$，故 $L_{g+\xi-b}=0$。只剩 $L_{\xi-b}=G_{g+\xi-b}>0$。因 $0\le \xi-b<d$，得 $Z_{\xi-b}=1$，即 (22)。

这里压低的是出现第三步补项时的 g 上限，未排除 $\gamma=0$。若 $3\delta=b$，首节的 $j-b<0$ 首次失效，不把结论改成严格 $3\delta>b$。
