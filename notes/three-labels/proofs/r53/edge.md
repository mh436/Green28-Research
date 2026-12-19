# 短端读数与强迫等号

参见[输入](setup.md)。取 $U_S=0$，$E=U-1$，除注明外只用短端 $Z=Z_+$。令
$$
 i=p+e,\quad n=p-d=i-S,\quad m=p-e=n-b,\quad y=Z_{d-r},\quad
 \eta=n-2u,\quad h=1-a .
$$
从本页到[收尾](finish.md)一律反设
$$
                     \eta<\min(e,u-S).                         \tag{H}
$$
允许 $\eta$ 为负。由 R46、R47 有 $W_i\le-3+y,\ Z_i=(EZ)_i=0,\ n\ge u$。

**两处空位。** $B_{p},B_{p+e},B_{p+S}$ 都是 h，因为 $S<u$。在 $2p+S$ 行，$p,p+S$ 均读 h，所以 $p+e$ 不可读单位，否则 $a(1+2h)>1$。同理 $2p+e$ 行也有两份 h。故
$$
                             Z_{p+d}=Z_n=0.
$$

**关键正项。** $i=n+S<3u$ 且 $i-b=p+d$。对 $j=i,i-b$ 及正单位 t，$j-t<2u$。据[第一段](packing.md)，$0\le L_{j-t}\le(RZ)_{j-t}$。因此
$$
 L_{p+d}\le Z_m+Z_{m-S}\le1,\qquad L_i\le-2+y .
$$
由 $UL=RZ$ 及 $(UZ)_i=0$，
$$
       1+Z_n+Z_{n-S}\le\sum_{t>0,\,U_t=1}L_{i-t}
                  \le (EZ)_n+(EZ)_{n-S}.
$$
同格 $Z,EZ$ 互斥，故 $Z_n=Z_{n-S}=0$。任何正项 $L_{i-t}$ 都为 1，且 $Z_{n-t},Z_{n-S-t}$ 中恰有一位为 1。因为 $i-t<2u$，展开一次就给 $(ERZ)_{i-t}=0$，特别 $(EZ)_{n-t}=0$。又 $n-t-s\le\eta<e<S$ 对所有正单位 s 成立，故
$$
            L_{n-t}=(RZ)_{n-t}\ge1,\qquad
        [a^2]B_{2p+n-t}=(P^2Z)_{n-t}>0.
$$
第二式的分母修正只可能读 $(EZ)_{n-t}$，已为零。该正项下标 $n-t$ 非负且小于 p。

**所有等号。** $L_n\ge0$ 由[三倍位置](third.md)得，$(RZ)_n=Z_{n-2S}\le1$。故上面的正项恰有一个，$Z_{n-2S}=1,L_n=0,L_i=-1$。由于 $C_{2p+n}>0$，$W_n\ge0$，即 $L_m=0$。再代回 $W_i$ 得
$$
 \boxed{\ y=1,\qquad L_{p+d}=Z_m+Z_{m-S}=1,\qquad L_m=0.\ }       \tag{1}
$$
特别对每个正单位 t 都有 $L_{p+d-t}=0$。还要用到 $L_m=0$ 使 $(ERZ)_m\ge1$，这是由 $(RZ)_m\ge1$ 及各 $L_{m-t}\le(RZ)_{m-t}$ 得到。$m$ 本身可能达到 $2u$，没有在 m 处直接舍弃 $E^2$。
