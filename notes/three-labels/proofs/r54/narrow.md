# 窄区间的进一步收缩

本页 $U_S=0$，令 $E=U-1$，$\lambda=d-r$。结论为
$$
 \boxed{p\ \ge\ 2u+d+\max\{\min(e,x),\min(e,b+2x,3b)\}}.        \tag{5}
$$
更精确地，若 $p<2u+S$，则 $d>r$，$x\le d$，并有
$$
 Z_b=0,\quad Z_{\lambda}=1,\quad Z_{\lambda-x}=0,\quad
 Z_{2e}=Z_{2e+\lambda}=Z_{2\lambda}=1 .
$$
所有抬高距离的结论均为原始卷积的必要条件。这里给出证明。

## 计数强迫两个来源中至多留一处

只需研究窄段 $p<2u+S$。设
$$
 \eta=p-d-2u,\quad n=p-d,\quad m=p-e=n-b,\quad A=p+e+S.
$$
[R53 窄段](../r53/progression.md)给 $x\le\eta<e$，$u<2S$，在 $(0,2u)$ 仅有单位 u。因 $p<3u$，L 在 p 前非负，故[计数引理](count.md)中的 $T=p$。在 $[0,2S)$ 至多有两个单位（含 0），故对每个 $k<d$ 的起点必有 $\ell=0,\ Z_{k+\lambda}=1$。先取 $k=0$，即得 $Z_\lambda=Z_{2e}=1$，由 R53 排除 $d=r$，知 $d>r$。

**互斥。** 不能同时 $Z_m=(EZ)_n=1$。假设同时成立，取正单位 t 使 $Z_{n-t}=1$。若 $t=u$，则 $n-t=u+\eta<2u$ 且 $Z_\eta=0$。若 $t\ge2u$，则 $n-t\le\eta<e$。两种情形都有
$$
             L_{n-t}\ge1,\qquad (P^2Z/U^2)_{n-t}\ge1.
$$
第一种情形的修正只读 $\eta$ 处的 $RZ,P^2Z$，均为零。故 $C_{2p+n}>0$。又 $Z_n=0$ 使 $(RZ)_n\le1$，从而 $L_n=0$，由 $W_n\ge0$ 得 $L_m=0$。

在 $UL$ 的 m 处，因 $Z_m=1$，每个单位 $v\ge2u$ 的位移只读 $m-v\le\eta-b<d$ 处的 $Z_{m-v}=0$。故 $L_{m-u}\ge1$。但 $m-u=S+k$，其中 $k=x+\eta-b<S$，而 $Z_{m-u}=0$。由 $m-u<2S$ 得
$$
                  1\le L_{S+k}=Z_k-Z_{k-x}.
$$
若 $Z_\eta=1$，则在 $u+\eta<p$ 处，$Z_{u+\eta}=0$，$L_\eta=1$，故 $L_{u+\eta}=0$。单位 u 读到 $B_{2p+\eta}>0$，故 $W_{u+\eta}\ge0$，这会迫使 $L_{S+k}=0$。若 $Z_\eta=0$，则 R53 窄段式 (2) 给出 $Z_{\eta+\lambda+x}=1$。它和 $Z_k$ 相距 $r+d$，且二者下标均小于 $u<p$，交叉禁距矛盾。互斥得证。

## 再读少一个 u 的位置

以 $k=0$ 用[式 (3)](cubic.md)和[式 (4)](count.md)。$(RZ)_{A-b}=Z_m$，因为对端 q 与 $q+S$ 读 $Z_\lambda$。$(EZ)_{A-S}=0$ 因 $B_{p+e}=h$。互斥给
$$
  2\ge|\mathcal B_{e+S}|\ge4+Z_{\lambda-x}-Z_m-(EZ)_n-(EZ)_A
                  \ge2+Z_{\lambda-x}.
$$
故 $Z_{\lambda-x}=0$，$\lambda$ 也是起点，给出上面所列 $Z_{2e+\lambda}=Z_{2\lambda}=1$。此外 $(EZ)_A=1$ 且 $Z_m+(EZ)_n=1$，若任一正贡献由 u 给出，计数将严格，故 $(RZ)_{A-u}=0$。两处 $D_A=D_{A-u}=1$。

因 $A-u=p+e-x$ 且 $0<e-x<e$，此处 U 的非恒定项还未进入三次修正。由 $Z_{e-x}=Z_{d-x}=Z_{\lambda-x}=0$，
$$
 D_{A-u}=W_{A-u}+2Z_{e-x}-Z_{d-x}-Z_{\lambda-x}=W_{A-u}.
