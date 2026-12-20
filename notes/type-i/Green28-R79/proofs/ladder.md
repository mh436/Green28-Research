# 长端负值的连续传播

## 1. 范围与结论

沿用[基线](../../Green28-R77/proofs/contact-check.md)的 I 型。只在这一页取
$$
 g=S,\qquad x=S+w,\quad 0<w<e,\quad u=3S+w,\quad v=4S+t,\quad z=w-t>0.
$$
这里 $e=2r+d,\ b=2r,\ S=e+d$。由 R77，0、S、u、v 为前四个单位，v 后的单位不小于 $5S$。$z>0$ 和 $Z_z=1$ 见[双 h 推导及复核](audit.md)。取长端 $Z_i=[B^-_i=1]$，定义
$$
 \begin{split}
 E&=U-1-X^S,\quad R=1+X^S+X^{2S},\quad J=Z/(1+X^S),\\
 G&=RZ,\quad L=G/U,\quad W=(1-X^b)L,\qquad
 Y=\big((1+X^d+X^S)/U\big)^2 Z .
 \end{split}
$$
所有这些系数负下标为零。$Y_j\ne0$ 且 $0\le j<q$ 保证 $B^-_{2q+j}>0$。在 $0\le n<p$ 时，长端实际行 $2p+n$ 非空保证 $W_n\le0$。两条事实来自[原始截断](../../Green28-R75/proofs/transfer.md)及 R53 的反射范数。下文所有 $u+S+y$ 都小于 $u+2S=5S+w<p$，因 $p\ge4S+2x+S/2$。

对每个 $y\in b\mathbb N,\ y<S$，成立
$$
 \boxed{\quad L_{u+y}=0,\quad L_{u+S+y}=-1,\quad
            G_{u+S+y}=0,\quad (EZ)_{u+S+y}=1 .\quad}           \tag{1}
$$
更一般地，只要某一 $0\le y_0<S$ 已满足 (1)，就可从它起按 b 递增至 $y<S$。这是参数无上限的有限区间定理，迭代次数随 $S/b$ 改变。

## 2. 两条激活条件

**甲。** 若 $0\le i<2S,\ Z_i=1$，则 $Y_i\ne0$。因 $i<u$，
$$
 Y_i=1-2Z_{i-d-S}+Z_{i-2d}-2Z_{i-2d-S}
$$
（$Z_{i-d}=0$）。若 $Z_{i-2d}=0$ 则为奇数。若为 1，两项扣除分别由 e 和 S 禁距消失。

**乙。** 对 $m=x+y,\ 0\le y<S$，若 $J_m=1$ 则 $Y_{m+2d}>0$。有 $m<3S,\ m+2d<u$，因为 $y+2d<2S$。另有 $m+d=S+w+y+d<3S$，这里用到 $w<e$。精确展开
$$
 Y_{m+2d}=Z_{m+2d}+2J_{m+d}
                 +Z_m-2Z_{m-S}+3Z_{m-2S}.
$$
这里 $J_m=1$ 迫 $Z_{m-S}=0$ 且 $Z_m+Z_{m-2S}=1$。若 $Z_m=1$，由 e 禁距有 $Z_{m+d-S}=0$。若 $Z_{m-2S}=1$，则 $0\le m-2S<x$，用 R53 的长端三行阻断于 $m-2S<S$ 得同一个零位。因此 $J_{m+d}\ge0$，结论成立。在长端 $2p+u+y$ 的 S 槽，实际下标恰为 $2q+m+2d$。

## 3. 逐步证明

在 $j<u$ 有 $L_j=Z_j+J_{j-2S}$，特别在 $j<2S$ 有 $L_j=Z_j$。对 $0\le y<S$ 有两个**不同**的读数
$$
 \begin{aligned}
 L_{u+y}&=Z_{u+y}+J_{x+y}-(EZ)_{u+y},\\
 L_{u+S+y}+L_{u+y}&=G_{u+S+y}-(EZ)_{u+S+y}.              \tag{2}
 \end{aligned}
$$
第一式由除以 $1+X^S$ 得到，因为 E 槽只读 $[0,S)$。第二式直接用 $UL=G$，此时 E 槽读 $[0,2S)$。**不能**在第二式把左边第二项换成 $Z_{u+y}+J_{x+y}$，这样会漏掉 E 在前一行的贡献。

初值 $J_x=Z_x=1$，故 $L_u=0$。$G_{u+S}=0$ 来自 $Z_u=0$、$Z_{u+S}=0$（R53 长端 N 的 u 行三个轻槽读零）及 $Z_{u-S}=Z_{S+x}=0$。更直接地，v 读 $Z_z=1$ 使 UZ 在 $u+S$ 占满，故前两项均为零。因此第二式给 $L_{u+S}=-1$。

若前步 $y-b$ 满足 (1)，有 $s\in\operatorname{supp}E$ 使 $i=u+S+y-b-s$ 为 Z 标记。$0\le i<2S$。甲给 $Y_i\ne0$，在 $2p+u+S+y$ 行，s 槽读 $B^-_{2q+i}>0$。故
$$
                     L_{u+S+y}\le L_{u+S+y-b}=-1 .
$$
其次 $L_{u+y}\le Z_{u+y}$。若 $J_{x+y}\le0$，直接用 (2)。否则 $J_{x+y}=1$，因为 $x+y+d<u$ 在四值段。由乙和 S 槽得 $L_{u+y}\le L_{u+y-b}=0$。

令 $j=u+S+y$。由 (2)
$$
          1\ge(EZ)_j\ge G_j+1-Z_{u+y}\ge1 .
$$
首个不等式是 UZ 唯一性。取等后 $Z_{u+y}=0$，因为 E 已占满 j，不容 S 再占。于是 $G_j=0,L_{u+y}=0,L_j=-1$。归纳完成。

## 4. 后继与门槛

在 $0\le y<S$ 的每个成功步，式 (1) 给出
$$
       Z_{S+y}+Z_{z+y}
        +\sum_{s\in\mathcal U,\ s\ge5S}Z_{u+S+y-s}=1.           \tag{3}
$$
晚单位自 $y=S-w$ 起才有机会进入。对 $y<S-w$ 恰有前两项之一。最初在 $y=b$ 处，若 $b<S-w$，由 $Z_{S+b}=0$ 得 $Z_{b+z}=1$。更一般地，若 $Z_y=1$，则第一项排空。(3) 不能解释为 v 单独负责所有位置。

归纳停止原因很具体。当 $y\ge S$，u 槽的 $L_{S+y}$ 不再必是 $Z_{S+y}$，且第一式需要补回除以 $1+X^S$ 的前项。计算 $L_{u+S}$ 时误套第一式会得到 −2，真实起点是 −1。后面的证明只用完整式。
