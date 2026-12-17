# 至多两种和四种正权重

## 定理

令 $A,B\in\mathbb R[X]$ 首一、逐项非负，$AB$ 每个系数为 0 或 1。若 $A$ 的正系数至多有两种不同取值，$B$ 的正系数至多有四种不同取值，则 $A,B$ 都是二值多项式。

两因子可以有初始零项，系数取值允许任意次重复。支撑大小、支撑间距和每个和的表示数均不设上限。见 [Weights42](../lean/Weights42.lean) 的 binary_two_four 和 binary_four_two。

## 归一化及前作输入

由另一因子的首项和乘积非负性，每个系数都不超过一。两因子都有首项一，所以严格介于零和一的不同取值数分别至多为一与三。若 $A$ 二值，则 $B$ 也二值，见 Green28.binary_cofactor。否则写 $A$ 的唯一严格分数值为 $a$。以下反设两因子没有同时二值化。移去两因子的最低幂，两常数项乘积为 1 且各自至多为 1，所以都为 1。

使用 R41 的 necessary、Deviation.matches 与 Live.full。下列事实都是已验证定理给出的后果，原始入口没有额外的数域或卷积假设。

1. $0<a<1$ 有代数次数三，满足
   $$F(Y)=Y^3+kY^2+mY-L,\qquad L\ge1,\quad N=1+k+m-L\ge1,$$
   其中各参数均为整数，$F(a)=0$，$F(Y)/(Y-a)$ 在实线上严格正。
2. 记 $h=1-a$，归一化后 $A=U+aV$，$U,V$ 是支撑不交的二值多项式。$U$ 的常数项与最高次项为一，$V\ne0$ 且两端为零。记 $p=\min\operatorname{supp}V>0$。
3. 第二因子恰有三种严格分数值，
   $$B=Z+hH+tJ+zI,\qquad t=w-qa+a^2,\quad z=e-fa+2a^2.$$
   $Z,H,J,I$ 是两两支撑不交的二值掩码，$w,q,e,f$ 为整数。$H,J,I$ 首次出现分别在 $p,2p,s$，$s>2p$。
4. 存在 $p<j<3p,\ j\ne2p$ 使得 $V_j=H_j=1$ 且 $I_{p+j}=1$。对 $0\le x<p,\ p+x<j$ 有 $V_{p+x}=U_x$ 与 $H_{p+x}=Z_x$。证明允许 $s<p+j$，也允许 $Z$ 在 $0$ 与 $p$ 之间非空。

把 $B$ 的坐标记作 $W-aQ+a^2R$。则 $W=Z+H+wJ+eI$，$Q=H+qJ+fI$，$R=J+2I$。令 $C=AB$。比较三个坐标可得

$$ C=UW+LVR,\qquad UQ=V(W-mR),\qquad UR=V(Q+kR). $$

令 $P=W-Q+R$。把形式变量 $Y$ 代入两因子有
$$(U+YV)(W-YQ+Y^2R)=C+F(Y)VR.$$
特别地，
$$(U+V)P=C+NVR.\tag{1}$$

在 Lean 中 R40.Book.b.D 对应 $W-mR$，后文用于整数分解的 $D$ 再扣去 $kQ$。R34.Letter.w 记录 $W$ 的系数。各计数也可直接按 R34.Letter 的五个整数坐标表示，不需要新建八个多项式对象。

## 两个特定卷积行

下标 $j$ 处两端贡献为 $a+h=1$，任何 $i+\ell=j$ 且 $i,\ell>0$ 都有 $A_iB_\ell=0$。见 [touch_zero](../lean/Contact42.lean)。

先看 $n=p+j$。若 $V_i=1,\ i+\ell=n$，则 $i\ge p$。下列分支给出 $\ell$ 处的坐标。

* $i=p,j$ 时分别遇到 $H_j,H_p$，即 $R_\ell=0,Q_\ell=1$。
* $p<i<j,\ i<2p$ 时 $U_{i-p}=1$，且 $(i-p)+\ell=j$，所以 $B_\ell=0$。
* $2p\le i<j$ 时令 $y=j-i$。有 $0<y<p$ 且 $p+y=\ell<j$。由 $j$ 行饱和得 $B_y=0$，于是 $H_\ell=Z_y=0$。又 $\ell<2p$，故 $R_\ell=Q_\ell=0$。
* $i>j$ 时 $\ell<p$，同样 $R_\ell=Q_\ell=0$，不要求 $B_\ell=0$。

