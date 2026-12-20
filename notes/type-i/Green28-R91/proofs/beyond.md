# R91　负值出现以后，比较两张表

本页是 [R90](../../Green28-R90/proofs/twice.md) 可先调用的引理，不依赖 R90 的整除结论。基本记号与实际归约见 [R89](../../Green28-R89/proofs/entry.md)。审核方提供了[正余量复核](../../Green28-R92/inputs/current/positive.md)，本页另将步进延到 $4g-2d$ 之前，并同时控制 W。

## 条件

设 $g>S,\ v=2g+\delta,\ 0<\delta<g$。$P=1+X^e+X^S,\ S=e+d,\ b=e-d=2r$。第二枚单位位置指示为 Z，所有级数负指标为 0。置
$$
 T=PZ,\quad F=P^2Z,\quad G=(1+X^S+X^{2S})Z,\quad
 L=G/U,\quad W=(1-X^b)L,\quad H=T/U,\quad Y=F/U^2.
$$
[历史 R53 与 R76](../../Green28-R86/proofs/double.md)给出 $p>3g,\ L_i\ge0$ 于 $i<3g$（$S<g<2S$ 时 p 的下界亦见 [R86 报告](../../Green28-R86/R86_REPORT.md)）。前三单位 $0,g,v$ 用尽 $G_0,G_g,G_v$ 的三列，所以该段没有第四单位。Z 禁差 $g,v,v-g,d,e,S$。若 $W_i<0,\ 0\le i<p$，实际 $2p+i$ 行为空，故每个单位 s 给 $Y_{i-s}=0$，且 $H_i=H_{i-e}=H_{i-S}=0$。特别当 $i<2g$ 时 $F_i>0\Rightarrow W_i\ge0$，因 $F=U^2Y$ 只可能读取至多一个正单位。

**结论。** 取 $R_*=\min(p,4g-2d)$。在 $0\le n<R_*$ 有
$$
 \boxed{G_n\ge L_{n-v},\qquad W_n\le G_n,\qquad L_n\ge-1.}              \tag{P+}
$$
这个区间内恰有三个单位。进而 $0\le i<2g,\ i+v<R_*,L_i>0$ 时，$i,i+g,i+v$ 三行 G 的三个偏移列构成置换阵，因首两行小于 $3g$，末行用 (P+)，同列不得重复。此时不能擅自假设 $L_{i+v}=0$。

## 1　起点

任意 $i<g$ 都有 $G_i\le1$。否则两外格同占，使 $G_{g+i}\ge2$ 却只剩中格。记六位为 $Z_{i-q}$ 按 $q=0,e,S,2e,S+e,2S$ 编号 $a_0,\ldots,a_5$，
$$
 \tau_i=(T_i,T_{i-e},T_{i-S})=
 (a_0+a_1+a_2,a_1+a_3+a_4,a_2+a_4+a_5).
$$
各分量是位，$F_i$ 为分量和，$G_i=a_0+a_2+a_5\le2$。若 $F_i=1$，只能单用 0、3、5 位之一。若再有 $i<g$，单用第 3 位会使 $L_i=0,L_{i-b}\ge1$，与空行条件冲突。因此这时 $G_i=G_{g+i}=1$，后者因已禁掉一外格。本段完全不需要 $i+v<3g$。

令 $3g\le n=3g+j<R_*,\ W_n<0,L_n<0$。记
$$
 A=n-g,\quad B'=n-v=g+j-\delta,\quad C=n-2g,\quad
 D'=n-g-v=j-\delta.
