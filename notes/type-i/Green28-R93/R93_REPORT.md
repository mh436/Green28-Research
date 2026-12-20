# R93　步长重合

[上批](../Green28-R92/R92_REPORT.md)的 I 型，$0<\delta=v-2g<g,\ x=g-S$。[审核补论](../Green28-R100/inputs/review/combined.md)在 $x>\delta,\ \delta<S$ 得 $Z_{g+\delta+d}=1$。本轮在 $x=\delta<S$ 得它必为零，替代标记是 $Z_{v-e}=1$。原因是 $c_g=0$，实际填满的行改变。见[两处回读](proofs/first.md)。

合用[延长标记](proofs/coincide.md)，排掉 $x=\delta=6$ 的全部情形，并得到一般重合步长的必要模条件。上限 $2S+3\delta$ 严格，未假设标记无限重复。与审核侧所核 $x<6,x>6$ 分类合用，余量 6 只需再查 $x>6,\ (r,d)\equiv(3,2),(3,4)\pmod6$。

[检查](check.py)按 $1,a$ 坐标核对两处非空行、模 6 的六组剩余类和 2,783 组下标。错用非重合读数会在零行硬补 a。详见[输出](checks.json)。有限下标代入仅用于反查。