因此 $(VR)_n=0$ 且 $(UR)_n=(V(Q+kR))_n=2=R_n$。在 $n=2p$ 时 $V$ 与 $R$ 起点分别为 $p,2p$，由 $U_0=1$ 得 $(VR)_n=0,(UR)_n=1=R_n$。在这两行，$U_0R_n$ 已经用完 $(UR)_n$，所以除 $(0,n)$ 外，$U_i$ 或 $V_i$ 非零均只遇到 $R_\ell=0$。此时 $Q_\ell,W_\ell-Q_\ell$ 是非负位。

在任一行删去 $(0,n)$，记 $u,v$ 分别为剩余的 $UQ$ 和 $V(W-Q)$ 计数，$\rho=R_n$。由常数坐标、一次坐标和 $(VQ)_n=\rho$，
$$W_n+u\le1,\qquad Q_n=\rho-u+v.$$
因为 $B_n>0$，
$$0<B_n=(W_n+u)-u(1-a)-va-\rho a(1-a).$$
所以整数 $W_n+u=1$。若 $u,v$ 同时为正，右式小于零，故 $uv=0$。这一推导不要求枚举 $UZ$。记第二行相应的两个计数为 $b,c$。得到

$$
t=1-uh-va-ah,\qquad z=1-bh-ca-2ah,
$$
$$
w=1-u,\quad q=1-u+v,\quad e=1-b,\quad f=2-b+c,\quad uv=bc=0.
$$

详见 [Extract42](../lean/Extract42.lean)。第二行的第三值与首个第三值有相同整数坐标，见 [closing_rows](../lean/Binary42.lean)。

## 第三行给出的符号限制

取 $n=2p+j$。记 $r=(VR)_n,\ x=(UJ)_n,\ y=(UI)_n$。配对 $V_pI_{p+j}=1$ 给出 $(VI)_n\ge1$ 及 $r\ge2$。常数项方程与 $C_n\le1$ 给出
$$ Lr-1\le (u-1)x+(b-1)y.\tag{2}$$
令 $M=\max(u,b)$，故 $M\ge2$。由 $t,z>0$ 可知 $Mh+ah<1$，从而 $a>1/2$。这迫使 $v\le1$。若 $c\ge1$ 则 $z\le h(1-2a)<0$，故 $c=0$。

于是 $P=Z+(1-v)J+I$ 为二值。在 (1) 中左侧 $(VI)_n\ge1$，扣除这一项后仍有
$$ (1-v)x+y\le Nr. $$
由 $uv=0$ 及 $M\ge2$ 得 $u-1\le (M-1)(1-v)$。代入 (2) 可得 $Lr-1\le(M-1)Nr$。各量为整数且 $r\ge2$，所以 $L\le (M-1)N$。

由 $Mh+ah<1$ 得 $(M-1)h<a^2$，结合 $F(a)=0$ 化简为
$$
a\bigl(N-(1+k+a)h\bigr)=Lh\le (M-1)Nh<Na^2.
$$
所以 $k>N-1-a$，即 $k\ge N-1\ge0$。将正二次商在顶点处求值，
$$4m+2ka+3a^2-k^2>0.$$
从而
$$4(m+1)-(k-1)^2>2k(1-a)+3(1-a^2)>0.$$

上述计数、整性取整和判别式见 [Charge42](../lean/Charge42.lean) 与 [ProjectionSign42](../lean/ProjectionSign42.lean)。没有限制 $r$ 的上界。

## 投影矛盾与概率结论

取 $D=W-mR-kQ$。由上述坐标等式得 $(U-kV)R=VQ,\ VD=(U-kV)Q$，并由 $V\ne0$ 消去 $V$ 得 $DR=Q^2$。同时 $P=D+(k-1)Q+(m+1)R$。现在 $D_0=1,R_{2p}=1$，满足 [整数投影引理](projection.md) 的所有条件，与 $P$ 二值矛盾。原多项式结论成立。

对不要求首一的非零、非负多项式，乘积若仅有一种正系数值，把两因子分别除以它们的最高次项系数。乘积首一且所有非零系数相等，所以为二值。两边的正系数取值数不增加，应用定理再还原缩放即可。见 [Uniform42](../lean/Uniform42.lean)。

对两个独立且支撑为有限整数集的随机变量，把各支撑平移到最低点为零，用概率生成多项式编码。独立性给出乘积卷积，和在支撑上均匀等价于乘积只有一种正系数值。故正概率分别至多两种与四种时，和的均匀性推出两变量分别在各自支撑上均匀。Lean 入口直至非首一正权重多项式这一层。随机变量到概率生成多项式的解释为上述书面对应。
