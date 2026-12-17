# 三值二次坐标与偏离位置

## 假设和结论

设 $A,B$ 为首一非负实系数多项式，$AB$ 二值，$A$ 的系数落在 $\{0,1,a\}$，$0<a<1$，而 $B$ 至多有三种不同的严格分数值。若两因子没有同时二值化，R40 的归约给出 $a$ 的三次关系

$$P(Y)=Y^3+kY^2+mY-L,\qquad L>0,\quad m+k\ge L.$$

各参数均为整数，$P(Y)/(Y-a)$ 在实线上严格正。移除两因子的最低幂后，以 $U,V$ 表示第一个因子的单位与 $a$ 的二值掩码。令 $p=\min\operatorname{supp}V>0$。两因子常数项为 1，第二因子有且仅有三种不同的严格分数值。它有唯一整数坐标 $M-aQ+a^2R$。用 $Z,H,T,S$ 分别表示单位与三种分数的指示多项式，写成

$$ B=Z+(1-a)H+(w-qa+a^2)T+(e-fa+ra^2)S. $$

这里和下文的 $B$ 已归一化。$H,T,S$ 的首个非零位置分别为 $p,2p,s$，其中 $s>2p$ 且 $r\notin\{0,1\}$。这是 R40 的 Shape 与本轮 [Live.full](../lean/Real41.lean) 的结合。相同的 $Q,R$ 非零坐标对给出的权值只差一个整数，它们又都在开区间中，故常数坐标相同。

本轮证明 $r=2$ 且存在 $p<j<3p,\ j\ne 2p$，满足 $V_j=H_j=1$ 与 $R_{p+j}=2$。因而 $2\le p,\ s<4p$。结论没有次数、重数、支撑间距和同一和的表示数限制。

## 两个前缀

对 $C=AB$ 比较三坐标得

$$C=UM+LVR,\qquad UQ=V(M-mR),\qquad UR=V(Q+kR).$$

记 $D=M-mR$。还可直接使用 $C=U(M-Q)+V(D+LR)$。任意有单位对 $U_i=Z_j=1$ 的和 $i+j$ 不允许另一对正项贡献。特别在 $p,2p,3p$ 均无这样的单位对，因为 $V_p$ 与 $B_0,B_p,B_{2p}$ 都可正配。对 $i>0$，$Z_i=1$ 排斥 $U_i=1$ 或 $V_i=1$。

在 $V-UW$ 的首个未处理位置 $n$ 读系数 $\delta$。由后两条卷积等式，若其更低位均为零，则

$$ R_n=[W(Q+kR)]_n,\quad Q_n=\delta+(WD)_n,\quad
R_{n+p}=\delta+[W(Q+kR)]_{n+p} .$$

理由是 $U$ 常数项为一，$D_0=1$，$Q+kR$ 从第 $p$ 项以一开始。参见 [read_one](../lean/Prefix41.lean) 与 [read_two](../lean/Gaps41.lean)。

先用 $W=X^p$ 读 $n=p+x,\ 0<x<p$。低位有 $Q_x=R_x=0$。此时

$$\delta=V_n-U_x,\quad R_n=0,\quad Q_n=\delta+M_x,\quad R_{n+p}=2\delta+M_x.$$

$Q_n,M_x$ 都是位。负偏离要求 $U_x=M_x=1$，已排除。所以任何偏离必有 $\delta=1,V_n=H_n=1,R_{n+p}=2$。若没有偏离，则在 $0\le x<p$ 有 $V_{p+x}=U_x$，$Q_{p+x}=R_{2p+x}=M_x$。这时 $H_{p+x}=Z_x$，在 $2p$ 处读得

$$ \varepsilon=V_{2p}\in\{0,1\}, \qquad w=1,\quad q=1+\varepsilon,\quad R_{3p}=1+2\varepsilon+k. $$

再取 $W=X^p+\varepsilon X^{2p}$，读 $n=2p+x,\ 0<x<p$。只要求前面读过的位置没有偏离。这时

