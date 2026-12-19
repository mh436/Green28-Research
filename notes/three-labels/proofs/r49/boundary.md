# 当第五张表之后仍有 K 边

本页只讨论[式 (10)](shift.md)，即严格在 $\theta<b+2d$ 中。审核方独立核对了阻断项的定位。下面保留全部展开，并用两个额外的单位碰撞严格排除 $u=4b$ 和 $s=l$。

设 $t=\theta-b,\ l=v-u,\ s=t-l-d,\ j=2b+s$。由前文得
$$
 0\le s<d-l,\quad \{x,y\}=\{u,v\},\quad
 q=x+y+e+s,\quad Z_j=Z_{y+s}=Z_z=Z_\eta=1,\quad
 z=b+s+x-y,\quad\eta=e+s+y-x .
$$
$u<4b$ 时 $v\ge4b+4d+2$，与 $l<d$ 冲突，故 $u\ge4b$。

## 1. 阻断必需一个单位

$Z_{y+s}=1$ 与 $U_y=1$ 使 $Z_s=0$，故 $s>0$。由 $Z_j=1$ 有 $Z_{j-b}=Z_{j-e}=Z_{j-d}=0$，$c_{b+s}$ 为整数。$q+j$ 行读到 a，只能有 $c_j=h$。

若 $c_{j+b}=a$，满差使 $c_{y+j}=0$。在 $q+T_x+b-d=q+y+j$ 行 $U_y,U_x$ 读 $c_j=h,c_{b+\eta-d}=h$，$U_b$ 所读 $c_{T_x-d}$ 仍为四值。核对上一行时，只需把前文中 $U_y$ 的取值改用刚证的 $c_{b+s}$ 为整数，其他步骤完全适用。故两份 h 无法补满。由此 $c_{j+b}\ne a$。在 $q+j+b$ 行中 $j+b<u$，$U_b$ 读 h，$Z_{j+b}=Z_{j-d}=0$，必有
$$
              Z_{j+b-d}=1,\qquad c_{j+b}=0,\qquad Z_{j+\delta}=0.
$$

若 $Z_{j-g}=1$，因 $0\le j-g<b$，旧递推给出 $Z_{j-4d}=1$，故 $Z_{j-3d}=0$。但 $k=j+b-d<3b$，有
$$
 W_k= Z_k+Z_{j-e}-Z_{j-3d}=1.
$$
这要求 $C_{2p+k}=0$，而其中 $q+e$ 读到 $c_{j-g}=h$。故 $Z_{j-g}=0$。这还给出 $W_j=Z_j+Z_s-Z_{j-g}=1$，即 $C_{2q+b+s}=0$。

## 2. 必须保留的修正项

令 $N=2b+j=4b+s$。$N<p$，因为 $p=q-r>2u-r$。长端的二次坐标和 W 采用[延长引理](extension.md)的记号，$A_0=1+X^b$，此处大写 X 作形式变量，$E=U-A_0$。因 $j<u$，有
$$
 Y_j=Z_j-2Z_{j-b}+3Z_s+2Z_{j-d}-2Z_{j-e}+Z_{j-2d}=1+Z_{j-2d}>0.
$$
$U_b$ 读到 $B_{2q+j}>0$，故真实行 $2q+b+j=2p+N$ 已占，$W_N\le0$。设 $W^0=(1-X^g)(1+X^b+X^{2b})Z/A_0$，则
$$
 W^0_N= Z_N+Z_j-Z_{j-b}+Z_s-Z_{j+\delta}-Z_{j-g}=Z_N+1 .
$$
负项中再下一项下标是 $s-2d<0$。*$W^0_N$ 本身无符号约束。* 用 $W^0=W+EW/A_0$，$w\in\operatorname{supp} E$ 且 $w\le N$ 时 $0\le N-w\le s<d$，得到
$$
             0\ge W_N=Z_N+1-\sum_{w\in\operatorname{supp} E,\,w\le N} Z_{N-w}.
$$
$UZ$ 二值，迫使 $Z_N=0$ 且和恰为 1。因此 $u\le4b+s$，$v\le4b+s+l<4b+d$，给出 1 的 w 必在 $\{u,v\}$。

## 3. 两处严格边界

* 若 $u=4b$，由 $Z_N=0,\ Z_{y+s}=1$ 知 $y=v$。因 $Z_s=0$，只能 $w=v$，从而 $Z_{s-l}=1$，特别 $s\ge l$。但 $z=b+s-l$，$Z_z=1$，两单位相距 b，矛盾。
* 若 $s=l$，当 $y=u$ 时 $Z_{y+s}=Z_v=1$ 与 $U_v Z_0$ 相撞。当 $y=v$ 时 $z=b$，与 $U_b Z_0$ 相撞。

所以在 $\theta<b+2d$ 内，全部条件同时成立
$$
 \boxed{\quad t=d+l+s,\quad s,l\ge1,\quad s\ne l,\quad
 l+s<d,\quad 4b<u\le4b+s,\quad v<4b+d .\quad}                       \tag{11}
$$
特别 $d\ge4$，$s+l\ge3$。这些条件不用于 $\theta=b+2d$ 或以上。

## 4. 不依赖分支的下界

在窄段之外已有 $q\ge 2u+b+2d$。在窄段内，$q=2u+b+d+l+s$，其中 $l+s\ge\max(3,l+1)$。故全范围
$$
 \boxed{q\ge 2u+b+\min\{2d,\ d+\max(3,l+1)\}.}
$$
令 $m_0=\min(2r,4d+3)$。在窄段之外用 $u\ge3b+m_0$，在窄段内另用 $u\ge4b+1$，得到只含 r、d 的推论
$$
 \boxed{p\ge\min\{13r+2m_0+2d,\quad 17r+d+5\}.}
$$
$d\le3$ 时窄段为空，可直接使用第一项。例子和脚本只核对式子，不声称必要条件可以反推实际分解。
