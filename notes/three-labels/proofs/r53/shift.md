# 沿短端再次平移

本页回到短端，反设仍为[条件 H](edge.md)。写
$$
 \lambda=d-r,\quad j=e+\lambda=S-r,\quad A=p+j,\quad N=A-S=p-r,\quad
 \nu=N-2u=\eta+\lambda .
$$
由[关键行](edge.md)，$\lambda\ge0$，短端 $Z_\lambda=1$，且 $\nu<e+\lambda<S$。$B_{p+j}=h$，$(UZ)_{p+j}=0$。置 $z=Z_{2\lambda}+Z_{\lambda-b}$。即使不调用[长端反查](return.md)排除 $d=r$，本页也覆盖 $\lambda=0$。

两项不可同为 1。事实上若 $Z_{2\lambda}=1$，长端位置 q 读此单位，迫使短端 $(UB)_{p+d+\lambda}=0$。若 $Z_{\lambda-b}=1$，短端 $p+e$ 在同一行读单位，要求 $UB$ 必有正项，因为该行各小标签只读整数。这里 $d+\lambda<S<p$。同时得 $Z_{p+d+\lambda}\le1-z$。同样 $Z_{\lambda-r}=0$，否则在 $p+\lambda$ 与 $B_{p+\lambda}=h$ 冲突。

## 平移的交换读数

在 $3p+j<4p$ 用交换范数展开到三阶。写 $K=C-UZ$，其 p 以前全零，$K_{p+x}=(PZ)_x$ 对 $0\le x\le j$ 成立。于是
$$
 \widehat C_{3p+j}-C_{3p+j}
 =-W_A-(K_{p+j}-K_{p+j-b})-(P^3Z)_j+(Q^3 Z)_{j-3r}.
$$
此处 $Q=1+X^d+X^S$，用的仍是短端 Z。分母的非恒定项在 K 的这一段没有进入，因为 $j<S<u$。$P^3,Q^3$ 两项只读 $C$ 在 u 以前的部分。第一对 K 读数是 $1,Z_{\lambda-b}$，因为 $Z_{d+\lambda}=0$。两个三次读数依次为 $3,Z_{2\lambda}$，因为 $Z_j=Z_{\lambda-r}=0$ 且 $j-3r=2\lambda<2d$。因此
$$
 W_A\le-3+z,\qquad L_{A-b}\le (RZ)_{A-b}\le 2-z,\qquad L_A\le-1 .
$$
对于第二式，请注意 $A-b=2u+\nu+2d$ 未必小于 $2u+S$。真正用的是对任何正单位 t 有 $A-b-t<p$ 且 $A-b-t<u+2S<3u$，故可用[三倍位置](third.md)。同理 $A-t<p$ 且 $A-t<u+2S<3u$。再减一个正单位后下标小于 $2S<2u$。因此 $0\le L_{A-t}\le(RZ)_{A-t}$。

## 直接命中与二次修正

由 $(UZ)_A=0$ 得
$$
 (EZ)_N+(EZ)_{N-S} \ \ge\ 1+ Z_N+Z_{N-S}.
$$
同格互斥给出 $Z_N=Z_{N-S}=0$。取 $L_{A-t}>0$ 的一项，$Z_{N-t}$ 或 $Z_{N-S-t}$ 为 1。由 $N-t-s\le\nu<S$，
$$
     L_{N-t}=(RZ)_{N-t}-(EZ)_{N-t}\ge0.
$$
若 $Z_{N-2S}=0$，则 $(RZ)_N=0$。由 $N<p,\ N<3u$ 得 $L_N\ge0$，故每个 $L_{N-t}=0$。所取的 t 只能有 $Z_{N-S-t}=1$，且必存在正单位 s 使 $\xi=N-t-s\in[0,\nu]$ 且 $Z_\xi=1$。因为 $L_{A-t}>0$ 而 $(RZ)_{A-t}\le1$，$UL$ 在 $A-t$ 的 s 项必须为零，即 $L_{S+\xi}=0$。若 $S+\xi<u$，此处至少为 1，故
$$
                u-S\le\xi\le\nu<S,\qquad u<2S .
$$

在 $2S$ 前只能有一个正单位 u，因[第一段](packing.md)迫使这类单位都从距离 S 取 Z。若 t 或 s 大于 u，则 $\nu=\xi+(t-u)+(s-u)\ge(u-S)+(2S-u)=S$，矛盾。因此 $s=t=u$，特别
$$
      Z_{N-S-u}=1,\qquad Z_{N-3S}=1.
$$
后者由 $L_{N-S}\ge0$、$L_{N-S-u}\ge1$ 与 $UL=RZ$ 得到，此处 $N-S-u=u+\nu-S<u$，故无修正。于是只须处理直接命中 $Z_{N-2S}=1$ 及这个二次修正分支，两者在[下一页](finish.md)均排除。
