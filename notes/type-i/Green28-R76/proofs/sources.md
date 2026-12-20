# 读数出处和独立复核

[历史范围](../../Green28-R59/BASELINE.md)与[R53 的归一化](../../../three-labels/proofs/r53/setup.md)给出实分解到交换范数二值性的入口。短端 $U_S=0$ 有 $d\ne r$，这里要用长端的实际非空行，不是任选参数。正单位 g 至少 $2S$ 时，由[间距](../../../three-labels/proofs/r53/finish.md)与[三倍前缀](../../../three-labels/proofs/r53/third.md)得到本页使用的 p 与 L 范围。v 的旧下界见 [R73](../../Green28-R73/proofs/paths.md)。

## 重读三次式

令 $Q=1+X^d+X^S,\ H_0=P^2-X^bQ^2=(1-X^b)R$（此处 $H_0$ 表示多项式）。反射范数比为
$\widehat C/C=(U^3+UX^{2q}Q^2+X^{3q}Q^3)/(U^3+UX^{2p}P^2+X^{3p}P^3)$。
在次数 $3p+j<4p$ 读 $U(C-\widehat C)$，分母倒数的二阶修正尚未进入。按[原始三次式](../../../three-labels/proofs/r54/cubic.md)分离 UZ 后得到主文 (2)。这里 $j<2S\le g$，所以 $K=C-UZ$ 在 $p+i,\ 0\le i\le j$ 处就是 $T_i$。因为小标签若不读到单位，则这一行所有正单位只读整数，0 槽也只能读整数，故无非单位剩余。由此可用更短的整数式
$$
         \Delta_j=[X^j]\{(1-X^b)RP+P^3-X^{3r}Q^3\}Z.             \tag{8}
$$
该式未将 $K_{p+i}=T_i$ 延伸至 $i=g$。

由[首位二选一](../../../three-labels/proofs/r54/first.md)有 $Z_b+Z_J=1$ 和 $c_0=c_e=c_S=c_J=h$。对于高位 $Z_b=0$ 另有 $Z_{S+d}=0$。把 J 和 M 分别代入 (8)，等同历史 k=0 式
$$
 \Delta_J=3+3Z_b-Z_{r-d},\qquad
 \Delta_M=7-Z_{2d}-Z_{r+3d}-3Z_{d-r}\quad(Z_b=0).
$$
低位使 $Z_{r-d}=0$。补偿时 $Z_{2d}, Z_{r+3d}$ 与 $Z_{d-r}$ 分别相差 $r+d,S$，故均为零。无补偿时减项至多一个，出现减项会同时排 $Z_{p+S+d}$。再由 $Z_{p+d}=0$ 得到[历史计数式](../../../three-labels/proofs/r54/count.md)的下界 5。这里 $Z_{p+d}=0$ 因 $2p+S$ 两小槽读 h，第三个不能再读 1。

## 交接稿和证据等级

[审核侧无标记稿](../../Green28-R77/inputs/current/no-marks.md)的早段、中央截断及四点计数均成立。特别 $2g$ 无法再用同一个 $2S$ 标记，R74 的首段确实早于 p 结束。其路线还用到了 [R74 等差段](../../Green28-R74/proofs/runs.md)。本轮改用 [R74 的负差恒等式](../../Green28-R74/proofs/descent.md)及[标记预算](../../Green28-R74/proofs/cover.md)，直接定位首个命中。审核侧[两单位探索](../../Green28-R77/inputs/current/two.md)保留的 $T_i=0,c_i=h$ 分支不能靠一次坐标直接删除。主文已用另一条证明排除其入口。

[脚本](../check.py)仅检验 (8) 的有限小参数展开、两个和争用的布尔计数和严格截断的反面对照。旧文的范数、截断和归约依赖纸证。
