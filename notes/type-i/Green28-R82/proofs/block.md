# R82 · 延伸长端三行阻断

## 1　符号及结论

只在 [R81](../../Green28-R81/proofs/window.md) 的 $g=S,\ u=2S+x,\ x\ge2S$ 内使用。改用长端 $Z=Z^-$，$c_i=B^-_{Q+i}$，小标签为 $Q-d,Q,Q+e$。置
$$
 J=\frac Z{1+X^S},\quad G=(1+X^S+X^{2S})Z,\quad L=G/U,\quad
 W=(1-X^b)L,\quad E=U-1-X^S,\quad H_i=Z_i+J_{i-2S}.
$$
H 在本页只表示不含 E 的 L 读数。由 [R53 原式](../../../three-labels/proofs/r53/supplement/shift.md)，
$i+d<u$ 时 $c_i\in\{0,1,h,a\}, -[a]c_i=J_i+Z_{i+d}, |J_i|\le1$。
$J_i=1$ 强迫 $c_i=h,\ Z_{i+d}=0$。在 $0\le n<p$，若 $2p+n$ 非空，则 $W_n\le0$。各多项式负下标补零，但 $c_{-d}=h$。

**新阻断。** 对 $t\ge0,\ s=t+2S<u+d$，有
$$
          J_t=1,\ Z_{t+S+d}=1\quad\Longrightarrow\quad (EZ)_s=1.    \tag{B}
$$
原来的严格界在 $s<u$ 给矛盾。本式在 $[u,u+d)$ 指定了唯一的补偿位置。特别允许 d 大于 b，所以下一位 $s-b$ 可能仍在越界段。

## 2　追踪多出来的两处修正

反设取最小的违反者 t，记 $z=t+S+d=s-e<u$。对 $i<u+d$，因为 E 只读 $i-w<d$ 的低位，直接除以 $1+X^S$ 得
$$
                  L_i=H_i-(EZ)_i.                               \tag{1}
$$
在 $Q+z$ 轻槽 Q 读 1，普通槽合计 h。若 0 或 S 正，则 $2Q+S+t=2p+s$ 的 $Q-d$ 或 $Q+e$ 读正数。若二者皆零，必有 $w\ge u$ 读 $B^-_{q+s-b-w}$ 非整数。此时 $0\le s-b-w<d$ 且 $Z_{s-b-w}=1$。因 $i=s-b-w<d$，在 $B^-_{2q+i}$ 的二次坐标为 $Z_i=1$，故 $2p+s$ 的 w 槽为正。这最后一项不能忽略。于是
$$
 1\le L_s\le L_{s-b}=J_{t-b}-(EZ)_{s-b}\le1 ,
$$
用 $Z_{s-b}=0$（距 z 为 d）及反设 $(EZ)_s=0$。得到
$$
       J_{t-b}=1,\quad (EZ)_{s-b}=0,\quad c_{t-b}=h .
$$
于是 $Z_{t-b+d}=0$。$Z_{t+2d}=0$ 因距 z 为 e，故 $J_{t+2d}=-1$。在 $t-b$ 使用极小性，其检验位置恰是 $s-b$，得 $Z_{t+3d}=0$，所以 $c_{t+2d}=a$。这里 $t+3d<u$，即使 $s-b\ge u$ 也成立。

## 3　余下两行在原范围内

$2Q+t+d$ 在 $Q+e$ 读 $c_{t-b}=h$，从而
$$
       0\le1+J_{t-e}=L_z\le L_{t+3d}=J_{t+3d}.
$$
若右边为 1，利用 $Z_{t+3d}=0$ 得 $J_{t-b+d}=-1$。此处 $c_{t-b+d}=a$，因该位的前驱 $J_{t-b+d-S}=1$，阻断检验位置 $t-b+d+S=z-b<u$。故 $2Q+t+2d$ 的三小项依次读 $a,h,a$，质量 $a(2a+h)>1$。于是右边为零，$J_{t-e}=-1$，同理由严格阻断得 $c_{t-e}=a$。又 $Z_{t+d}=0$，所以 $J_{t+d}=1$，$J_{t-b+d}=0$。

在 $2Q+t-e$ 行 Q 读 a。若 $Z_{t-b}=0$，有 $J_{t-2e}=-1,\ c_{t-2e}=a$，三个小槽又读 $a,h,a$。故 $Z_{t-b}=1$，由 e 禁距 $Z_{t-b+d-S}=0$。但 $2Q+t-e=2p+t+d$，于是
$$
     1\le L_{t+d}\le L_{t-b+d}=J_{t-b+d}+Z_{t-b+d-S}=0 .
$$
矛盾。所有负的 J 读为 a 前均验证了相应阻断的范围。
