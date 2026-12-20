# 合并成跨度界

**定理。** 对实际 I 型，
$$
\begin{array}{ll}
 U_S=0,\quad x<S/2:&p\ge 4S+2x+\min(x,r),\\
 U_S=0,\quad x>S/2:&p\ge 3S+2x,\\
 U_S=1:&p\ge 4S+r+14+\min(d,7).
\end{array}
$$
故 $p\ge4S+2$，$D=2p+r+S\ge9S+r+4$。$x=S/2$ 由 $x\nmid(r+d)$ 排除。第二行是 R56，末行取自公开 r54/supplement/six 和已有长端界，故只证第一行。

## 强制前两处单位

反设 $x<S/2,\ p<4S+2x+\min(x,r)$。由 R56，$p\ge 2u+S$，有 $2u+b<p$。若 $x\ge2d$，则 $r>d$，所以起点 0 只能取低位或高位无补偿。由公开 r54/count，分别有 $p\ge6u+1-S$ 或 $p\ge5u-S-d=4S+5x-d$，均矛盾。故 $x<2d$。

若 0 或 x 的选择为低位，则 [R56](../../Green28-R56/proofs/low.md) 的首次低位代价给 $p\ge6u+1-S-x$，也矛盾。现可用 [R57 第二项证明](../../Green28-R57/proofs/high.md) 的末两段，因 $x<2d,\ 2x<S,\ 2u+b<\min(3u,p)$，以及 $u<2S$、$p\ge2u+S$ 给出所需的第二单位间距。得 $U_{2u}=1$。

## 两行相合

由 $p<3u+S<4u$ 和[四倍引理](four.md)，L 在 p 前非负，U 在 p 前只有 $0,u,2u$。所以公开计数的 $T=p$，$d>r$。现在用 [R57 两行证明](../../Green28-R57/proofs/paired.md) 的入口和末步，重核改变的截断。

仍取 $A=p+e$ 与 $p+S-r$，$N=A-S$，$y=N-3u$，两组都满足
$$
                   y+x\le p-r-3u+x<S .
$$
故式 (8) 逐字同样成立，$A-b-s<p$ 对正单位 s 成立。此时 $E=U-1-X^u-X^{2u}$ 从 p 或以后才出现。任意 $E_t=1$ 对 $L_A$ 的修正只读 $A-t<S$ 处的 Z，由 $(UZ)_A=0$ 直接消失。于是
$$
 -1\ge L_A=G_A-G_{A-u}+L_{S+y},\qquad
  G_{A-u}=Z_{N-u}+Z_{N-S-u}\le1 .
$$
故 $L_A=-1,\ G_A=L_{S+y}=0,\ G_{A-u}=1$。

若 $Z_y=1$，则 $Z_{y+x}=1$，单位 $2u$ 和 u 分别命中 $N-u$ 和 $N-u-S$，矛盾。因此 $Z_y=0$。在 N 处有
$$
 L_N=Z_{N-2S}-G_{N-u}+Z_y\ge0 .
$$
因 $G_{N-u}\ge1$，故 $Z_{N-2S}=1,L_N=0$。还要检查 $W_N\ge0$。若 $Y_{N-u},Y_{N-2u}$ 同为零，因 $N< p<4u$ 得 $F_{N-u}=3F_y$。左侧介于 1 与 3 之间，但 $y<S$ 且 $Z_y=0$ 时 $F_y$ 为偶数，矛盾。于是 $2p+N$ 行确有正贡献，$W_N\ge0$。此处不能把 $F_y$ 直接写成 $Z_y$，下标达到 e 后还有双重项。

最后第一组给 $L_m=0,\ Z_m+Z_{m-S}=1$，$m=p-e$。第二组给 $Z_{p-r-2S}=1$。用 R57 的交叉空位，$p-S<3u$ 仍保证对 $t,s\in\operatorname{supp}U$，除 $0,u,2u$ 外的 $s+t$ 都大于 $p-S$。所以 $Z_{m-S}=Z_{m-2S}=0$，且从这两处减 u 或 $2u$ 也为零。矛盾与 R57 相同，只需 $m<p$，无需 $m<3u$。
