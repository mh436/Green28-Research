# R76 · 把第二个正单位推到共同空行的前方

## 1. 陈述与来件复核

取 [R75](../../Green28-R75/proofs/transfer.md) 的实际短端，令 v 为 g 后下一单位。定义
$$
 R=1+X^S+X^{2S},\quad G=RZ,\quad L=G/U,\quad W=(1-X^b)L,\quad
 \mu=\min(\{i\in[0,p):L_i<0\}\cup\{p\}).
$$
本页假定 $g\ge2S$，**不假定整枚没有标记**。有
$$
 \boxed{\mu<p,\quad p\ge\mu+g-S-d\ge4g-S-d,\qquad
        g+2S\le v\le p+b-g.}                               \tag{1}
$$
第一组界由[审核侧 early](../../Green28-R77/inputs/current/early.md)与研究侧同轮导出。下面独立给出合并证明，特别加强该稿第 4 节的 $v<p$。使用的三次读数来自 R54，见[计算来源](sources.md)。正单位指 U 中严格大于零的位置，0 仍是单位。

R53 给 $p\ge2g+S,\ \mu\ge\min(3g,p)$，R73 第 1 节已证 $v\ge g+2S$。对正单位 $s<\mu$，因 $UL=G,L_0=1$，有 $G_s\ge1$。又 $Z_s=0$，另两格相差 S，故 $G_s=1$。$Z_{s-S},Z_{s-2S}$ 各至多供给一个正单位，否则两个 Z 标记的距离也是 U 差。因此 $(0,\mu)$ 内正单位至多两个。

## 2. 读数和中间窗口

设 $J=2e=S+b,\ M=e+S,\ \lambda=d-r,\ E=U-1$。有 $J<M<2S\le g$。沿用反射范数给出的二值积 $\widehat C$，记 $\epsilon_i=C_{2p+i}-\widehat C_{2p+i}$，在负 i 取零。无条件只用 $\epsilon_i\le1$，在 $0\le i<p$ 用 $\epsilon_i=W_i$。R54 在起点 0 的恒等式为
$$
 \sum_{t\in\mathcal U}\epsilon_{p+j-t}
       =G_{p+j}-G_{p+j-b}+\Delta_j.                           \tag{2}
$$
这里在低位选择 $Z_b=1$ 时只用 J，高位 $Z_b=0$ 时才用 M。由 $g>S,Z_0=1$，起点条件均成立。对所有 $i<\min(p,\mu+b)$ 有
$$
 \epsilon_i=G_i-\sum_{s>0} U_sL_{i-s}-L_{i-b}\le G_i .         \tag{3}
$$
负 i 全零。因为 g 大于 b，扣项均在首负之前。**不能**在 $i\ge\mu+b$ 直接沿用不等式。

下列两种假设各自推出矛盾。
* 甲 $p<\mu+g-S-d$。此时对 $j=J,M$ 与任意正单位 t，都有 $p+j-t<\min(p,\mu+b)$。
* 乙 $v>p+b-g$。此时对 $j=J,M$ 及 $t\ge v$，有 $p+j-t<g+S+d<2g$，故仍可用 (3)。另对 0、g 分别只用 1。若假定无 v，求和按空集处理。

R54/count 已证明，若低位或高位无补偿 $Z_\lambda=0$，则 $[0,p+j-\min(p,\mu+b)]$ 中分别需要至少 4 或 3 个单位。其依据为低位 $\Delta_J=6$，在 J 减去反向三格及非初段配对各至多 1。高位无补偿则 $\Delta_M-G_{p+M-b}\ge5,\ (EG)_{p+M}\le2$。这已违反甲或乙，因为按前段严格不等式，只有 0 或至多 0、g 会落在该闭区间。在这一步尚未假定 $\mu=p$。

## 3. 两个三次读数争用同一条真实空行

只剩 $Z_b=0,\ Z_\lambda=1$，即补偿高位。这里 $d>r$，等号由历史长端排除。R54 给 $c_0=c_e=c_S=c_J=h$，故 $p,p+e,p+S,p+J$ 处连单位配对都不能再有。反向 $q,q+S$ 各读 $Z_\lambda$，于是 $(UB)_{p+d}=(UB)_{p+S+d}=0$。故
$$
 \Delta_M=4,\quad G_{p+M-b}=Z_{p-e},\qquad
 \Delta_J=3,\quad G_{p+S}=Z_{p-S}.
$$
M 处的中格 $(EZ)_{p+e}=0$。J 处的首格 $(EZ)_{p+J}=0$。

重要的是 $W_b=-1$，因为 $b<S$ 且 $Z_b=0$。因此 $C_{2p+b}=0$，对每个正单位 t 都有 $c_{p+b-t}=0$。若 $T_{p+b-t}=1$，必有
$$
                        t\le p+b-g.                            \tag{4}
$$
否则相对指标为负，或在 $[0,g)$ 只可能读 h，不可能同时是 0。凡是在 $p+b,p-d,p-2d$ 三个和之一的单位配对 $U_t Z_i$，因为分别加 $0,e,S$ 都得到 $p+b$，均适用 (4)。同一个 t 不能承担两个和，因 Z 禁距为 $d,e,S$。

**在乙下**，所有 $t\ge v$ 不能承担三个和中的任何一个。故 (3) 给它们在 M 的合计至多 1，至多有 $p+M$ 的一个单位配对。在 J 合计至多 0。M 的 (2) 迫使 $3\ge4-Z_{p-e}$，从而 $Z_{p-e}=1,Z_{p-S}=0$。J 的 (2) 却要求 $2\ge3$，矛盾。这个上界保留了整段 $t\ge v$，包括在 p 前但很晚的位置。

**在甲下**，M 的 (2)(3) 给
$$
 3\ge1+(EZ)_{p+M}+(EZ)_{p-d}\ge4-Z_{p-e}\ge3.
$$
于是 $Z_{p-e}=1,Z_{p-S}=0,\ (EZ)_{p-d}=1$。再读 J 得
$3\ge1+(EZ)_{p+b}+(EZ)_{p-2d}\ge3$。
由 (4) 需三个不同正单位，而 $p+b-g<\mu-3d$，不可能。得 (1) 的第一条，因为 $g-S-d\ge e>0$ 还强迫 $\mu<p$。

## 4. 三行反证的实际入口

若 $T_g=0$，则 $c_g=a$。把 [R75](../../Green28-R75/proofs/transfer.md) 式 (4) 用于 $\eta=0$，得 $c_{v-g}=a(1-T_v)$。若 $T_v=0$，则 $c_{v-g}=a>0$。此时 $G_v\ne0$，否则 R74/descent 给 $W_{v-g}<0$，真实 $2p+v-g$ 为空。又 $G_g=1$ 已由 $Z_{g-2S}$ 提供，故 $G_v=1$ 必用 $Z_{v-S}=1$，与 $T_v=0$ 矛盾。于是
$$
                 T_g+T_v\ge1,\qquad
  T_g=0\Longrightarrow T_v=1,\quad c_v=c_{v-g}=0 .             \tag{5}
$$
这里 $g,v$ 都是正单位，故 $T_g,T_v$ 的命中只能来自 e 或 S。这也独立复核了[无双标记分支](../../Green28-R77/inputs/current/no-marks.md)的排除。该稿用 R74 等差段，并以三次式排除四点。上面的证明直接将标记定位到前两个正单位，不必先分段。若 $g<2S$，已有 $Z_{g-S}=1$，故**全 I 型**均在第一、二个正单位内出现标记。
