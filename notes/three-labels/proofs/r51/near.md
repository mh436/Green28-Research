# 排除整个 $u<4b$ 区间

R47 的[近段结论](../../../cubic-ratio/proofs/r47/ii-next.md)在 $u<4b$ 时给出
$$
 u=3b+x,\quad v=4b+y,\quad w=u+b+z,\qquad
             0<2z\le y<x<b,
$$
以及长端的 **三个** 单位
$$
                         Z_{y-2z}=Z_{y-z}=Z_y=1.                           \tag{5}
$$
这里 $Z=Z_-$，$z>2d$ 的更强性质本页不用。w 是真实的第三个额外单位。由[间距定理](spacing.md)，半开区间 $[u,2u-b)$ 只有 $u,v,w$，$2u-b=5b+2x$。

取 $i=y-z$。考察 $q+b+i+s$ 行，对 $s=u,v,w$ 分别都有 $U_s c_{b+i}=a$，剩余 h。由于
$$
        b+i+u < b+i+v < b+i+w=5b+x+y<5b+2x=2u-b<q,
$$
三处小标签只读整数，不能再有贡献。其它单位 $t\ge 2u-b$ 只读 q 以前的整数，也都没有贡献。单位 0 和 b 读零，因为 $Z_i=1,\ i<b$，[长端两条满差](../../../cubic-ratio/proofs/r47/next.md)对所有额外单位 s 给 $c_{s+i}=c_{s+b+i}=0$。

于是三行只能互补。可是
$$
       c_{b+i+u-w}=c_{y-2z}=h,\qquad
       c_{b+i+w-u}=c_{2b+y}=h
$$
均由 (5) 和[早段三项](../../../cubic-ratio/proofs/r47/chain.md)得到。因此 u 行与 w 行已经分别用满 w 列与 u 列。列容量同样是 h，因为把 $s,t$ 换成 $D-t,D-s$ 保持 $c_{b+i+s-t}$。v 行只能用对角线，缺 h，矛盾。

故 $\boxed{u\ge 4b}$。这里没有固定任何整数规模。允许 $y=2z$，此时第一个 h 正是 $c_0$。
