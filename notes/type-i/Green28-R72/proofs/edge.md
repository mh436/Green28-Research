# 第二低位等号复核

复核对象为审核侧的 [edge](../../Green28-R74/inputs/review/edge.md)。本页只适用于 $U_S=0,S<u=S+x<2S$。输入用 [R71 末行](../../Green28-R71/proofs/terminal.md) 及其引用的空行和推进引理。独立复算后没有发现这一加强的缺口。

设 $s=4u+\lambda$ 是第一枚单位，$0\le\lambda<\kappa=\min(x,b)$ 且 $G_s=0$。写 $n=s-u$，$K=n-u$，$J=K-u$。按 R71 有 $Z_\lambda=1$。这里 $s$ 即使超过 $4u$，$n<4u$，其下方仍然只有 0、u 及至多一个额外单位 $v>2u$，允许不存在。均在 $p$ 内。

若 $L_n\ge0$，由 R71 第二节，$L_n=0,W_n<0$，而 $j=J-b\in(0,u)$ 满足 $L_{2u+j}\ge1$ 且 $Z_j=1$ 或 $L_{u+j}\ge1$。由 $\lambda<e$ 得 $Y_\lambda=1$，故 $2p+J$ 非空，有 $L_J\ge L_j\ge0$。同差禁止 $Z_J=1$，余下两格相差 S，$G_J\le1$ 已由 $L_\lambda=1$ 用尽，故 $L_j=L_J=0$。遂 $L_{u+j}\ge1$。此时 $2u+j<3u$，非负性使 $G_{2u+j}\ge2$，两外格同时命中，向下减 u 后相应格必为零。故 $G_{u+j}$ 只能命中中格 $Z_{x+j}=1$，即 K 的 $2e$ 位。

我用六个位置对应的 $UL=G,\ U\mathbf h=\mathbf t,\ UY=\sum\mathbf h$ 消元复算。编码如 R71，缺 v、$K-v\ge0$、$K-v<0$ 分别计入，后一种仍保留 $u+K-v$。在只要求非负及空行的四个放宽词中，K 含 $2e$ 只余 $(1,0,34,0,12,1)$。末格要求 $Z_{s-u}=1$，这会使 $U_s Z_0$ 和 $U_uZ_{s-u}$ 共用一个和。该词因而不是真实局部支撑。原稿所给的奇数 $F_K=1,3$ 两种手算印证了这一消元。在核查中保留 J 的 $2S$ 位是必要的，否则负对照也会消失。

因此 $L_n<0$。由 $n-b<3u$ 得 $W_n<0$。R70 的负位公式给
$$
 L_n=-1,\qquad Z_\lambda=Z_{\lambda+x}=Z_{\lambda+2x}=1.
$$
这部分不区分低位、高位。第二低位另有 $Z_{b+x}=1$。若第五个单位在 $4u+\kappa$，因全部正单位中最多两个可读 $G=1$，此前必有一个上式中的 s。$\kappa=x$ 时 $Z_x,Z_\lambda$ 给差 $\kappa-\lambda$。$\kappa=b<x$ 时用 $Z_{b+x},Z_{\lambda+x}$ 同样给出。这与两处第一枚单位的差相同。因此第五个位置严格超过 $4u+\kappa$。R65 给 $p+u-\mu$ 以前（含端点）至少五处，且 $\mu\ge3u$，故第二低位 $p\ge6u+\kappa+1$。负位公式没有代入 $\lambda=\kappa$。
