# 长端两张对称矩阵的支撑分类

本文与[平移证明](translate.md)一起给出 II 型的无界限制。只用真实非负因子，除引用的既有前缀引理外无需比较范数。所有越界系数为零。本文用 $B=B_-$，从不假设 $B_+=B_-$。

## 1. 前提与低位读数

采用[联合基线](../../../cubic-ratio/proofs/guide.md)的 II 型。$a^3+a=1$，$0<a<1$，$h=1-a$，有 $2h<a<3h$，$3h<1<4h$。长端为
$$
    C=(U+a x^q(1+x^d+x^e))B,\qquad e=b+d,\quad b=2r>2d.
$$
积二值，B 的系数在 $[0,1]$，常数与最高项均为 1。$U$ 二值且关于自身中点对称，单位位置为 $\{0,b\}\cup X$。记 $Z_i=\mathbf1_{B_i=1},\ c_i=B_{q+i}$。注意 $c_i$ 在 $i<0$ 时为整数但未必为零。$UZ$ 二值，Z 中两项的距离不能为 $d,b,e$，否则两个小权重会贡献 $2a>1$。

下面明确列出沿用的纸面输入。

* [定位](../../../cubic-ratio/proofs/r47/ii-next.md)及[首段](../../../cubic-ratio/proofs/r47/pair.md)给 $u=\min X>3b+2d,\ X\cap[u,u+b)=\{u,v\}$ 且 $u<v$。令 $l=v-u$。[早先结论](../../../cubic-ratio/proofs/r47/second.md)给 $q>2u$。
* 写 $g=b+2d,\ \delta=b-2d$。[联合递推](../../../cubic-ratio/proofs/ratios.md)与[平移满差](../../../cubic-ratio/proofs/r47/ii-short.md)给出
$$
 0\le j<g,\ Z_j=1
 \ \Longrightarrow\
 Z_{j+\delta}=1,\quad c_j=h,\quad c_{j+b}=a,\quad c_{x+j}=0\quad(x\in X).                 \tag{1}
$$
最后一项也可直接读 $q+D+j$ 行。$D,D-b$ 两个单位已读到 $h,a$，其余 $D-x$ 只能读零。对 $j<b$ 还有 $c_{b+j-d}=h$。因为 $Z_{j-d}=Z_{j-2d}=0$，后一项由与 $j+\delta$ 距 b 得到，故 $c_{j-d}$ 为整数，$q+b+j-d$ 行中 $aZ_{j+\delta}$ 已出现。
* [长端读数](../../../cubic-ratio/proofs/r46/positive-ii.md)给 $C_{2q-b}=0$，$(UB)_{2q}=h+a^2$，$0<B_{2q}\le h$。$2q+b$ 行已有 $a(c_b+c_{b-d})=a$。

令 $\mathcal X=X\cap[0,q)$，$T_w=q-w$，$P_w=c_{T_w},\ L_w=c_{T_w+b}$。由 $q,2q-b,q+b,q+b-d,2q+b$ 行分别有
$$
 Z_{T_w}=c_{T_w-b}=Z_{T_w+b}=Z_{T_w+b-d}=0,\qquad 0\le L_w<h.           \tag{2}
$$
其中 $q+b,q+b-d$ 的 B 系数分别为 $a,h$；$2q+b$ 中还要给 $U_b B_{2q}>0$ 留出空间。又 $U_q=0$，大于 q 的单位在 $2q$ 只读整数，$U_b$ 读零。因而
$$
        a^2\le\sum_{w\in\mathcal X} P_w=h+a^2-B_{2q}<h+a^2<1.       \tag{3}
$$

现在假设 $\theta=q-2u<b$。对 $0\le j<b$，$c_j$ 只有 $0,1,h$，且为 h 当且仅当 $Z_j+Z_{j-d}=1$。对 $0\le i<2b$ 有
$$
 \begin{aligned}
 c_i=a&\ \Longleftrightarrow\ Z_{i-b}=1,\\
 c_i=h&\ \Longleftrightarrow\ Z_i+Z_{i-d}=1,\qquad
 c_i\in\{0,1,h,a\}.                                           \tag{4}
 \end{aligned}
