# 从真实概率到五重四轻矛盾

本文给出证明路线和逐支核对入口。精确定理见 [声明摘录](logs/highlights-112.txt)，完整形式证明见 [源码](lean/)。$S$ 在下文表示轻点的跨度，Lean 主定理的参数 `S` 则是第一枚的完整支撑。约定缺项及负下标的系数为零。文中提到“一行”时，指和取某一固定值时所有表示的概率之和。

[第一步 · 比值与个数](ratio.md) · [第二步 · 计数区间](intervals.md) · [结果总览](README.md)

## 1　为什么只剩九个点数中的一种

将两个支撑的最小值各自平移到零。第一枚除以较大的概率 $z$，把重位与轻位分别写成二值多项式 $U,V$。若可达和的共同质量为 $C$，将第二枚的概率乘 $z/C$ 得 $B$。则 $F=(U+aV)B$ 系数全是 0 或 1。允许 $B$ 有任意多项和任意多种正系数。前作在三次条件下已给出 $a^3+a=1$，两端都是重位，$B_0=1$，且 $0<p<q,\ 2q\le3p$。这些属于归约的结论，调用者不必额外假设。

第一枚若有 $m$ 个重位、$k$ 个轻位，前作给出 $m\ge2,k\ge4$ 和两段充分条件
$$
\frac{7}{30}\le\frac mk\le\frac{11}{10}\qquad\text{或}\qquad \frac mk\ge\frac{35}{27}.
$$
在 $m+k\le10$ 内唯有 $(5,4)$ 不在两段中。见 [Small109R](lean/Small109R.lean)。若跨度结论失败，必有 $D<4q+5$，因为 $2S-D=D-4q+2(q-p)$。已有反射结论强迫重位关于中点对称，且轻位与其反读不相交。这些性质仅在反设分支中使用。

[R110](branches/R110.md) 取较短端为正向，$W$ 是轻位按 $D$ 反读的多项式。多项式和支撑以下共用记号，$X^j$ 的系数写成下标 $j$。有
$$
\begin{aligned}
 U&=\{0,c,M,2M-c,2M\},\qquad D=2M=p+q+S,\\
 V&=p+\{0,i,j,S\},\qquad W=q+\{0,d,d+\ell,S\},\\
 S&=j+d,\quad\ell=j-i,\quad 0<d<i<j,\quad d<c<M.
\end{aligned}
$$

## 2　两个方向应当怎样比较

[Bridge105](lean/Bridge105.lean) 为每一端提供自己的真实搭档和一个额外二值多项式。短向使用 $B,F,H$，满足
$$
 N(U,V)H=F N(U,W),\qquad N(U,V)=U^3+UV^2+V^3.
$$
长向用 $B',F',H'$，对调 $V,W$。不需要 $B=B'$，也不要求 $H$ 有与 $F$ 相同的非负分解。对照附证时，注意局部符号 $P,Q$ 有时改指四项掩码和六项差。

三次系数表将 $B$ 写成 $A-aP+(1+a^2)Q$，其中 $A,P,Q$ 是整数多项式，$UP=VA,\ UQ=VP$。令 $K=UA,\ Y=F-K,\ G=H-K$。由 $a^3+a=1$ 及范数等式得
$$
 U^2Y=V^2K+V^3A,\qquad U^2G=W^2K+W^3A .
$$
这两个整系数等式可逐项使用。文中除以 $U$ 的地方均在原点作形式级数展开，因 $U_0=1$。三个限制反复出现。

* $|Y_s-G_s|\le1$。若 $G_s\ge2$，则 $K_s<0$。若此时 $F_s=0$，非负性给 $(UB)_s=0$，再由 $1,a,a^2$ 的有理线性无关得 $K_s=0$，矛盾。故 $F_s=1$，从而 $Y_s\ge G_s$。
* $Z_t=B_t=A_t$ 在 $t<p$ 是位，$T_t=B'_t=A'_t$ 在 $t<q$ 是位。两者不互换。两个伙伴单位不能相距任一正重差或轻差。否则同一行会收到两份 1 或两份 $a$，而 $2a>1$。
* 若 $w\in W,\ B_t=1$，则 $(UB)_{w+t}=K_{w+t}=0$。若某个 $u\in U$ 有 $B_{w+t-u}>0$，反射后重位 $D-u$ 配 $B_t$ 已占满的和，恰是轻位 $D-w$ 配 $B_{w+t-u}$ 所在的和。见 [shifted_zero](lean/Shade112R.lean)。此外在 $3p$ 前这类行的 $F$ 也为零，见 [shiftedVoid](lean/Pair111.lean)。

另一个关键用法是 $L=D+p$。由 $B_p=1-a>0$ 及 $U$ 自反，对每个 $u\in U$ 都有 $F_{L-u}=1$，所以 $(UG)_L\le(UY)_L$。这个不等式一次比较五行，保留了各行来自同一个搭档的条件。见 [count_reflected](lean/ShortBank112R.lean)。

## 3　首差将问题分成五种情况

比较 $X^p(V-X^pU)$ 和 $X^q(W-X^qU)$。记首次至少有一项非零的次数为 $n$，两项在此的系数分别为 $\alpha,\beta$。由 [R110](branches/R110.md) 得
$$
 n=2q+d=2p+e,\qquad e=d+2r,\qquad r=q-p,\qquad \beta=1,\quad\alpha\in\{0,1\}.