$$
\delta=V_n-U_{p+x}-\varepsilon U_x,\quad R_n=M_x,\qquad
Q_n=\delta+M_{p+x}+\varepsilon M_x,\quad
R_{n+p}=2\delta+M_{p+x}+(2\varepsilon+k)M_x .
$$

若 $M_x=1$，则 $Q_{p+x}=1,M_{p+x}=1$ 且 $R_n=1$ 强制 $Q_n=q$，故 $\delta=0$。若 $M_x=0$，则 $Q_n$ 和 $M_{p+x}$ 都是位。负偏离要求 $Z_{p+x}=1$，此时 $U_{p+x}=V_{p+x}=U_x=0$，矛盾。正偏离必有 $\delta=1,V_n=H_n=1,R_{n+p}=2$。以上两个区间的证明允许 $r$ 任意。下面证明不能同时保持匹配，由此给出 [Deviation](../lean/Deviation41.lean) 见证。

## 同时匹配时的三倍行

假设两个区间都匹配。令 $c=V_{3p}$。两次的读式给出 $s\ge3p$ 和

$$ Q_{3p}=c+1-m+\varepsilon,\quad R_{3p}=1+2\varepsilon+k,\quad
 R_{4p}=c+Q_{3p}+kR_{3p}+\varepsilon(q+k). $$

在 $i<3p$ 处 $M_i$ 为位，若等于一，必有 $Z_j=1$ 且 $i-j$ 在 $0,p,2p$ 中。这由三个区间依次读出，详见 [before_three](../lean/Shape41.lean)。于是 $(UM)_{3p}$ 中除 $M_{3p}$ 外的乘积必为零，否则会在 $p,2p,3p$ 之一出现单位对。又 $(VR)_{3p}=1$，真实行有正贡献，得到 $M_{3p}=1-L$。

## $s=3p$ 的四倍行

此时 $e=1-L,\ f=c+1-m+\varepsilon,\ r=1+2\varepsilon+k$。在 $i<4p$ 处，$R_i=1$ 须有 $Z_{i-2p}=1$，$R_i=r$ 须有 $Z_{i-3p}=1$，负下标读作零。最后一个区间可从读式
$R_{3p+x}=M_{p+x}+(2\varepsilon+k)M_x$ 直接看出。若 $M_x=1$ 则 $M_{p+x}=1$，否则 $M_{p+x}=Z_{p+x}$。这里完全没有假设第三段继续匹配。

在四倍行只保留左下标 $0,p,2p,3p$。由上段，任何 $i>0$ 且 $U_i=1$ 都不能遇到 $R_{4p-i}\ne0$，否则诱导 $p,2p$ 的单位对。$V_i=1$ 只有 $i=p,2p$ 才能遇到该非零坐标，因为 $p<i<2p$ 时 $V_i=U_{i-p}$。其余各对在 $UM+LVR$ 与 $U(M-Q)+V(D+LR)$ 的坐标贡献都非负。直接得

$$M_{4p}+L(r+\varepsilon)\le1,$$
$$M_{4p}-Q_{4p}+e-(m-L)r+(1-m+L)\varepsilon+c\le1.$$

这一 [单向估计](../lean/Four41.lean) 避免了用 $Q_{4p}$ 的未证精确公式。[首步记录](../evidence/first-read.md) 末段中的精确式只在继续匹配时有相应的读式依据，最终证明没有采用它。

因 $M_{4p}\ge 1-L$，第一式排除 $r\ge2$。写 $r=-\tau,\ \tau\ge1$，令 $x=T_{4p},y=S_{4p}$，$D_1=m-L,\ D_0=-k=\tau+1+2\varepsilon$。于是 $D_1\ge D_0$。从 $R_{4p}$ 的读式得

$$m=\tau^2+(1+\varepsilon)\tau+1+2c-x+\tau y.$$

将 $M_{4p}-Q_{4p}\ge-\varepsilon x+(D_1-c-\varepsilon)y$ 代入第二式消元，得