$$
证明：$q+i$ 行除首项外只有 $U_b$ 能读非整数，所读 $c_{i-b}$ 是整数或 h。若 $c_i=a$，必有 $c_{i-b}=h$，且 $Z_{i-e}=0$，故 $Z_{i-b}=1$。反向用 (1)。若 $c_i=h$ 则必须有某个小概率配单位，其中 $Z_{i-e}=1$ 会使 $c_{i-b}=h$，矛盾。反向若 $Z_i=1$，则 $Z_{i-b}=Z_{i-e}=0$。若 $Z_{i-d}=1$，同样 $Z_{i-e}=0$；而 $Z_{i-b}=1$ 会由 (1) 给出 $Z_{i-2d}=1$，与 $Z_{i-d}$ 冲突。故 $c_{i-b}$ 均为整数，剩余必由 $c_i$ 补完。

## 2. 反射与四张零一表

用平移矩阵 $c_{q+s-w-x}$ 在 $s=0,b$ 的值。它相当于把[差矩阵](first.md)的一轴以 D 反读并把锚点从 q 改为 $2q+s-D$，记录 $2q+s-w$ 行中 $U_x$ 所读的数。由 $U^*=U$，行、列都由实际单位标记。固定 $s$ 后交换 $w,x$ 数值完全相同。这一步使用的是原乘积。

对 $w,x\in\mathcal X$，置 $j=q-w-x\le\theta<b$，定义
$$
   F_{wx}=Z_j,\quad G_{wx}=Z_{j-d},\qquad
   H_{wx}=Z_{b+j},\quad K_{wx}=Z_{b+j-d}.
$$
每张矩阵都对称且每行至多一个 1，由 $UZ$ 二值可知。四个行和简写成 $F,G,H,K$，另记 $A=Z_{T_w-d}$、$R=Z_{T_w-e}$。每个 A、R 类在全表也至多各有一行。F 与 G 同格互斥，H 与 K 同格互斥，主对角线只计一次。大于等于 q 的单位在这两个平移中只读整数，因为 $T_w+b<q$。

将原卷积分别读到 $q+T_w$ 和 $q+T_w+b$，扣除仅读整数的配对，剩下的两个和仍是 0 或 1。由 (2)、(4) 得
$$
 \begin{aligned}
 P_w+h(F+G)+a(A+R)&\in\{0,1\},\\
 L_w+P_w+a(F+A)+h(H+K)&\in\{0,1\}.                            \tag{5}
 \end{aligned}
$$
注意第一式中的 $P_w$ 来自 $U_0$，第二式中的 $P_w$ 来自 $U_b$。若 $F=1$，由 (1) 有 $P_w=0$。若 $G=1$，则 $UZ$ 在 $T_w-d$ 已实占，排除了 $Z_{T_w-d}$ 和 $Z_{T_w-e}$，即 $A=R=0$。

## 3. 所有可能的非空行

用 $0\le P_w<1$ 与 (5)。若 F、G 同时为 1，第一式只能读 $2h$，不可能。若只有 F，需 $A+R=1$，而第二式排除 A。若只有 G，必须有 $P_w=a$。若均无，则 $A+R=0$ 时 $P_w=0$，否则 $P_w=h$。代回第二式，用 $L_w<h$ 和 $3h<1$，得到完整列表。

| 行型 | F | G | A | R | $P_w$ | $H+K$ | $L_w$ |
|---|---|---|---|---|---|---|---|
| 空 |0|0|0|0|0|0|0|
| 甲 |0|0|1|0|h|0|0|
| 乙 |0|0|0|1|h|2|$3a-2$|
| 丙 |1|0|0|1|0|1|0|
| 丁 |0|1|0|0|a|1|0|

丁至多一行，由 (3) 可知。乙、丙合计至多一行。若无丁，由 $a^2>h$ 得甲、乙各一行，此时 H、K 的 1 只能落在乙行与乙列交点，违反同格互斥。因此有丁，它排除甲乙。G 为丁的自配对，若没有丙，唯一的 H 或 K 也只能在丁自配对。但 $G_{ww}=1$ 使 $H_{ww}=K_{ww}=0$，两距离分别为 e 和 b。故还有丙，F 为丙的自配对，H 或 K 恰有一条连接丙丁的对称边。

写丙的标签为 x，丁的为 y。由 F、G 对角线非负下标，
$$
   q=2x+\eta=2y+d+z,\qquad Z_\eta=Z_z=1,\quad
   0\le\eta<b,\quad 0\le z<b-d.
$$
因此 $\{x,y\}=\{u,v\}$。置 $\rho=q-x-y=\theta-l,\ i=b+\rho$。必有 $0\le\rho<b$ 及
$$
             Z_i+Z_{i-d}=1,\qquad P_x=0,\quad P_y=a.           \tag{6}
$$
以上把联合基线中仅在 $\theta<2d$ 证明的必有 a 配对延到整个 $\theta<b$，并强制第二个自配对。尚未用任何后续行。
