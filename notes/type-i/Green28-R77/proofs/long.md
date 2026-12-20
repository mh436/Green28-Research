# R77 · 从一次接触到长端全部早标记

## 一　结论

取[实际 I 型](../../Green28-R75/proofs/transfer.md)，本页只处理第一正单位为 S、其后首单位 $u=2S+x$ 且 $x<S$ 的支路。用 [R62](../../Green28-R62/proofs/ladder.md)和[本轮接触引理](contact-check.md)，固定
$$
 e<x=S-\rho<S,\qquad v=4S+t,\quad 0<t<d-\rho,\qquad
 \ell=\rho+t,\quad A=d-\ell .
$$
0、S、u、v 是前四个单位，v 后的单位 $w\ge u+2S$。下文 **只用第二枚的反读** $B^-$，记 $Z_i=[B^-_i=1]$，$P_-=1+X^d+X^S,\ T=P_-Z,\ Q=q+d,\ c_j=B^-_{Q+j}$。定义
$$
             K=x-d=e-\rho,\qquad
             \mathcal D=\{s-u-S-d:\ s>v,\ U_s=1\}.
$$
每个 $\delta\in\mathcal D$ 满足 $\delta\ge e$。负位 Z 为零，但 $c_{-d}=h$。

对 **每个** $0\le k<x,\ Z_k=1$，有
$$
 \begin{split}
 &Z_{k+x}=1,\qquad Z_{k-\rho}=Z_{k-K}=Z_{k+x+d}=0, \tag{1}\\
 &(c_k,c_{S+k},c_{2S+k})=(h,a,h),\qquad c_{u+k}=c_{u+S+k}=0,\tag{2}\\
 &Z_{k+A}+Z_{k-\ell}+\sum_{\delta\in\mathcal D}Z_{k-\delta}=1.\tag{3}
 \end{split}
$$
审核侧 [contact 第四节](../inputs/current/contact.md)已给 (3) 在 $k<K$ 的两项式。本页把两项式推到 $k<e$，并把 $e\le k<x$ 的可能补项完整列出。最关键的是 (1)，在同一枚长端上使用，不能由短端前缀直接替换。

## 二　归纳补上第三格

由 [R53 长端三行阻断](../../../three-labels/proofs/r53/supplement/shift.md)知 $J=Z/(1+X^S)$，当 $i+d<u$ 时
$$
       c_i\in\{0,1,h,a\},\qquad -[a]c_i=J_i+Z_{i+d}.
$$
若 $J_k=1,k+2S<u$，有 $Z_{k+S+d}=0$。取本页 k，则 $J_k=1$，所以 $c_k=h,c_{S+k}=a$。后一个式子用了 $Z_{k+S}=0,\ J_{S+k}=-1$。下文各行的小标签均只读整数，因为
$u+S+x+d=3S+2x+d<q$，由 R62 的 $p\ge4S+2x+r+d$。

对 k 按自然顺序归纳 (1) 至 (3)。若 $Z_{k-K}=1$，则 $0\le k-K<k$，较早的 (1) 给 $Z_{k-K+x}=Z_{k+d}=1$，违反 d 禁距。于是 $Z_{k-K}=0$。在 $Q+2S+k$ 行，S 已给 a，u 读
$$
             B^-_{q+k-K},\qquad k-K<d .
$$
这格是整数。下标若在 q 前即得，否则其唯一可能的轻槽来源正是刚排除的 $Z_{k-K}$。v 及以后也只读整数。于是所有这些格和轻槽均不能贡献，0 槽必给 h。此处若仅把 $c_{k-x}$ 当成负下标的整数，会漏掉 $K\le k<x$ 的整段。

在 $Q+D+k$ 和 $Q+D+k+S$ 两行用 $D,D-S$ 两单位，均由 h 与 a 占满。因此对每个单位 $s>S$ 都有
$$
                   c_{s+k}=c_{s+S+k}=0 .
$$
这给 (2)。特别在 $Q+u+S+k$ 行，u 给 a，余量 h 小于 a，三个轻槽都读零，故 $Z_{u+d+k}=Z_{u+k}=0$。

## 三　把 x 平移传到下一步

先读 $Q+u-S+k$。0 槽是 $c_{S+x+k}$，S 槽是 $c_{x+k}$，后者满足四值表，因为 $x+k+d<u$。u 槽为 $B^-_{q+k-e}$。如 $k\ge e$，也有 $0\le k-e<d$，而 $Z_{k-e}=0$ 由 e 禁距，所以这一格是整数。更晚单位也只读整数。因此即使 $S+x+k+d\ge u$，这行仍只有 0 和 S 可能读非整数，$c_{S+x+k}$ 仍为四值。

在 $Q+u+k$ 行，u 给 h，0 槽为零，S 槽读上述四值。晚单位 s 的相对 q 下标是 $d+k-(s-u)<d$，故只能为整数或读 h。轻槽只余 $Z_{S+x+k+d}$。a 不能由若干个 h 拼成，$a/h$ 无理。因此所有晚单位都读零，且
$$
                  c_{S+x+k}+aZ_{S+x+k+d}=a .
$$
回到上一行 $Q+u-S+k$，0 槽和 q 轻槽恰好就是这两个加数。剩余 h 只能由 S 给，另两个小槽为零。得 $c_{x+k}=h,\ Z_{x+k+d}=0$，故 $J_{x+k}=1$。因 $x+k<2S$，有
$1=Z_{x+k}-Z_{k-\rho}$。这证明 (1) 并完成归纳所需的递推。

## 四　精确列出越界补项

读 $Q+u+S+k$。0、S 槽已排空，u 槽给 a。某一晚单位 $s>u$ 读 $B^-_{q+i_s}$，其中 $i_s=d+k+S-(s-u)$。有 $i_s\le k+A<S+d<u$。在 $q+i_s$ 行 S 槽读 $B^-_{q+i_s-S}$，正是上一节 $Q+u+k$ 行中 **同一个 s** 读过的零。更晚单位在 $q+i_s$ 只读整数。于是只要 $i_s\ge0$，该格贡献 h 当且仅当 $T_{i_s}=1$，否则只能给零，因为本行总余量为 h。负数 $i_s$ 也只能给零。

当 $s=v$ 时 $i_s=k+A$。若 $k+A\ge S$，则 $k+A-S<d$，故上段的零位也排除了 $Z_{k+A-S}$。因而 $T_{k+A}=Z_{k+A}+Z_{k-\ell}$。其余 s 满足 $i_s=k-\delta<d$，贡献仅由 $Z_{k-\delta}$ 控制。这就得到 (3)。当 $k=e$ 且恰有 $s=u+2S$，额外项读 $Z_0$。保留这个端点只说明等式的精度，没有声称这组位置能实现。
