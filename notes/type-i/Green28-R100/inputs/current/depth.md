# 第四个单位出现以后的负值深度

采用 R91 的 $F,G,T,L,W,H,Y$ 以及 R98 的 $0<\delta=v-2g<g$。两个方向都适用，不要求晚单位的数目有上限。令 $R=\min(p,4g+\delta)$。那么

$$
\boxed{\ L_n\ge-2\quad(0\le n<R),\qquad
L_n\ge-1\quad(0\le n<\min(R,4g+e)).\ }
$$

更具体地，若 $L_n=-2$，则有某个 $j\in[0,n-4g]$，与 $n-4g$ 对 b 同余，且 $Z_{j-e},Z_{j-S},Z_{j-e-S}$ 至少一个是 1。在 $N=4g+j$ 处，$L_{N-g}=2$，$Z_{N-g}=Z_{N-g-2S}=1$，$L_{N-2g}=0$。这是必要条件，不断言六个局部词中有任何一个能来自真实分解。

## 从真实空行到有限表

R91 已给出 $n<4g$ 的结论。先只看 $4g\le N=4g+j<R$ 且 $W_N<0$。令

$$
 A=N-g,\quad B=N-v,\quad C=N-2g,\quad D=N-3g,\quad
 E=j,\quad I=N-g-v.
$$

有 $E,I<g$，$D,B<2g$，$C<v$，$A<4g$。每个指标 i 的局部词按 $0,e,S,2e,e+S,2S$ 六种偏移依序读 $Z_{i-\text{偏移}}$。负下标取零，程序放宽为任意位。令
$\tau_i=(T_i,T_{i-e},T_{i-S})$，三分量分别取序号从零起的 012、134、245 位之和，各至多 1。$F_i$ 是三分量之和，$G_i$ 是 025 位之和。在 E、I 上，R91 给出 $G\le1$ 且 $F=1\Rightarrow G=1$。

实际 $2p+N$ 行为空，故 $Y_N=Y_A=Y_B=0$，且 $H_N=H_{N-e}=H_{N-S}=0$。任何单位 $s\ge4g$ 在该行只读取 $N-s<g$，因而 $0=Y_{N-s}=F_{N-s}$，该处 $\tau,G,L$ 全零。展开 $U^{-2},U^{-1}$，注意 $N<2g+v<2v$，得到

$$
\begin{aligned}
 F_B&=2F_I,\quad F_A=2F_C+2F_I-3F_D+4F_E,\\
 F_N&=F_C+2F_I-2F_D+3F_E,\\
 0&=\tau_N-\tau_A-\tau_B+\tau_C-\tau_D+\tau_E+2\tau_I,\\
 L_D&=G_D-G_E,\quad L_C=G_C-L_D,\quad L_B=G_B-G_I,\\
 L_A&=G_A-L_C-G_I,\qquad L_N=G_N-L_A-L_B.
\end{aligned}
$$

$L_D,L_C,L_B$ 非负。由 R91，若 $L_A<0$，则 $L_A=-1,\ L_C>0,\ G_D>0$。相距 $g,v,v-g$ 的两词不能在任何同一位同时为 1。只用这些限制，经[六位表](depth.py)逐项遍历，得到 [133 组放宽候选](depth.json)的计数，最小 $L_N=-2$。该值有六组，均满足上述位置条件，特别是 $E$ 的词只可能单用偏移 $e,S,e+S$ 之一，故 $j\ge e$。

## 返回一般行

若 $L_n\le-2$，按 b 后退至该串首项 $N$，这里 $L_N\le-2<L_{N-b}$，必有 $W_N<0$。表的下界说明串首项恰为 $-2$。若串中曾低于 $-2$，第一次下降到该值时也有 $W<0$，与同一张表矛盾。必要条件及两个下界均得证。

本页是独立纸面归约及标准库整数枚举，可用 `python -I -B -S depth.py` 复算。它约束单个 $L_n$。R98 则研究 $L_n+L_{n-g}$ 的符号，两个命题需分开使用。
