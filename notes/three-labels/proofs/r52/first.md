# 同一个 B 给出的换向与保向

沿用 R51。取 $\alpha=b-l,\ \beta=l-z,\ \gamma=z$，都是正整数，和为 b。只在 $0\le i<b$ 且 $Z_i=1$ 时给 i 定向。F 读 $c_{\alpha+i},c_{\beta+i},c_{2b+\gamma+i}$，G 读 $c_{2b-\alpha+i},c_{2b-\beta+i},c_{i-\gamma}$。所选组全 h，另一组全零。

**换向。** 若 i 与 $i+s$ 都在定义域，且 $s\in\{\alpha,\beta,\gamma\}$，则 i 必为 F，$i+s$ 必为 G。对 $\alpha,\beta$，同一 $c_{i+s}=h$ 占据左端 F，$c_{2b+i}=h$ 占据右端 G。对 $\gamma$，分别为 $c_{2b+i+\gamma}=h$ 与 $c_i=h$。所以这三种步长任意混合，也不允许两步连续落在定义域内。

**保向。** 置 $\delta=b-2d$。若 i 在定义域且 $i+\delta<b$，R47 的递推给 $Z_{i+\delta}=1$，方向不变。若 i 为 G，则 $c_{i-\gamma}=h$，故 $i-\gamma$ 或 $i-\gamma-d$ 是非负单位。将该单位加 $\delta$，仍是单位，于是 $c_{i+\delta-\gamma}=h$。若 i 为 F，则 $c_{i+\alpha}=h$，$i+\alpha$ 或 $i+\alpha-d$ 是非负单位。因 $i<2d$，这个起点严格小于 $b+2d$，可用延长递推。又 $i+\delta+\alpha<2b$，R48 低位式给 $c_{i+\delta+\alpha}=h$。因此同余于 $\delta$ 的定义域内各点同向，三种换向步均不能是 $\delta$ 的倍数。最后一条对 $\beta$ 需注意 $Z_\beta$ 未预设，若 $\delta\mid\beta$ 则从零递推到 $\beta$ 即可。
