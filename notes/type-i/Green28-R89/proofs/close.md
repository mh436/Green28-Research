# R89　两处被迫的轻槽

在 R86 剩余的实际 I 型中反设 $g<v<2g$。本页用 [R88 的正性推论](../../Green28-R88/proofs/ladder.md)
$$
 n<p,\quad n\le 2v-2S,\quad L_{n-v}>0 \quad\Longrightarrow\quad G_n>0.              \tag{P}
$$
注意这是 $G_n$ 正，不要求 $L_n$ 非负。下面只在两处调用 (P)。

## 1　取最早的第二方向

记号及首次出现见[入口](entry.md)。$0\le t\le K=\Delta-3S$ 是最早的方向 2 标记，$\Delta=v-g,\ B_0=2g-v$，
$$
 A=g+t,\quad V=v+t,\quad C=\Delta+t,\quad \alpha=t-B_0=C-g ,
 \quad \omega=g+V-S,\quad \nu=g+V-e=\omega+d.
$$
由 $K=\Delta-3S,\ 2v<4g,\ p\ge4g-S-d$，
$$
  \omega<\nu\le2v-3S-e<\min(2v-2S,p).
$$
除 $\omega,\nu$ 外本页所用相对指标均小于 $3g$。两个远行的真实卷积中，任意后继普通单位的贡献只用非负性。

有 $Z_{A-2S}=Z_{V-S}=1$，较早的每个标记 $j<t$ 都给
$$
             Z_{g+j-S}=Z_{g+j+2S}=Z_{v+j-2S}=Z_{v+j+S}=1.              \tag{1}
$$
由 $G_t=1$ 和 (1)，如 R87，$G_{t-S}=G_{t-e}=0$。逐项看，$Z_{t-S},Z_{t-2S}$ 由 $G_t$ 消去，$Z_{t-3S}$ 会使 $Z_{A-S}=1$。$Z_{t-e}$ 禁距 e，$Z_{t-e-S}$ 会使 $Z_{A-e-2S}=1$，$Z_{t-e-2S}$ 会使 $Z_{V-e-S}=1$。特别 $T_{t-S}=0$，而 $T_{t-e}$ 尚未固定。

## 2　从末格换到中格

$A-S<v$，故 $L_{A-S}=G_{A-S}\ge1$。在 $\omega$ 调用 (P)，$G_\omega>0$。首、中两格由 $Z_{V-S}$ 和 $Z_{A-2S}$ 禁止，必有
$$
                         Z_{\omega-2S}=1 .                             \tag{2}
$$
$G_{g+A-S}\ge L_{A-S}$，其中中格由 $Z_{A-2S}$ 禁掉，末格与 (2) 差 $\Delta$ 禁止，故 $Z_{2g+t-S}=1$。在 $p+2g+t$ 行轻槽已有 a，留给 $c_A$ 至多 h。回读 $p+A$，g 给 $c_t=h$，v 及更远只读整数。故 $T_A=1$，只能
$$
                              Z_{A-e}=1 .
$$

于是 $L_{A-e}=G_{A-e}\ge1$。在 $\nu$ 再用 (P)，$G_\nu>0$。首格由 $Z_{A-e}$ 禁掉，末格距 (2) 恰好 d，故
$$
                          Z_{\nu-S}=Z_{\omega-e}=1 .                   \tag{3}
$$
这是 [R87 起点页](../../Green28-R87/proofs/origin.md)特别提醒不能从两份 h 直接断定的标记。此处由两次 (P) 证明。

## 3　回读两次总量

$T_{A-S}=1$，且 $T_{t-S}=0$，故 $c_{A-S}=h$。由 (3)，$p+\omega$ 行轻槽 $p+e$ 给 a，单位 v 给 h，所以 $c_{V-S}=0$。回读 $p+V-S$，首轻槽已经命中，v 只读整数，必有
$$
                              c_{C-S}=h .
$$
因 $C-S<v$，除自身外只可能 g 给非整数。若 $T_{C-S}=0$，已有 h 再加 0 或 h 无法填满。故 $T_{C-S}=1,\ T_{\alpha-S}=0$。后一式还排除 $Z_{\alpha-S},Z_{\alpha-2S}$。若 $Z_\alpha=1$，(1) 给 $Z_{C-S}=1$，与 $Z_{V-S}$ 差 g 矛盾。故 $G_\alpha=0$。

$G_V=1$ 已由 $L_t=1$ 用尽，故 $L_C=L_V=0,\ G_C=G_\alpha=0$。于是 $T_{C-S}=1$ 只剩
$$
                            Z_{C-S-e}=1 .
$$
故 $T_{C-e}=1,\ F_C>0$。不必预设 $G_{\alpha-e}=0$。改读 $p+V$ 行，v 的 h 与轻槽 $p+S$ 的 a 已满，故 $c_C=0$。而 $T_C=0$，因为 $G_C=0$ 且 $Z_{C-e}$ 与 $Z_{C-S-e}$ 差 S。回到 $p+C$ 行即知 $c_\alpha$ 为整数，故 $Z_{\alpha-e}=0$。另 $Z_{\alpha-e-S}=0$ 已由 $T_{\alpha-S}=0$ 排除。若 $Z_{\alpha-2e}=1$，则 $F_\alpha>0$ 激活 $2p+\alpha$ 行，却有 $L_\alpha=0,\ L_{\alpha-b}\ge1$，矛盾。于是 $T_{\alpha-e}=0,\ c_{C-e}=h$。

## 4　回到更早标记

在 $p+\nu$ 行 (3) 已给 a，故 $c_{V-e}\le h$。回读 $p+V-e$ 行，g 给 h，v 只可能给 0 或 h，其后全是整数。由 $3h<1$ 可知 $T_{V-e}=1$，首末格与 $Z_{V-S}$ 差 d、e，只剩 $Z_{V-2e}=1$。

现在与 [R87 第三节](../../Green28-R87/proofs/minimum.md) 收尾完全一致。$F_C>0,\ C<2g$ 使 $2p+C$ 非空，v 读正的 $B_{2p+t}$ 使 $2p+V$ 非空。于是 $L_{C-b}=L_{V-b}=0$，故 $1\le G_{V-b}=G_{t-b}$。按 (1)，这三格分别会迫使 $Z_{A-b-S}, Z_{V-b}, Z_{A-b}$ 中一格取 1，与 $Z_{A-e},Z_{V-2e},Z_{A-e}$ 分别差 e、S、d，矛盾。

因此 $v<2g$ 不能发生。全证仅在解释 $Z$ 的早段和普通槽时用短端，未把 B 的两个方向认作相同。
