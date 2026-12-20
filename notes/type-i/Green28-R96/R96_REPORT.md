# R96　第二方向的手算证明

设 $0<\delta=v-2g<g$，原点方向 2。由[两处零窗口](proofs/second.md)得 $2\delta\ge g+S$，而在 $g+S\le2\delta<g+S+2e$ 还强迫 $\delta\ge3S+2e$ 和两个指定位置的标记。后续会对这两处标记作真实卷积检查。

此界与审核方[第二支](../Green28-R100/inputs/current/bound.md)一致。手证用其约束表定位必要行，自行给出直接蕴涵，省去树依赖。[复算](check.py)只检验置换与边界下标，[输出](checks.json)记录范围。