$$
这是交换范数商的直接展开，也可由式 (1) 减去各平移并使用 $UW=HZ$。减一个正单位已小于 p，故 $L_{A-u}\le (RZ)_{A-u}=0$。因此
$$
                          L_{p+d-x}<0.                         \tag{6}
$$
特别 $x\le d$。式 (6) 的下标在 p 或以后，不能直接套用 p 前的非负性。

## 空行论证在越界后的有效范围

反设 $\eta<\min(b+2x,3b)$。记 $i_0=d-x\ge0$，于是 $p+i_0<3u$。沿 $i=i_0,i_0-b,\ldots\ge0$ 考虑 $Z_i=0,\ L_{p+i}<0$ 的最小 i，式 (6) 和 $Z_{d-x}=0$ 保证存在。下文 $j=p+i$。

对 $0\le i<d$，直接展开给
$$
               D_j=L_j-L_{j-b}+2Z_i-Z_{i-b}-Z_{i-3r}.
$$
因为 $K_{p+i}=Z_i$，低于 e 时 $Q^3$ 在 $i-3r$ 也只读首项。若 $Z_{i-b}=0$，则按最小性或 p 前非负性有 $L_{j-b}\ge0$。若 $Z_{i-b}=1$，则 $i\ne i_0$，因为 $Z_{d-b}=0$（若非负，与 $Z_\lambda$ 相距 r），故 $Z_{d-b-x}=0$。于是 $i-b\le d-x-2b$，
$$
 j-b-2S-u=\eta+x-e+i-b\le\eta-3b<0 .
$$
且 $(EZ)_{j-b}=0$，因为 $p+i-b$ 行小标签 p 读单位。对任何正单位 s，$j-b-s<p$，从 $UL=RZ$ 可知 $L_{j-b-s}\le(RZ)_{j-b-s}$ 且非负。因此 $L_{j-b}\ge-(ERZ)_{j-b}\ge-1$，只可能剩下 $(EZ)_{j-b-S}$ 一项。两种情况都强迫 $D_j\le-1$，故 $C_{2p+j}=0$。

为说明这一步为何足够，写 $H'=PZ/U,\ Y=P^2Z/U^2$。实际的空行使 $B_{p+j},B_{p+j-e},B_{p+j-S}$ 及所有 $B_{2p+j-t}$（正单位 t）为零。因此
$$
     H'_j=H'_{j-e}=H'_{j-S}=0,\qquad Y_{j-t}=0 .
$$
需另查的只有 $j\ge p$ 的第一项。在 $B_{2p+i}$ 中一次坐标为 $-H'_j-[X^{p+i}]\,PK/U^2=-H'_j-Z_i=-H'_j$，其余下标仍可直接用早期公式。

取 $k=j-t$。由 $j<3u$ 有 $k<2u$。$k<u$ 时 $Y_k=0$ 直接令 $L_k$ 和三格 H' 为零。$u\le k<2u$ 要求 $0<t<2u$，在本窄段只能取 $t=u$。故 $L_j<0$ 强迫 $L_{j-u}>0$，且 $H'$ 在 $j-u$ 及其减 e、减 S 的三个分量全非负，因为它们等于 $PZ$ 在 j 及其减 e、减 S 的三格。另一方面，在 $k=j-u$ 置
$$
 a_i=(PZ)_{k-i},\quad b_i=(PEZ)_{k-i},\qquad i=0,e,S .
$$
两者均为位（$k<2u$ 只可能读一次 u），$Y_k=0$ 表明 $\sum a_i=2\sum b_i$。全零不可能，故 $\sum a_i=2,\sum b_i=1$。如 [R53 六格论证](../r53/third.md)，EZ 在六格 $0,e,S,2e,e+S,2S$ 只可能占一个对角格。若占 0 或 $2S$，则 $L_k>0$ 要求 Z 同占 0 和 $2S$，违反同格互斥。若占 $2e$，则 $a_e$ 只能来自 e 或 $e+S$，任何一个都会耗尽两份读数，失去 $L_k>0$。所以 $a_e-b_e=-1$，也矛盾。

这排除了反设，得 $\eta\ge\min(b+2x,3b)$。结合 $p\ge2u+S$ 的另一情形和 R53 原界，式 (5) 成立。特别，当 $d\le2b$ 且 $d\le2x$，整个窄段都排除。
