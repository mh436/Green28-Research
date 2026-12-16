# 第 5 表的排除

令 $a^3+a^2=1,\ 0<a<1$。写 $U,V$ 为左边权重 $1,a$ 的指示多项式，$Y,H,J,K$ 为右边权重 $1,1-a,2a^2-1,1-a+a^2$ 的指示多项式。设常数项皆为一，$V$ 非零，乘积二值。小写字母表示相应指示多项式在 1 处的值。无需假设额外权重出现，无需首一。

## 坐标恒等式

置 $Q=H+K,\ R=2J+K,\ D=Y-J$。右边为 $D+Q-aQ+a^2R$。三次式无有理根，因此可独立比较 $1,a,a^2$ 坐标。实际乘积给
\[
 UQ=V(D+Q),\quad UR=V(Q+R),\quad U(D+Q)+VR\ \text{二值}.
\]
从前两式消去 $U$ 得 $V(DR-Q^2)=0$，从而 $DR=Q^2$。R34 的前端读数给出 $V$ 的最低次数 $p>0$，$V_p=1$，$Q+R$ 同阶且首系数为一。由第二式，$R$ 的首项为 $X^{2p}$，故 $K_{2p}=1$，$k\ge1$。以 $R(1)>0$ 乘下式，两边之差就是 $(2Q(1)-R(1))^2$，所以
\[
 4(h+k)\le 4(y-j)+2j+k=4y-2j+k.                 \tag{1}
\]

## 固定一个分数位置作交叉计数

设 $S=U+V,\ L=Y+K,\ N=2H+J$。逐系数有
\[
 SL\le1,\qquad S N\ge 2VY+3VK,                   \tag{2}
\]
其中第一项的 1 表示每个系数上限。具体地，按 $UY,UH,UJ,UK,VY,VH,VJ,VK$ 顺序将一个和的八种重数记为 $x,b,c,d,y',f,g,h'$。它们是非负整数，三条式子给
\[
 x+b+d-c+2g+h'\le1,\quad b+d=y'+f+h'-g,\quad
 2c+d=f+2g+2h'.
\]
`five_scalar` 用整数线性算术直接推出 $x+d+y'+h'\le1$ 和 $2(b+f)+c+g\ge2y'+3h'$。附带行表可供手查，但不进入内核依赖。

对任意固定位置 $p$，求和 $\sum_{t\in\operatorname{supp}L}(SN)_{p+t}$。固定 $N$ 中的位置 $i$。若 $s+i=p+t$ 和 $s'+i=p+t'$ 都有贡献，则 $s+t'=s'+t$。由 $SL$ 的唯一性得 $t=t'$，且对应的 $S$ 系数至多一。故每个 $i$ 最多付出 $N_i$，总和不超过 $2h+j$。另一方面 $V_p=1$，(2) 令此总和至少为 $2y+3k$，即
\[
 2y+3k\le 2h+j.                                \tag{3}
\]
合并 (1) 与两倍的 (3)，得 $9k\le0$，与 $k\ge1$ 矛盾。

形式化链为 [Cross38](../lean/Cross38.lean) 的 `budget`、[Masks38](../lean/Masks38.lean) 的 `frame_of_fits`、[Demand38](../lean/Demand38.lean) 的 `count5` 和 [Fifth38](../lean/Fifth38.lean) 的 `exclude05`。它仅调用历史接口和本轮 Lean 证明。
