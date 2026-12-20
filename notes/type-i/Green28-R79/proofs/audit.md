# R79 · 两端距离与递推的全部初值

用 [R75 的实际分解](../../Green28-R75/proofs/transfer.md)。$b=2r,\ e=b+d,\ S=e+d,\ q=p+r,\ Q=q+d,\ h=1-a,\ a^3+a=1$。取第一枚前四个单位 $0,S,u=2S+x,v$。用 [R77](../../Green28-R77/proofs/contact-check.md) 的 $x>e,\ x\ne S,\ v\ge4S,\ p\ge4S+2x+S/2$。长端写 $c_i=B^-_{Q+i},Z_i=[B^-_i=1]$，轻槽为 $Q-d,Q,Q+e$。$J=Z/(1+X^S)$。以下所有用到的长端 $Q+j$ 行都有 $j+d<q$，所以轻槽只读整数。一个简单上界是 $j+d\le u+2S+e+2d<q$（此处 $x>S$）。$c_i$ 仅在 $i<-d$ 保证是整数，不把所有负 i 补成零。

## 1. 严格间距适用于任意 $x>S$

复核[审核侧的间距稿](../../Green28-R80/inputs/current/gap.md)。R53 的[原始长端式](../../../three-labels/proofs/r53/supplement/shift.md)给
$$
 c_0=c_{2S}=c_{S+d}=h,\quad c_S=a,\quad c_d=0,\quad c_u=c_{u+S}=0 .
$$
在 $Q+u+S$ 行，u 已给 a。若 $v>u+S$，每个更晚单位 $s>u$ 读 $B^-_{q+i}$，其中 $i=u+S+d-s<d$。只能有一个 s 读 h，且 $0\le i<d,\ Z_i=1$。三行阻断给 $c_i=h,c_{S+i}=a$。在 $Q+D+i$ 反射 D 和 D−S 已满，故 $c_{s+i}=c_{u+S+d}=0$。

在 $Q+u+d$ 行，u 给 0，S 读数四值，所有晚于 u 的单位只读整数。故 $c_{u+d}$ 四值。回到 $Q+u+S+d$，u 和 s 均给 h，0 为零，别的晚单位相对 q 的下标小于 $2d<S$，只可能是整数或 h。S 为四值。由于 $2h<1<2h+a,\ 3h<1<4h$，绝无补法。前面选择的 s 不必是 v。

若 $v=u+S$，这一次改用短端 $Z^+$ 及对应的 $G^+,L^+,W^+$。$v,u,u-S$ 均为单位差，$G_v^+=0$。有 $L^+_S=L^+_{S-b}=0$，后者用短端 $Z^+_{2d}=0$。由 $UL^+=G^+$，
$$
 L^+_v+L^+_u=-1,\qquad L^+_{v-b}+L^+_{u-b}=G^+_{v-b}\ge0.
$$
两行在实际 $2p+v,2p+u$ 都读 $B^+_{2p}>0$，须有 $W^+_v,W^+_u\ge0$，矛盾。故 $0<v-u<S$。此处没有使用 B 自反。

## 2. 取 $x=S+w,\ 0<w<e$

写 $v=4S+t,\ z=w-t=S-(v-u)>0,\ H=e-w>0$。R77 给 $t>0$，v 后所有单位至少 $5S$。重核[审核侧的平移](../../Green28-R80/inputs/current/translate.md)。把
$$
 \mathcal K=\{k:0\le k<H,\ Z_k=1\}
$$
称为起点集。对任一 $k\in\mathcal K$，有
$$
 c_k=h,\quad c_{S+k}=a,\quad c_{2S+k}=h,\quad
 c_{s+k}=c_{s+S+k}=0\quad (s>S\text{ 为单位}).
$$
前两项由 $k<S,\ k+2S<u,\ J_k=1$ 及三行阻断。第三项用 $2S+k+d<u$，最后两项在两条反射行读满。故 $Q+u+S+k$ 行 v 槽必须给 h，晚于 v 的单位相对 q 下标至多 $w+k-e<0$。因此
$$
 Z_{k+z}+Z_{k+z+d}=1.
$$

若第二项为 1，取最小这样的 k。则 $Z_{k-b}=0$，否则较小起点的第一项与 $Z_{k+z+d}$ 距 e。$2Q+S+k=2p+2S+k$ 已由 Q 读到 a，所以
$$
 1\le L_{2S+k}\le L_{2S+k-b}=Z_{S+2d+k}+Z_{k-b}.
$$
得 $Z_{S+2d+k}=1$。在 $Q+k+d$，0 槽读数为整数，因为 $Z_{k+2d},Z_{k+d},Z_{k-b}$ 均零，S 的前格相对 q 为 $k-b<d$，即使非负也只读整数。再在 $Q+S+k+d$ 用 q 槽标记，得 $c_{k+d}=0,c_{S+k+d}=h$。

在 $Q+u+k+d$ 行，S 的本格要分两层。先前格 $c_{x+k+d}$ 属四值，因 $x+k+2d<u$。继而 $c_{S+x+k+d}$ 仍属四值，因确定它时 u 相对 q 只读 $k-b$，其余更晚的也为整数。原行 v 相对 q 读 $k+z-b<d$，由距 e 已禁，故 0 槽 $c_{u+k+d}$ 也是四值。最后 $Q+u+S+k+d$ 行，v 和 u 各给 h，0 由反射已空（用 $k+z+d<S$ 的标记），S 四值，晚于 v 的只读整数或 h。再得矛盾。因此
$$
                        Z_{k+z}=1\qquad(k\in\mathcal K).
$$

## 3. 从每个起点启动负值传播

在 $Q+u+S+k$ 除 u 和 v 外均无贡献，故 $Z_{u+k+d}=0$。$U_v Z_{k+z}$ 在 $u+S+k$ 占满，给 $Z_{u+S+k}=Z_{u+k}=0$。在 $Q+u+k$ 行，u 读 h，v 相对 q 只读 $k+z-e<0$，故
$$
 c_{S+x+k}+aZ_{S+x+k+d}=a.
$$
读 $Q+S+x+k$ 时，u 相对 q 只读 $k-e<0$。上式已经在该行贡献 a，其余只可能由 S 槽补 h。故 $c_{x+k}=h,\ Z_{x+k+d}=0,\ J_{x+k}=1$。最后一步比较一次坐标，用 $x+k+d<u$。因 $x+k<2S$，有 $Z_{x+k}=1,Z_{S+x+k}=0$。

因此 $G_{u+S+k}=0,\ (EZ)_{u+S+k}=1$。又 $k<v-u$，所以 $(EZ)_{u+k}=1$。代入[完整两行](ladder.md)的 (2)，得到 $L_{u+k}=0,\ L_{u+S+k}=-1$。递推可从每个 k 启动。
