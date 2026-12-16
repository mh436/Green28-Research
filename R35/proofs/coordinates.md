# 两端坐标与严格分离

以下论证采用审核方 `positions-coordinate.md`、`ends-and-columns.md` 中的坐标思路。两份稿的内容摘要见[初核记录](../evidence/interfaces.md)，文件散列见[输入清单](../evidence/first-read.json)。本文给出独立可读的证明。所有定理名均在 `Green28R35` 下，历史结果另标轮次。

## 1. 假设和归一化

设原多项式 $A^\circ,B^\circ\in\mathbb R[X]$ 首一，逐项非负，积只有系数 $0,1$。假设 $\dim_{\mathbb Q}\langle A^\circ_i:i\ge0\rangle=2$。记 $A^\circ=X^uA,B^\circ=X^wB$，其中 $A_0 B_0\ne0$，令 $C=AB$，$D=\deg A,E=\deg B$。初始移位仅附加零系数。每个因子的系数在 $[0,1]$ 内，因为与另一因子的首项相乘即给出某个二值系数的一项非负贡献。由 $C_0=1$ 得 $A_0=B_0=1$。支撑内部仍可有任意空档。

记严格分数位置集为 $S(P)=\{i:0<P_i<1\}$，不同严格分数值集为 $W(P)=\{P_i:i\in S(P)\}$。平移使位置集作同样平移，值集不变。以下记 $q=|W(B)|$。注意严格分数包括无理数。

用到的历史结论如下，相关声明的类型在[审计输出](../logs/audit.txt)中可核对。

* R21 的 `factor_integral` 保证首一二值积的首一因子系数为代数整数。也可从根看出，每个因子的根均为首一整多项式的根，系数是这些根的整系数对称式。因此有理系数为整数，在本题中只能为 0 或 1。
* R30 的 `common_field` 给出两边共同的有限系数域 $K$。直接看，归一化后由 $C_i$ 逐位回代可用左侧系数表达每个右侧系数，反之亦然。
* 记 $n=[K:\mathbb Q]$，$h=n-1$。R32 的 `degree_three` 保证 $h\ge2$。该旧结论使用 R21 的全实域定理排除次数至多 2。R32 的 `degree_le_values` 给 $q\ge n$。以下严格分离的新增步骤不需要对每个嵌入构造多项式。

取 $p=\min S(A)$ 和 $D-t=\max S(A)$，二者存在，因为有理系数不能张成二维。两端为单位，故 $p,t>0$。令 $a=A_p$。它无理，故 $1,a$ 是有理张成的一组基，$K=\mathbb Q(a)$。唯一写成

$$A=U+aV,\quad U,V\in\mathbb Q[X].$$

有 $U_0=U_D=1$，$V$ 的支撑恰为 $S(A)$，$V_p=1$，$V_{D-t}=v\ne0$。于是 $A_{D-t}=c+va$，$c,v\in\mathbb Q$。`Line` 来自 R32，`getEnds` 补足末端，`slopeUnique` 给斜率唯一性。

## 2. 一个坐标泛函

取 $\pi$ 为幂基 $1,a,\dots,a^h$ 的最高坐标泛函，延拓成 $\mathbb R\to\mathbb Q$ 的有理线性映射。`nextPower` 和 `powersFull` 通过乘以 $a$ 稳定的子空间给出基的性质。以下按 Lean 的层号 $k$ 书写，$R_k$ 对应交接稿的 $T_{h-k}$。

$$(R_k)_j=\pi(a^{h-k} B_j),\qquad 0\le k\le h.$$

若 $x\in K$ 在所有坐标 $\pi(a^i x)$，$0\le i\le h$，上都为零，则 $x=0$。否则把 $a^h/x$ 按基展开可得 $\pi(a^h)=0$。从而当 $(R_k)_j$ 在 $1\le k\le h$ 全部为零时，$B_j=(R_0)_j$。这是对 $B_j-(R_0)_j$ 使用上面的判别，继而 $B_j$ 有理并为二值。见 `detect`、`bitAt`。

将 $a^{h-k-1}C$ 的每个系数用 $\pi$ 读出。因 $C$ 二值且 $0\le k<h$，读数为零。展开完整卷积并用 $U,V$ 的有理性得到

