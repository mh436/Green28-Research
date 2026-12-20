# Green28 R93–R100　跨过第四个普通单位的间距界

本页保留研究报告的界。利用本轮的补量定理，[区间补论](inputs/current/band.md)进一步放宽了第一方向的条件。见[中英对照与最终合并式](../README.md)。

## 结论

在下述实际 I 型里，第一枚骰子最大概率的前三个位置 $0,g,v$ 必须满足
$$
\boxed{\displaystyle
 v\ \ge\ \max\left\{2g+7,\ \min\left(3g-2S-d+1,\
                 \left\lceil\frac{5g+4e+1}{2}\right\rceil\right)\right\}.}
$$
特别地，$g\ge4S+2d-2$ 时 $v\ge\lceil5g/2\rceil$。若 $g\ge4S+2d+4e-1$，第二方向的一项已成为两者中较小者，可直接用 $v\ge\lceil(5g+4e+1)/2\rceil$。随 g 增长有统一比例限制。原猜想和 I 型的完整排除都仍开放。

## 适用假设

延续[上一批](../Green28-R92/R92_REPORT.md)的分支划分。两枚独立有限整数标签骰子的和在其支撑上均匀。第一枚恰有两种正概率，较小的只有三个标签，小与大的比 $a\in(0,1)$ 满足 $a^3+a=1$，第二枚取值数、标签间距和每行表示数均不受限。按既有归约选 I 型的短端，平移并缩放后实际二值积为
$$
        (U+aX^pP)B,\quad P=1+X^e+X^S,\qquad
        b=2r,\quad e=b+d,\quad S=b+2d,\quad r,d\in\mathbb N_{>0}.
$$
U 为关于 $D=2p+r+S$ 反射不变的普通单位指示，B 非负。只在短端用 $Z_i=[B_i=1]$，绝不要求 B 自反。早期已排 $g=S$，余下 $g>S,\ r\ne d,\ v>2g$。实际入口和精度见[R89 前两节](../Green28-R89/proofs/entry.md)，其中最后的旧反设不沿用。令
$$
 \delta=v-2g,\quad x=g-S,\quad h=1-a,\quad
 T=PZ,\quad F=P^2Z,\quad G=(1+X^S+X^{2S})Z,\quad
 L=G/U,\quad W=(1-X^b)L,\quad H=T/U,\quad Y=F/U^2 .
$$
R96、R97、R98、R99 的 q 只表示 $\delta$。级数负指标置零，$c_i=B_{p+i}$ 在 i 为负时仍可能为 1。$i<p$ 才用 $W_i$ 是真实 $2p+i$ 行与另一二值行之差，按 $Y_i$ 非零激活真实行。

## 分支如何合并

若 $v\ge3g$，由于 $g>S\ge6$，主界直接成立。以下均在 **$0<\delta<g$** 内。[R91](../Green28-R91/proofs/four.md) 给 $p>4g$，$[0,4g)$ 的单位恰为 $0,g,v$。若 $i<2g,\ i+v<4g,\ L_i>0$，三行 $G_i,G_{i+g},G_{i+v}$ 在偏移 $0,S,2S$ 上为置换，原因是每行至少用一格，每列因同一对单位的正差至多用一次。对 $Z_i=1,\ i<g$ 以 $g+i$ 行读到的偏移 S 或 $2S$ 定为方向 1 或 2。

| 原点分支 | 必要限制 | 核心证据 |
|---|---|---|
| $Z_{g-S}=1$ | $\delta\ge g-2S-d+1$ | [回读](inputs/current/response.md)、[加强](inputs/current/extend.md)、[等号补证](inputs/current/edge.md)，审核侧精确证书，本批另核 |
| $Z_{g-2S}=1$ | $2\delta\ge g+4e+1$ | [R96](../Green28-R96/proofs/second.md) 至 [R99](../Green28-R99/proofs/return.md)，跨界回溯和六位分类 |
| 共同限制 | $\delta\ge7$ | R93 和 R94，合用前批禁距及[模 6 补论](inputs/review/combined.md) |

两种方向为互斥情形，取下界的较小值，再和共同限制取较大值。R92 另外给出 $g\ge2S\Rightarrow\delta\ge\lceil r/2\rceil$，$g\ge2S+d\Rightarrow\delta\ge\lceil 2r/3\rceil$，仍可同时使用。

## 八轮的依赖顺序

1. [R93](../Green28-R93/R93_REPORT.md) 查实际补量。$x=\delta<S$ 时 $c_{S+\delta}=0$，强制标记从 $S+d+2\delta$ 改到 $S+d+3\delta$。原来的位置必为零。
2. [R94](../Green28-R94/R94_REPORT.md) 证明 $\delta\mid b,\delta\mid S+e$ 时的整段递推，把 $2S$ 前的等差列送到严格低于 g 的所有倍数，结合 R93 和审核补论排除 6。
3. [R95](../Green28-R95/R95_REPORT.md) 将第二次读数推至 $\delta<2S+e$，给出无需小余量的分流，并排除 $2S$。第一方向的外部证书仅用其中 (3)。
4. [R96](../Green28-R96/R96_REPORT.md) 给出第二方向 $2\delta\ge g+S$ 的直接证明。定位关键位置时参考了审核侧[合并表](inputs/current/bound.md)，本页用两个零窗口和禁距独立推导。
5. [R97](../Green28-R97/R97_REPORT.md) 在第四单位可能出现后，迟到单位需要两份贡献而最多只有一处可用，得到 $2\delta\ge g+S+2e$。
6. [R98](../Green28-R98/R98_REPORT.md) 在两方向均可考察 $P_n^*=L_n+L_{n-g}$。其首次负值迫使一个实际空行及相邻非空行，11 个放宽词全部禁掉中格。此步不使用 R96、R97。
7. [R99](../Green28-R99/R99_REPORT.md) 证明第二方向必遇见上述负串，并且该串必须更早开始。等号候选在 k 为零处只剩一个，两个可能的补量位置均导致矛盾。最后得到 (16)。
8. [R100 新回读](proofs/transfer.md) 把双满行继续推过 $4g$，证明缺口必由单独一个晚单位补 h，$t+\delta=g$ 仍然不许缺口，首窗内仅 e 偏移可留下。它用 R98，独立于 R99 的最终间距。另见[证书复核](proofs/tables.md)。

## 尚未闭合的部分

* 第一方向仍须处理 $0<g-\delta<2S+d$。第二方向满足 $2\delta>g+4e$，且由 R99 (17) 必须存在 $\ell\ge1$ 使 $k=2\delta-g-2e-S-\ell b\ge0$。已排的是最早等号，不应把所有 k 均视为零。
* R100 的新回读在 $k>0$ 有明确的迟到单位入口。缺少能对所有 b 余类反复迫出更早空行的条件。放宽后的六位词或 e 偏移不说明有真实分解。
* $v\ge3g$ 只按数值满足本界，未用反设范围中的三行置换排除它。本批没有完成从任意 I 型出发的矛盾。

## 证据等级和复现

本批是书面数学与标准库整数核查。第一方向含无上界参数下的有限符号证明，第二方向等号用了完整局部掩码分类。其余数值代入用于检查符号、负指标和端点。表内的整数证书、来源摘录和核对方法见[复现说明](../REPRODUCE.md)。沿用历史证明，不启动 Lean，本批没有新增内核声明。
