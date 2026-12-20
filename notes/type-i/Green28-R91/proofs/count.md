# R91　把新的 W 上界接回实际三次行

条件为 $S<g,\ 2g<v=2g+\delta<3g$。记 $J=2e,\ M=S+e,\ \lambda=d-r$。[越界引理](beyond.md)给 $R_*=\min(p,4g-2d)$，该界前只有三个单位、$W_i\le G_i$。以下得到
$$
 R_*=4g-2d,\qquad
 p\ \ge\
 \begin{cases}
 8g-2S-2d,& Z_b=1,\\
 6g+\delta-2S-d,& Z_b=Z_\lambda=0,\\
 5g-2S-d,& Z_b=0,\ Z_\lambda=1 .
 \end{cases}                                                        \tag{6}
$$
$Z_\lambda$ 在负指标处按 0 处理。对最后一行若 $g<2S$，直接使用历史 $p\ge6g+1$，对前两行照常计数。

## 三次的两种强制计数

令 $\epsilon_i$ 为两二值积的对应行之差，$0\le i<p$ 才以 W 代入，所有 i 都有 $\epsilon_i\le1$，负 i 读 0。[R54 的全卷积](../../../three-labels/proofs/r54/cubic.md)对起点 0 给
$$
     \sum_{t\in\mathcal U}\epsilon_{p+j-t}
         =G_{p+j}-G_{p+j-b}+\Delta_j .
$$
在 [R54 计数](../../../three-labels/proofs/r54/count.md)中把允许用 $\epsilon_i\le G_i$ 的阈值换为 $R_*$。因为 [R91](beyond.md) 还给 $R_*$ 前最多三个单位，原来需在首负前数单位的一步也有替代。具体说，若 $Z_b=1$，则 $\Delta_J=6,\ G_{p+J-b}\le1,\ ((U-1)G)_{p+J}\le1$，至少四个单位须在 $0\le t\le p+J-R_*$。故 $p\ge2R_*-J$。若 $Z_b=Z_\lambda=0$，则 $\Delta_M-G_{p+M-b}\ge5,\ ((U-1)G)_{p+M}\le2$，至少三个单位须在 $0\le t\le p+M-R_*$，故 $p\ge R_*+v-M$。前者因 $p>J$，后者因 $v>2S>M$，都不许 $R_*=p$。各式代入即得前两行。

## 高位有补偿

只须处理 $g\ge2S$。反设 $p<R_*+g-M$。则对 $j=J,M$ 与全部正单位 t，$p+j-t<R_*$。由 [R76 第 3 节](../../Green28-R76/proofs/early.md)的两行，有
$$
 \Delta_M=4,\quad G_{p+M-b}=Z_{p-e},\quad
 \Delta_J=3,\quad G_{p+S}=Z_{p-S}.
$$
M 行只有 $p+M,p-d$ 两处能给正单位与 Z 的配对，各至多一次。算上零单位至多 3，故 $Z_{p-e}=1$，$p-d$ 处有正配对。禁距 d 给 $Z_{p-S}=0$，J 行遂还要求 $p+b,p-2d$ 均有正配对。

这三处各自相差 $d,e,S$，须三个不同的正单位。每个所需单位 t 都有 $T_{p+b-t}=1$，但 $W_b=-1$ 使实际 $2p+b$ 行为空，故 $c_{p+b-t}=0$，于是 $t\le p+b-g<R_*+b-M<R_*$。这与越界引理冲突。得 $p\ge R_*+g-M$，因 $g>M$ 也有 $R_*<p$，得最后一行。

本页不把四单位都排到 $4g$ 以后。若第四单位存在，它必须至少为 $4g-2d$，上式中等号不作删除。