$$U R_{k+1}=-V R_k.$$

从 $R_0$ 首尾分别为次数 $0,E$ 的单位出发，比较每步两端的最低项及最高项，得到

$$\begin{array}{c|cc}
 &\text{指数}&\text{系数}\\ \hline
\text{最低}&kp&(-1)^k\\
\text{最高}&E-kt&(-v)^k
\end{array}$$

这里比较的是同一基下的两端。反读重新选基仅用于第 4 节的定向。多项式 $R_k$ 全部非零，因此 $E\ge h(p+t)$。这些等式是 `project`、`rays`、`weakDegree` 的内容。

## 3. 分开计算值和位置

对 $1\le k\le h$，$kp$ 与 $E-kt$ 两个位置在所有层号大于 $k$ 的坐标上都为零，在层 $k$ 的坐标非零。于是它们的 $B$ 系数都严格在 0 与 1 之间。若两个值相同，其最大的非零层及该层读数必须一致。这给出

$$q\ge h+\#\{1\le k\le h:v^k\ne1\}.$$

当 $v^k=1$ 时，读数相同不足以推出原系数相同。特别地，$v=-1$ 时偶数层不保证再贡献一个值。这里未使用严格分离。

若 $v=1$，末端值与首端值之差是绝对值小于 1 的有理代数整数，故相等。若 $v=-1$，两值之和为开区间 $(0,2)$ 中的有理代数整数，故互补。两种逆命题由斜率唯一性成立。因此异值时所有奇层都贡献，$q\ge h+\lceil h/2\rceil$。若还不互补，$v\notin\{-1,1\}$，得 $q\ge2h$。同值情形沿用 R32 的 $q\ge h+1$。见 `columnCount`、`signs`、`realSpectrum`。

## 4. 严格分离

由第 3 节 $B_p>0$。在 $C_D$ 中已有单位配对 $A_D B_0=1$。若 $p=t$，还会出现 $A_{D-t}B_p>0$，矛盾。故 $p\ne t$。同时反读两个因子保留二值积、归一化、系数张成和系数域，并互换 $p,t$。若需要反读，就在反读方向重新选 $a$ 并构造坐标。可设 $p>t$。

反设 $E=h(p+t)$。令 $Z=-X^p$，由第 2 节 $R_h=Z^h$。写 $V=X^p g$ 和 $R_{h-1}=Z^{h-1}P$。有 $P,g\in\mathbb Q[X]$，常数项都为 1。代入最后一条递推并消去非零单项式，得 $U=gP$，从而

$$\deg P=p+t=:m,\quad R_k=Z^k P^{h-k},\quad A=g(P+aX^p).$$

中间的等式由递推反向归纳，消去非零多项式 $V$ 即得。因 $P+aX^p$ 和 $gB$ 都有常数项 1，反读后皆首一，乘积为反读后的二值积。`factor_integral` 此处不要求这两个中间因子非负。故 $P_i$ 在 $i\ne p$ 时为整数。

对 $0<i<p$，所有 $R_k$，$k\ge1$，都读为零，故 $B_i=(P^h)_i$ 为二值。若此前的正位置 $P_j$ 都为零，展开幂即得 $(P^h)_i=hP_i$。由 $h\ge2$ 和整数性推出 $P_i=0$。归纳给出全部这样的零位。

现在 $p<m<2p$。在 $m$ 行，$k\ge2$ 因最低次太高读为零，$R_1$ 读出 $-(P^{h-1})_t=0$，其中 $0<t<p$。故 $B_m=(P^h)_m$ 为二值。由于 $P-1$ 的最低次至少为 $p$，两个正指数不能相加到 $m$，所以 $(P^h)_m=hP_m$。这与 $P_m$ 为非零整数矛盾。

因此 $E>h(p+t)$。两列在 $hp<E-ht$ 处分开，每列自身也不重复，从而 $|S(B)|\ge2h$。形式化路径为 `tightDivision`、`purePowers`、`integralPart`、`strictOriented`、`strictDegree` 和 `positionCount`。原乘积的相应位置为 $w+kp$ 和 $w+E-kt$。`realCoordinates` 返回移位和归一化数据，`realPositions` 直接给出原 $B^\circ$ 的位置数。

第三列的额外假设和计值见[第三列证明](third-column.md)。