$$
有 $j<g,\ C<v,\ B'<2g,\ A<3g$。$D'$ 可能为负，不能写成 $j+\delta$。任何晚单位 $s\ge3g$ 在空行中只读 $Y_{n-s}=F_{n-s}=0$，故其 $G,L,\tau$ 全为零。其余行尚无此项。因 $n<4g<2g+v<2v$，展开 $U^{-2},U^{-1}$ 仅留六个位置，得到
$$
\begin{aligned}
 F_A&=2F_C+2F_{D'}-3F_j,\quad F_{B'}=2F_{D'},\quad F_n=F_C+2F_{D'}-2F_j,\\
 \tau_n+\tau_C+2\tau_{D'}&=\tau_A+\tau_{B'}+\tau_j,\\
 L_A&=G_A-G_C+G_j-G_{D'},\quad L_{B'}=G_{B'}-G_{D'},\\
 G_n&<L_A+L_{B'},\qquad G_C\ge G_j.
\end{aligned}
$$
$F_{D'}\le1$，若等于 1，则 A 和 $B'$ 相对 $D'$ 各禁一外格，两 L 均至多 0。故 $D',B'$ 都空。于是 $G_A>G_C-G_j+G_n,\ F_j\le1$。若 $F_j=0$，必有 $F_n=F_C=1$，而 $\tau_A=\tau_C+\tau_n$，两外分量之和既不小于 $G_A$，又等于 $G_C+G_n$，矛盾。

所以 $F_j=G_j=G_C=1$。若 $F_C=3$，则 $F_A=3,F_n=1,\tau_n=\tau_j$，故 $G_n=1,G_A=2$。A 须用 0、3、5 位，C 不能用 0、5 位，又有 $G_C=1,F_C=3$，须用 2、3 位，同列冲突。只剩 $F_C=2,F_A=1,F_n=0,\tau_C=\tau_A+\tau_j$。其中 $G_A=1$，A 与 j 各用一个相异的外格，C 恰用中格。得到
$$
                      L_n=-1,\quad L_{2g+j}>0,\quad G_{g+j}>0.       \tag{5}
$$
任何最早的 $L_n\le-2$ 都有 $W_n<0$，故这样的 n 不存在。

## 2　步进与端点

设 (5) 后两个结论在 j 成立，令 $t=j+b,\ 3g+t<R_*$。证明这两个结论也在 t 成立。此时 $t<g-2d,\ j+S=t+2d<g$。**允许 $t+S\ge g$**。

若 $L_{g+j}>0$，则 $G_{2g+j}\ge2$，所以 $G_{g+j}$ 只能用中格。其标记使 $F_{g+t}>0$，故 $L_{g+t}\ge L_{g+j}>0$。若 $L_{g+j}=0$，则 $G_j=1$。按首、中、末格分别取 $q=S,0,-S$。同一标记使 $G_{j+q}>0$ 及 $F_{t+q}>0$。前者严格在 g 前，后者在 $2g$ 前，因而
$$
                    L_{t+q}\ge L_{j+q}=G_{j+q}\ge1 .
$$
若 $G_t>0$，所求 $G_{g+t}>0$ 已由 g 槽成立。否则 $q=\pm S$，$G_{t+q}>0$ 只可能读到 $Z_{t+S}$ 或 $Z_{t-3S}$。在 $G_{g+t+q}\ge L_{t+q}>0$ 中这一列被禁掉，其余都属于 $G_{g+t}$。

若 $L_{2g+t}=0$，则 $W_{2g+t}<0$。空行给
$$
 F_{t-\delta}=0,\quad F_{g+t}=2F_t,\quad
 \tau_{2g+t}=\tau_{g+t}-\tau_t .
$$
$F_{g+t}>0$，故 $F_t=1,G_t=G_{g+t}=1,L_{g+t}=0$。于是 $G_{2g+t}=0,\ F_{2g+t}=1$。它须单用第 3 位。$g+t$ 要有中分量却不能再用该位。第 1、4 位各占两份 F 且不给 G，故 $F_{g+t}=2,G_{g+t}=1$ 不可能。以上只读 $3g$ 以下的行。

## 3　任意负串与 W 的上界

任取 $L_n<0$，按 b 退到同一条连续负值串的首项，那里 $W<0$。据 (5) 与步进，在 n 有 $L_{n-g}>0$。它抵消 $L_n=-1$，其余项均非负（晚单位只读 g 前），故 $G_n\ge L_{n-v}$。

更进一步，若 $L_{n-b}<0$，同一证明可从 $n-b$ **再走一步至 n，不论 $L_n$ 的符号**。因此 $L_{n-g}\ge1$，从
$$
        W_n=G_n-\sum_{s\in\mathcal U,\ s>0}L_{n-s}-L_{n-b}
$$
得 $W_n\le G_n$。若 $L_{n-b}\ge0$ 可直接读式。

若第四单位 $s<R_*$，则 $G_s=0$，且普通单位 s 在实际 $2p+s$ 行读 $Y_0=1$ 对应的正项。因此 $-1\le L_{s-b}\le L_s\le-1-L_{s-g}$，迫使 $L_{s-g}=0$，与上一步矛盾。证明完成。等号 $3g+t=4g-2d$ 时 $j+S=g$，无法再将 $L_{j+S}$ 直接换成 $G_{j+S}$。
