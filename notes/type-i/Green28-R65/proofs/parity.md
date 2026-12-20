# 较强的参数定理

沿[第二段](double.md)，$n=\lceil 2u/b\rceil=\lceil u/r\rceil$，则
$$
 \boxed{\quad x\ge 6n+1,\qquad x\ge19,\qquad r\ge19,\qquad
        \operatorname{lcm}(b,x)\ge(n+1)b\ge2u+b .\quad}
$$

由 $0,\ldots,(n-1)b<2u$ 及链首传递，$0,b,\ldots,nb$ 共 $n+1$ 处都是链首。$nb<2u+b<3u$，它们因而模 x 互异。特别 $x/\gcd(x,b)>n$，给出公倍数结论。

先取 $kb+c$ 的 $n$ 行，$0\le k<n,\ c\in\mathcal T$，其中 $\mathcal T=\{0,r,r+d,e,S,S+r\}$。若 $k<n-1$，则 $kb<2u-b$，$kb+S+r<3u$；最后一行的前五格仍低于 $3u$。去掉最后一行的第六格，加入 $nb+0$，得恰 $6n$ 格，其和都小于 $3u$。[六类禁位](packing.md)及沿 x 前推的论证使它们模 x 两两不同。没有对被去掉的格使用任何传递或禁距。

故 $x\ge6n$。若相等，则恰铺满偶数模 x 的所有余数，奇数格必须有 $3n$ 个。若 r 为奇数，则每个完整行有三奇三偶，因为 $S$ 为偶数，$r+d$ 和 $e$ 奇偶相反。去掉的 $S+r$ 项为奇，补入的 $nb$ 为偶，少一奇。若 r 偶，每行至多两奇，也不够。故 $x\ge6n+1$。

$u=S+x>3x$ 且 $u>2r$，给 $n\ge3$ 及 $x>18x/r$，证明其余二式。还可直接读出
$$
               (r-6)x\ge 13r+12d .
$$
这限定了完整的参数族，既不截断 r、d、x，也不把它们约成互素数代替原题。
