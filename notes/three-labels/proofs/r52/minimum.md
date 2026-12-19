# 第二张平移表与最小步长

下文 $Z$ 为长端单位掩码。采用[第一项推导](first.md)中的 F、G 和 $\alpha=b-l,\ \beta=l-z,\ \gamma=z$。令 $S=\{u,v,w\}$。对任意 $i<b,\ i\ge0,\ Z_i=1$，除 R51 的 $N^i$ 外再考察
$$
        M^i_{st}=c_{i+s-t}\quad(s,t\in S,\ s\ne t).
$$
行 $q+s+i$ 有 $U_s c_i=h$，缺 a。单位 0 因满差而不贡献，w 后单位只读整数。小权重位置 q 读零，因 $U_s Z_i$ 占满 s+i。位置 $q+d$ 也读零，因 $q+s+b+i$ 行已有 a，另外一项 $a B_{s+i-d}$ 只能为零。下标都小于 q。这三行在 S 外只有两种补法
$$
                       c_{s+i-b},\qquad a Z_{s+i-e}.
$$
第一种总量至多 a，在 $q+D+i-b$ 行除 $U_{D-s}$ 外还有 $U_{D-b}$ 读 h。第二种总量至多 a，因为 $D+i-e$ 行至多有一组单位配对。

六个内部下标 $j=i+s-t$ 满足 $j+b<u$。若 $c_j=a$ 则 $c_{j+b}=h$，若 $c_j=h$ 则 $c_{j+b}$ 不为 h。均直接读 $q+j+b$ 行，其中其它单位只读整数，小权重只读整数倍的 a。故内部 a 只能在 $N^i$ 的选中格，h 只能在反向格，每行至多一份 h。若所有内部格均不读 a，则使用 h 的行各需第一种外部补法给 $a-h$，至多一行能做到，因 $2(a-h)>a$。此时三行合计最多 $2a+h<3a$，矛盾。

故至少有一个内部 a。R48 的低位读数给
$$
 F(i)\ \Longrightarrow\ Z_{i+\gamma}=1,\qquad
 G(i)\ \Longrightarrow\ Z_{i-\alpha}+Z_{i-\beta}\ge1.                      \tag{1}
$$
在 F 中仅 $w,u$ 格可能读 a，下标 $b+i+\gamma$ 可能不小于 $2b$。为覆盖这点，用 R51 的 $J=Z/(1+X^b)$。$c_{b+i+\gamma}=a$ 给 $J_{b+i+\gamma}=-1$，故 $J_{i+\gamma}=1$。由于 $i+\gamma<2b$，它的前一项 $J_{i+\gamma-b}\ge0$，于是 $Z_{i+\gamma}=1$。G 的两处候选下标是 $b+i-\alpha,b+i-\beta$，都小于 $2b$。

由 R51 已有 $\alpha\ge\gamma$ 且 $G(\gamma)$。若 $\beta<\gamma$，F(0) 给 $c_\beta=h$，故 $Z_\beta$ 或 $Z_{\beta-d}$ 为 1。该单位位置严格小于 $\gamma$，只能取 F（G 的 $i-\gamma$ 格只读整数）。由 (1) 给 $Z_l$ 或 $Z_{l-d}$ 为 1，与 R47 的 $c_l=0$ 冲突。故 $\beta\ge\gamma$。在 $i=\gamma$ 用 (1)，得到
$$
                  \boxed{\gamma=\min(\alpha,\beta)} .
$$
这是审核侧给出的三行总容量思路。两种排列在长端的相对位置集分别为 $\{0,b-\gamma,b+\gamma\}$ 和 $\{0,2\gamma,b+\gamma\}$，二者的差相同，但不能在长端随意交换实际单位位置。
