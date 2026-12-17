# 第一型总要有一个早期的额外大概率标签

设 $b=2r,\ S=2d+b,\ e=S-d,\ i=p+e,\ n=p-d,\ m=p-e$。取短端 $Z=Z_+$，$y=Z_{d-r}$，
$$
 H=(1-x^b)(1+x^S+x^{2S}),\qquad W=HZ/U.
$$
沿用 R46 的 $W_i\le -3+y,\ Z_{p+d}\le 1-y,\ (UZ)_i=0$。在 $j<p$ 有 $|W_j|\le 1$，等于 $-1$ 时 $C_{+,2p+j}=0$。第一型 U 在 $1,\ldots,S-1$ 无单位。令 $\epsilon=U_S$，$X=U-1-\epsilon x^S$，$u=\operatorname{ord}X$，空集取无穷。

## 统一定位

两种可能均有
$$
 \begin{array}{ll}
 \epsilon=0:& S<u\le p-d,\\
 \epsilon=1:& 2S<u\le p-d-S .
 \end{array}
$$
由 $UW=HZ$ 在 i 位取系数，
$$
 W_i+\epsilon W_n+(XW)_i =
    Z_n+Z_{n-S}-Z_{p+d}-Z_m-Z_{m-S}.                    \tag{1}
$$
若 $\epsilon=0$ 且 $u>n$，则 $(XW)_i=(XZ)_i-(XZ)_{p+d}\le0$，因为只读 S 前的 $W_j=Z_j-Z_{j-b}$。由于两处小概率标签相距 S，若 $Z_m=Z_{m-S}=1$，同一行会收到 $2a>1$。所以 $Z_m+Z_{m-S}\le1$，右边至少 $-2+y$，矛盾。

若 $\epsilon=1$，[接触推导](i-contact.md) 已给 $u>2S$ 且 $p\ge3S-d$。反设 $u>n-S$。此时 $(XW)_i$ 只读 $2S$ 前的 $W_j=Z_j-Z_{j-b}$，仍然非正。因 $W_n\le1$，(1) 两边必须同时为 $-2+y$，故
$$
 W_n=1,\quad Z_n=Z_{n-S}=0,\quad Z_m+Z_{m-S}=1 .
$$
后者由 $UZ$ 二值给出 $(XZ)_m=0$。因此 $(XW)_n=(XZ)_n-(XZ)_m\ge0$。再在 n 位取系数，
$$
 0\le1+W_{n-S}+(XW)_n
   = Z_{n-2S}-1-Z_{m-2S}\le0 .
$$
故 $W_{n-S}=-1,\ Z_{n-2S}=1$。前者使真实行 $2p+n-S$ 空，因而 $B_{+,p+n-S}=B_{+,p+n-2S}=0$，分别配小概率位置 $p,p+S$。在 $p+n-S$ 行，$0,S$ 两个单位均读零，X 只读 p 以前的整数，小概率项只读整数且 $p+S$ 读到 1。故本行是非负整数加上 a 的正整数倍，不可能二值。证毕。

因所有位置为整数，在 $\epsilon=1$ 时这还把下界提高到 **$p\ge3S+d+1$**。

## 另一个方向

现令 $\epsilon=1$，改用长端 $B=B_-, C=C_-, Z=Z_-$，$Q=1+x^d+x^S$，$c_j=B_{q+j}$。有
$$
 Z_{S+2d}=1,\quad c_{S+d}=a,\quad c_{S+2d}=1-a .
$$
事实上 $[a^2] B_{2q+2d}=[x^{2d}]Q^2 Z/U^2=Z_{2d}+1$，因为 $Z_d=0$ 且 $2d<S$。于是 $U_S$ 使 $C_{2p+2S}=C_{2q+2d}=1$。交换后二值性要求
$$
 0\ge [HZ/U]_{2S}=Z_{2S}+1-Z_{S+2d} .
$$
故 $Z_{S+2d}=1$，$Z_{2d}=Z_{S+d}=0$，用到不能相隔 S 或 d。第 $q+d$ 行给 $c_d=1-a$，第 $q+S+d$ 行给 $c_{S+d}=a$，第 $q+S+2d$ 行给 $c_{2d}=0,\ c_{S+2d}=1-a$。在这三行里 X 只读 q 以前的整数，因为 $S+2d<2S$。

第 $2q+S+2d$ 行小概率项贡献 $a(c_{S+2d}+c_{S+d}+c_{2d})=a$，所以 $B_{2q+2d}\le1-a$。另一方面 $C_{2p}=0$ 由交换差的首项 $+1$ 得到，故 $B_{q-b}=0$。读 $2q+2d$，可得
$$
 (UB)_{2q+2d}=1-a+a^2,\qquad
 \sum_{j\in\mathrm{supp}(X)}B_{2q+2d-j}\ge a^2.
$$
这里 $U_S$ 读 $B_{2q-b}=B_{2p}=0$。因此额外大概率标签不光必须存在，还需在指定位置配出至少 $a^2$ 的权重。
