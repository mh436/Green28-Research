# 从实际分解到五轮共用的公式

## 问题与归约范围

两个相互独立的随机变量有有限整数支撑，和在其实际支撑上均匀。第一枚恰有两种正概率，较小的那种恰好出现三次，小与大之比 a 满足 $0<a<1,\ a^3+a=1$。不限制第二枚的概率种数、两侧位置、每个和的表示数或是否缺项。

平移两枚各自的最小标签至 0，再将概率各除以本侧最大值。两端和各有唯一配对，若端点并非最大值，换成最大值后那一行会超过统一权重。故两侧端点为 1，乘积二值。也可直接从首一非负实因子乘积二值出发，各自剥去最低幂。另一侧首项为 1，故每项至多为 1。于是常数配对等于 1 迫使两常数都为 1。

本批处理[前置归约](../../cubic-ratio/proofs/guide.md)的 [I 型](../../cubic-ratio/proofs/r46/positive.md)。前作把三个位置的情形归为两型，[II 型的排除](../../three-labels/proofs/r52/close.md)不在本批重证。本文对 I 型的陈述只需以下归约。选较近一端为正向，记从两端至最近小标签的距离为 $p<q$，记
$$
 r=q-p,\quad b=2r,\quad e=b+d,\quad S=e+d,\quad
 D=p+q+S,\quad r,d>0 .
$$
两项相邻间距为 e 和 d，S 是三个小标签的首尾差，D 是第一枚整支撑的跨度。定义
$$
 P=1+X^e+X^S,\quad Q=1+X^d+X^S,\quad
 V_+=X^pP,\quad V_-=X^qQ,\quad C_\pm=(U+aV_\pm)B_\pm.
$$
U 是第一枚所有大概率标签的二值掩码，$U_t=U_{D-t}$。这是历史归约的结论，参见[位置归约](../../cubic-ratio/proofs/r47/input.md)。$B_-$ 为 $B_+$ 按自身跨度反读。二者不假定相同。以下 $B,C,Z$ 均在短端，$Z_i=1$ 当且仅当 $B_i=1$，否则为 0。只对实际 $C_\pm$ 使用非负卷积。

## 真实行和交叉禁位

* 单位配对独占整行，故 $UZ$ 二值，Z 禁止出现 U 内任何正差。又因 $2a>1$，Z 中不许有距离 $d,e,S$，故 $PZ,QZ$ 二值。
* 若 $Z_z=1$，v 是反向小标签，则 $(UB)_{v+z}=0$。否则某 $U_t B_{v+z-t}>0$。真实 $D-t+z$ 行已有单位 $U_{D-t} Z_z$，又有正项 $aB_{v+z-t}$ 来自正向小标签 $D-v$，矛盾。因此两个 Z 标记不能分别令正反小标签在同一低于 $2p$ 的行命中。确实该行全部正向小标签只读低于 p 的整数，正向命中必须有 UB 正贡献。这给出距离 $r,r+d,S-r$ 的禁位，在所有相关 Z 指标低于 $2S$ 且 $p>3S$ 时可直接用。较早轮次在具体行检查 $<2p$。
* $1,a,a^2$ 在有理数上线性无关，因三次式无有理根。按常数项逐位相除得 $B_i\in\mathbb Z[a]$。在 p 前 $B_i=Z_i$，因为按次递推只有整数项。$[a^2]$ 表示二次坐标，其非零意味着实际系数严格为正，并不要求这个坐标为正。

## 代数与截断

以下均可按所用最大指数作整系数的有限递推，负位取零。局部文稿把形式变元写成 x 或 X，本批标量 x 专指下一节的间距。
$$
 R=1+X^S+X^{2S},\quad H=P^2-X^b Q^2=(1-X^b)R,\quad
 G=RZ,\quad F=P^2Z,\quad L=G/U,\quad Y=F/U^2,\quad W=(1-X^b)L.
$$
$F=P(PZ)$ 逐项在 0 与 3 之间，且逐项 $F\ge G$。由 $B=(C/U)\sum_{k\ge0}(-aX^pP/U)^k$，得 $[a^2]B_{2p+i}=Y_i$ 对 $i<p$ 成立。

由[反射范数输入](../../cubic-ratio/proofs/r45/setup.md)及 [R53 的汇总](../../three-labels/proofs/r53/setup.md)，
$$
 N_\pm=U^3+UV_\pm^2+V_\pm^3,\qquad \widehat C=C N_-/N_+
