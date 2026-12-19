# 入口、记号和所用的旧引理

本论证接在 [R43–R47 的分类](../../../cubic-ratio/proofs/guide.md) 之后。只考察该文 **II 型**，不用有界次数或每和表示数的计算。这里集中给出从历史工作引入的条件，方便只审 R52 增量。变量都指实际整数位置。

## 真实的两端

第一枚骰子有两种正概率，小概率恰出现三次，二者之比 $a$ 满足 $0<a<1,\ a^3+a=1$。假设独立相加后在其支撑上均匀。平移两枚的最小位置到零，分别除以最大权重。两个端点和只有一个表示，端点若不是最大权重，任换到更大权重就超过任一非空行总量。因此两端均为 1，乘积为二值多项式。首一非负实多项式分解可以先剥去两个最低幂，各自的首项系数为 1，两常数的乘积为 1，且各系数不大于 1，也进入这一归一化。下文不对第二因子施加有理性或对称性。

取 II 型的 $q=p+r,\ b=2r,\ 0<d<r,\ e=b+d,\ g=b+2d,\ \delta=b-2d,\ D=2q+r+d$。在长端读
$$
 C=(U+aX^q Q)B,\qquad Q=1+X^d+X^e,\qquad X^DU(X^{-1})=U .
$$
$U$ 标示第一因子的大权重位置，称为单位，写 $\mathcal U=\operatorname{supp}U$。另一端三处小标签为 $p,p+b,p+e$，第二因子也要一起反读。**R52 所有 $B,Z,c$ 均在长端。** $Z_i$ 指示 $B_i=1$。$c_i=B_{q+i}$，负 i 时 c 是整数，可能是 1。多项式系数本身越界读零。$h=1-a$，因 $2/3<a<3/4$，有 $2h<a<3h$ 及 $a(1+a)>1$。三次多项式无有理根，$1,a,a^2$ 有理线性无关。

同一真实行出现单位乘单位时，其余正项全部排除。故 Z 的两个位置不能相差任何两个不同 U 单位的距离。也禁距 $b,d,e$，因为两份 a 已超过 1。每次列容量只用 $U_{D-s}=U_s$，例如 $c_{\lambda+s-t}$ 同时等于 $c_{\lambda+(D-t)-(D-s)}$，固定列 t 可读 $q+\lambda+D-t$ 行。

## 位置和接触

* [R47 的次数限制](../../../cubic-ratio/proofs/r47/second.md)、[R51 近段](../r51/near.md)、[三循环](../r51/triangle.md)和[延长空档](../r51/shifts.md)给 $u\ge4b,\ q>2u$，且 $\mathcal U$ 在 $[0,u+v-b)$ 恰有 $0,b,u,v,w$。其中 $v=u+l,\ w=u+b+\gamma,\ 0<\gamma<l<b,\ \gamma\le b-l$，$Z_\gamma=1$，$Z_{u-2b}+Z_{v-2b}=1$，$c_{v-4b-\gamma}=h$。特别 $u+b<p$。
* [R47 首段](../../../cubic-ratio/proofs/r47/pair.md)和[间距](../../../cubic-ratio/proofs/r47/gap.md)给 $Z_l=Z_{l-d}=0,\ Z_{b-l}=1$。[第二段](../../../cubic-ratio/proofs/r47/next.md)给 $Z_{w-2b-d}=1$。[早期递推](../../../cubic-ratio/proofs/ratios.md)给 $Z_i=1,\ 0\le i<g\Rightarrow Z_{i+\delta}=1$。
* 记 $J=Z/(1+X^b)$，$E=U-1-X^b$。由 [R50 平移](../r50/all-contacts.md)，在 $u\le s<u+b$ 且 $(EZ)_s=1$ 时有 $J_{s-2b}=1$。上界严格，未套用到 $s=u+b$。

## 三个系数工具

1. 由 [R47](../../../cubic-ratio/proofs/r47/ii-pairs.md)，q 以前 $B_i=Z_i$。对 $0\le j<u$，$q+j$ 行除 0、b 两个单位外，其它单位只读整数，小标签也只读整数。递推给
$$
 c_j\in\{0,h,a,1\},\qquad -[a]c_j=J_j+Z_{j-d},\qquad |J_j|\le1 .
$$
其中 $[a]$ 指一次坐标。$J_j=1$ 强制 $c_j=h$，$c_j=a$ 强制 $J_j=-1$。$j<2b$ 时 $J_j=Z_j-Z_{j-b}$。若 $Z_{j-b}=1$ 则 [R49 的满差](../r49/extension.md) 给 $c_j=a$。故 $c_j=h$ 当且仅当 $Z_j+Z_{j-d}=1$，$c_j=a$ 当且仅当 $Z_{j-b}=1$。对 $0\le i<2b,\ Z_i=1$，同一引理给 $c_i=h,c_{i+b}=a$，再读 $q+i+2b$ 得 $c_{i+2b}=h$，因为 $i+2b<u$。
2. 由[反读范数](../../../cubic-ratio/proofs/r47/input.md)，令
$$
 \mathcal G=(1+X^b+X^{2b})J,\qquad
 W=(1-X^g)(1+X^b+X^{2b})Z/U .
$$
则 $\mathcal G_i=Z_i+J_{i-2b}=J_i+Z_{i-b}$。对 $0\le i<p$，$C_{2p+i}+W_i$ 为二值，故 $|W_i|\le1$，且 $C_{2p+i}>0$ 时 $W_i\le0$。只有在 $i<u$ 才直接替换 $W_i=\mathcal G_i-\mathcal G_{i-g}$。大于等于 u 的行使用
$$
 (1+E/(1+X^b))W=(1-X^g)\mathcal G .
$$
非负性只施加在真实乘积。
3. [R51 阻断](../r51/propagation.md)给 $j+2b<u,\ J_j=1\Rightarrow Z_{j+b-d}=0$。故 $k+b<u$ 时 $J_k=-1\Rightarrow c_k=a$。另有[第一段边界](../r51/controls.md)，当 $u\le s<u+b,\ J_{s-2b}=Z_{s-e}=1$ 时有 $J_{s-2b-g}=0$。末证只用 $s=w-b$，该处校正 $(EZ)_s=1$ 必须保留。

向后读 [first.md](first.md) 至 [close.md](close.md) 时，$F(i),G(i)$ 指三循环方向，$\mathcal G$ 始终指本页的级数。$M,N$ 均略去对角，格子 $(s,t)$ 对应单位 t 在以 s 标出的行里供给的权重。$A=u-4b,\ B_0=v-4b$ 仅在后半部分作位置变量。
