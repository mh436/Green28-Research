# I 型的合并推论

这是审核侧建议的合并界。短距离分支采用本轮的[新定理](bound.md)，$u>2S$ 另用审核侧的 [R68 端点补证](../inputs/review/endpoint.md)。本页列出用到的具体步骤，便于分开复核。所有结论均在既有 I 型归约内，$D=2p+r+S$ 是第一枚的跨度。

## 1. 核对外侧端点

设 $U_S=0,\ u=2S+t,\ t>0$，由前作 $p=2u+S+\theta,\theta\ge0$。要用的加强是 $j=t+\theta\ge d+1$。反设 $j\le d$，于是 $\theta<d$ 且 $p<3u$，L 在 p 前非负。这里沿用 [R68/global](../../Green28-R68/proofs/global.md) 及端点补证的符号，特别 $\lambda=d-r$。在 $p<3u$ 时，低位与无补偿都要求在 $2S$ 以前有额外单位，因此
$$
 Z_i=1,\ 0\le i<2d\Longrightarrow Z_{2e+i}=1,\qquad
 Z_i=1,\ 0\le i<d\Longrightarrow Z_{i+\lambda}=1.
$$
取 $i=0$，排除 $d=r$ 及 $\lambda=1$ 后得到 $d\ge r+2$。这一步只需 $p<3u$，后面分流会单独用到。由原间隔引理，下一单位至少在 $u+2S$。

R68/global 第 3 节给 $Z_m=((U-1)Z)_n=1$，$m=p-e,n=p-d$。复核端点有三处须保留严格范围。

1. 命中 $Z_{n-s}$ 的大单位 $s\ge u+2S$ 使 $n-s\le S+j-d\le S$，等号因 $Z_S=0$ 不可能。$s=u$ 时用 $e+\theta<S$。据此该节的占满推导仍给 $L_{m-u}\ge1,Z_{n-u-S}=0$。
2. 写 $k=m-u-S=S+d+j$。若 $j<d$，则 $Z_{k-S}=1$ 会推得 $Z_{n-u-S}=1$。若 $j=d$，$k-S=2d$ 超出严格高位范围，但 $2d-\lambda=d+r$，故仍由 $Z_\lambda=1$ 排除。结合 $Z_{m-u}=0$ 得 $Z_k=1$。
3. 写 $N=p-r$。R68/global 第 4 节给出 $Z_N=Z_{N-S}=0$，某正单位 s 使 $Z_{N-s}+Z_{N-S-s}=1$。当 $s=u$ 时 $N-u-S-k=r+d$，故 $Z_{N-u}=1$。记 $\nu=N-2u=S+\theta-r$，$Z_\nu=0$。若 $\theta\ge r$，不能省略 $G_\nu$ 中的 $Z_{\theta-r}$。若这一位为 1，补偿再取高得到 $Z_{S+d+\theta}=1$。反向 $q+S$ 命中 $Z_{N-u}$，故 $(UB)_{2p-u+S}=0$。读真实 $2p-2u+S$ 行，0 槽读零，$p+e$ 槽读到上述单位，$s\ge u+2S$ 只读整数。故 u 槽必读非整数 $B_{p+\theta-t}$，迫 $\ell=\theta-t\ge0,Z_\ell=1$。但 $G_{u+\ell}$ 三格因 u、d、r 禁距全零，与 $L_\ell=1$ 矛盾。

因此 $s=u$ 时 $G_\nu=0$，$L_{N-u}\ge1$。其余 s 有 $N-s<u$，故也有 $L_{N-s}\ge1$。于是 $Z_{N-2S}=1$。反向 $q+S$ 命中它，使 $(UB)_{2p-S}=0$。再下移 u，$p+e$ 读 $Z_k$，u 槽只好读非整数 $B_{p+\theta}$，所以 $Z_\theta=1$。$G_{u+\theta}$ 经 u 及 d 禁距只剩 $Z_j=1$。等号 $j=d$ 违反 d 禁距。严格内区间 $j<d$ 时 $Z_{2e+j}=1$，故 $G_{S+e+j}=0$，但 $c_{e+j}=h$ 使 $W_{S+e+j}\ge0$，迫 $L_k=0$，与 $Z_k=1,\ k<u$ 矛盾。此处没有把 B 当作回文。

## 2. 全参数

* $U_S=0,\ S<u<2S$ 用本轮 $p\ge6u+1$。
* $U_S=0,\ u=2S$ 用 R68/global 第 6 节的 $p\ge11S+1$。
* $U_S=0,\ u>2S$ 用第 1 节的 $p\ge5S+d+2$。若 $d\le r+1$ 则 $p\ge3u\ge6S+3$。
* $U_S=1$ 用 [R62/ladder](../../Green28-R62/proofs/ladder.md) 的 $p\ge11S/2+2r+2$。分别减去下表两界，差为 $r-d+1$ 与 $3r$。

故
$$
\begin{array}{c|cc}
 &p&D\\ \hline
 d\le r+1 &\ge6S+1&\ge13S+r+2\\
 d\ge r+2 &\ge5S+d+2&\ge12S-r+4
\end{array}
$$
第二行 $d\ge\lceil S/4\rceil+1$，$r\le\lfloor S/4\rfloor-1$。代入后两行均给
$$
 \boxed{p\ge\lceil21S/4\rceil+3,\qquad D\ge\lceil47S/4\rceil+5.}
$$
如已有某组参数的其他必要条件，可与这里取大值。特别是本批的 $6u+1$ 不依赖外侧端点补证。合并结论未主张可达性。