$$
也是二值。无下标的 D 始终是跨度，带下标的 $D_i=C_{2p+i}-\widehat C_{2p+i}\in\{-1,0,1\}$ 是系数差。$i<p$ 时 $D_i=W_i$。所以 $W_i<0$ 令真实行为空，任一正贡献则强迫 $W_i\ge0$。到达 p 时不再使用此式。设 $K=C-UZ$，在 p 前恒零。对 $0\le j<p$ 有
$$
 (UD)_{p+j}=(HZ)_{p+j}+\Delta_j,\qquad
 \Delta_j=[X^{p+j}]HK/U+[X^j]\,(P^3-X^{3r}Q^3)Z/U .
$$
这是 [R54 完整卷积](../../three-labels/proofs/r54/cubic.md)的三次截断。$C/U=Z$ 仅在 p 前使用，四阶修正从 $4p$ 开始。

## 明列复用的历史引理

1. 记 $\epsilon=U_S$，$u=\min\{t>(1+\epsilon)S:U_t=1\}$，$x=u-(1+\epsilon)S$。此前单位只有 0，及 $\epsilon=1$ 时的 S。由[前缀](../../three-labels/proofs/r53/progression.md)，若 $Z_j=1$ 且 $0\le j,\ j+x<S$，则 $Z_{j+x}=1$。特别 $x\nmid(r+d)$。由 [R54 补充](../../three-labels/proofs/r54/supplement/wrap.md)得 $x\ge6$，有 S 单位时用[长端下界](../../three-labels/proofs/r54/supplement/six.md)直接得 $p\ge4S+r+14+\min(d,7)$。
2. 以下 $\epsilon=0$。$d\ne r$ 只需[长端首位](../../three-labels/proofs/r53/return.md)的开头。$q+d$ 行读得 $B_{-,q+d}=1-a$，故 $2q+2d=2p+S$ 行非空，长端 $W^-_S\le0$，即 $Z_{-,2d}=1$。若 $d=r$，短端小标签 $p+e=q+2d$ 在长端原点命中，与长端 q 读该单位冲突。这段不依赖该页其余部分所用的小距离反设。
3. [三倍引理](../../three-labels/proofs/r53/third.md)给 $L_j\ge0$ 于 $j<\min(3u,p)$。若 $t>0$ 是该范围内的单位，由 $UL=RZ$ 需要 $Z_{t-S}$ 或 $Z_{t-2S}$。同一距离最多用一次，因反射单位 $D-t$ 与这些 Z 位置会同和。因此正单位至多两个。由[间距引理和旧界](../../three-labels/proofs/r53/finish.md)，有 $p\ge2u+d+\min(e,x)$，且 $u<2S$ 下不能有 $u<v<2u$ 满足 $U_v=1,\ u+v-S<p$。
4. 称 $0\le j<2d,\ Z_j=1,\ Z_{j-x}=0$ 为起点。低位和高位分别指 $Z_{b+j}$ 和 $Z_{2e+j}$。[首项](../../three-labels/proofs/r54/first.md)与[整链引理](../../three-labels/proofs/switch.md)给出二选一，对非起点要核对 $2S+b+j<p$。定义 $\mu$ 为 L 在 $[0,p)$ 的首负位，无则取 p，$T=\min(p,\mu+b)$。[全卷积计数](../../three-labels/proofs/r54/count.md)在 $T=p$ 时令每个 $j<d$ 的起点选高且 $Z_{j+\lambda}=1$，$\lambda=d-r$。不论 T，若上述高位没有补偿，必有 $p\ge3u+\min(2u,u+3S)-S-d-j$。这里 $j<d$ 不可删。
5. [窄段证明](../../three-labels/proofs/r54/narrow.md)在 $p<2u+S$ 下给 $d>r,\ x<d,\ \eta=p-d-2u\ge\min(b+2x,3b),\ L_{p+d-x}<0$，以及 $\lambda$ 为起点。严格的 $x<d$ 由 $x\le d$ 和 $x\nmid d$ 得到。另有冻结后的 [grid 证明](../../three-labels/proofs/grid.md)。这些只在相应反设下调用。

公开来源对应 [Green28 65d4f6d](https://github.com/mh436/Green28-Research/tree/65d4f6dee6747b95d806e4ea1cf5d0422d2e1f1f/notes)。以上是项目已有的书面结论，未在本批用 Lean 重建。项目署名及文件来源见[复现说明](../REPRODUCE.md)。