$$0\ge(D_1-D_0)(1+\tau-\varepsilon+y)+(\tau-c)+(1-\varepsilon)x+(1+\varepsilon-c)y.$$

逐项非负，故 $\tau=c=1$ 且 $D_1=D_0$。若 $\varepsilon=0$，有 $x=0,k=-2,m=5+y,L=3+y$，第三个分数值却是 $-(1-a)(2+y-a)<0$。若 $\varepsilon=1$，有 $y=0,k=-4,m=6-x,L=2-x$，下一节排除。精确消元参见 [Arithmetic41](../lean/Arithmetic41.lean)。

## 整数缺陷不等式

由 $V\ne0$ 及两式消去 $U$，得 $(D-kQ)R=Q^2$。对任意整数 $j$，置 $Q'=Q-jR$，$D'=D-kQ-2jQ+j^2R$，则 $D'R=(Q')^2$。利用 R39 的 defect_square 得

$$ \sum_i \left(D'_i R_i+Q'_i(Q'_i-1)\right)\ge 0 .$$

参见 [Gram41](../lean/Gram41.lean)。在前节最后两种情况取 $j=2$。令 $d=m-5$。每个 $T$ 项的贡献为 $-d$，每个 $S$ 项贡献为 $2d-1$，其余贡献全为零。$d=0$ 时由 $S$ 非空矛盾。$d=1$ 时总和为 $-R(1)$。此时 $D+5R=M-R$ 逐项非负且常数项为一。若 $R(1)\le0$，则 $D(1)>0$，从 $UQ=VD$ 得 $Q(1)>0$，与 $UR=V(Q-4R)$ 在 1 处的符号冲突。故 $R(1)>0$，仍矛盾。

## $s>3p$ 的首次第三值行

由于 $R_{3p}$ 只可能为零或一，$M_{3p}=1-L$ 强制 $L=1$ 和 $M_{3p}=Q_{3p}=R_{3p}=0$。联立 $m+k\ge1$ 与三倍行得 $\varepsilon=0,c=1,k=-1,m=2$。由 $P$ 在 $1/2,3/5$ 处的符号得 $1/2<a<3/5$。这时 $w=q=1$。

在第 $s$ 行除去配对 $(0,s)$，其余右项的下标都小于 $s$。记本行 $y=UT,\ h=UH+VT,\ d=VZ$ 为三个非负整数计数。比较三个坐标得到

$$y+r=VH\ge0,\qquad e+y+h\le1,\qquad f=r+d-h.$$

这里仅用上界，允许未列出的非负项。形式化直接在去掉单个配对的反对角线上求和，见 [Late41](../lean/Late41.lean)。第三个分数值为正，代入即得

$$ y+h(1-a)+da+ra(1-a)<1.$$

若 $r<0$，则 $y\ge-r$ 与 $a(1-a)\le1/4$ 迫使 $y=1,\ r=-1$。再由 $a(1-a)<\min(a,1-a)$ 得 $d=h=0,f=-1$，并由正性与上界得 $e=0$。若 $r\ge2$，用 $a+2a(1-a)>1$ 与 $2(1-a)+2a(1-a)>1$ 依次得 $d=0,\ h\le1$。此时 $f=r-h,\ e\le1-h$。

对上述两支均取 $j=1$ 的整数缺陷式。$T$ 项贡献为 $-1$，$S$ 项在负支为 $-2$，在正支至多 $r(1-2r)+h(h+1)<0$，其余为零。$T$ 非空，矛盾。因此两段匹配的所有情况均被排除。

## 回到原分解

实际分解由 [necessary](../lean/Final41.lean) 接入。一个区间内必有首个偏离，给出 $R_{p+j}=2$，结合三种严格分数值的坐标强制 $r=2$。由于严格整数区间 $p<j<3p$ 内还须排除 $2p$，$p=1$ 不可能。故当 $A$ 的首个非零项后一位已经是 $a$，原分解必有两因子二值。关于 $p\ge2$ 的偏离能否延续成完整分解，本文没有作肯定或否定断言。