$$
[R111](branches/R111.md) 在 $n+p$ 比较两种展开，保留恰好进入的平方项。[R112](branches/R112.md) 用额外的 $3p$ 行等式把结果接到整数标签，得到 [G112.Chart](lean/Chart112.lean)。此时的 [G112.dice_ten](lean/Result112.lean) 仍有例外，下面的合并证明逐项排掉它。

| 首差及位置 | 排除手段 | 纸面细节 | Lean 终点 |
|---|---|---|---|
| $\alpha=1,\ e=i,\ c>p$ | 比较 $3p+j,3p+S$，被强迫的单位增加三份贡献，二值差至多为 $-2$ | [两次读数](branches/LATE.md) | [late_reduction](lean/LateEnd112R.lean) |
| $\alpha=1,\ e=i,\ c<p$ | 先在 $D+p$ 读 $U^2(F-H)$，再读 $p+M$，回到实际行得 $0\ge1$ | [第一内点](branches/FIRST.md) | [no_first](lean/IEnd112R.lean) |
| $\alpha=1,\ e=j,\ i=c$ | 由两行的极限差额强迫互补权重，另一实际行因而超量 | [第二内点](branches/SECOND.md) | [no_second](lean/JEnd112R.lean) |
| $\alpha=0,\ i=c$ | 先逼出 $2c\le q+d$，再按 $j\le q$ 与 $j>q$ 两段强制同距的两个伙伴单位 | [双向](branches/DELAY.md) · [反射](branches/TWO-SIDES.md) · [收尾](branches/MATCH.md) | [no_equal](lean/NEnd112R.lean) |
| $\alpha=0,\ i<c$ | 中点近、远两段分别提供六个输入，在 $D+p$ 与 $D+p-c$ 得到矛盾 | [严格内点](branches/STRICT.md) | [no_strict](lean/UEnd112R.lean) |

为何没有其他情况？[FirstGap](lean/FirstGap112R.lean) 保证 $i$ 前无正重位，故 $i\le c$。$c=p$ 会使重轻同位。$\alpha=1$ 时两个内点穷尽。$\alpha=0$ 且 $i<c$ 时必有 $e<i$。形式化分派见 [chart_strict](lean/UBase112R.lean)。

## 4　延迟分支怎样进入最后两种情况

[zero_delay](lean/Pulse112R.lean) 从 $\alpha=0,\ \beta=1$ 得
$$
 3p\le n<5p,\quad x=n-3p=e-p,\quad K_n=-1,\quad K_x=1 .
$$
这里 $K_x=1$ 只有在另证 $x<p$ 后才读成 $Z_x=1$。[solitary](lean/Interior112R.lean) 给出 $[1,p+d]$ 内恰有一个重位，即 $c$。还要证明 $c<q$。等号违反长向重轻不相交。若 $c>q$，在 $L=D+p$ 利用此前无正重位和 [参数界](lean/Bounds112R.lean)，有
$$
 (UY)_L\le3,\qquad (UG)_L=(W^2A)_L+\big[W^3(2-U)A\big]_L\ge-1+5=4.
$$
前者见 [paid_upper](lean/TripleZero112R.lean)，后者分别见 [cube_ledger 和 first_square](lean/Ledger112R.lean) 与 [third_lower](lean/FarVoid112R.lean)。三次项下界使用 $i,j$ 两次读数的 [共同来源](lean/Incoming112R.lean)。这与第 2 节的反射比较冲突。

当 $i=c$ 时，先证明 $c\le e$。此后 [h_end](lean/HEnd112R.lean) 把 $2c$ 压到 $q+d$ 以内。[MATCH](branches/MATCH.md) 对两个剩余区间都找到了 $Z_{q+d-j}=1$。再从 $n+c$ 逼出 $Z_{2c-j}=1$，由 $U$ 的反射产生同距冲突。

当 $i<c$ 时，令 $i=e+y,\ c=i+b,\ h=c-p$。有 $y,b>0,\ h=x+y+b\le d$。取 $t=M-p-i$，则 $t=0$ 意味重轻相交。近、远中点按 $M<p+q$ 与 $M\ge p+q$ 划分，这和 $t$ 的正负是两种不同的划分。两线在 [ReflectNeed](lean/TFrame112R.lean) 汇合。一条路线给出 [v_long](lean/VEnd112R.lean) 和 [t_end](lean/TEnd112R.lean)，另一条路线从分支前提本身推出 [reflect_inputs](lean/UEnd112R.lean)，不保留待证假设。核心是
$$
 -1\le(F-H)_{L-2c}\le[U^2(F-H)]_L\le (U^2Y)_L-3\le-1.
$$
每处都取等。$t<0$ 时 $G_{L-2c}$ 必为零，与差值矛盾。$t>0$ 时实际行给 $(UY)_{L-c}=0$，等号链却要求它为 1。见 [逐式证明](branches/STRICT.md)。

## 5　从分支回到骰子

[no_chart、profile_span 和 no_exception](lean/UEnd112R.lean) 同时处理正读和反读。由 [span_ten](lean/SpanTen112R.lean) 消去 `G112.dice_ten` 的唯一例外，得到 `G108.Conclusion`。若恰有四个轻点且重位数超过六，旧计数定理已适用，因此 [span_four_light](lean/Counts112R.lean) 不限制重位个数。若第一枚全在同一整数格，选取第二枚任一非空剩余类，只有该类能参与相应的和，除去平移后同除格距即可。见 [lattice_span](lean/Grid112R.lean) 和 [lattice_floor](lean/Metric112R.lean)。

这条依赖链中没有使用 $D\le48$ 的历史枚举，没有把任一外部计算当作证明前提。这部分的具体核查范围见 [验证记录](VERIFY.md)。
