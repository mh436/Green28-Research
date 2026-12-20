# 间距界的合并证明

设 I 型短端满足 $0<\delta=v-2g<g$。使用 R91 的四倍界、R95 的 (3)、(4) 和[两条满行](response.md)。第一方向见[加强证明](extend.md)。第二方向还可以去掉原先分界处长度为 $S/2$ 的一段，得到
$$
\begin{array}{ll}
Z_{g-S}=1    &\Rightarrow\ \delta\ge g-2S-d,\\
Z_{g-2S}=1   &\Rightarrow\ 2\delta\ge g+S .
\end{array}
$$
因此对**全部剩余 I 型**有
$$
\boxed{ v\ \ge\ \min\left(3g-2S-d,\ \left\lceil(5g+S)/2\right\rceil\right).}
$$
当 $v\ge3g$ 时这个下界自动成立，未把反设分支的置换用于该情形。与 R94 的 $2g+7$ 等已有下界可取最大值。$g\ge5S+2d$ 时，右侧是 $\lceil(5g+S)/2\rceil$。当 $g\ge4S+2d$ 时，至少达到 $\lceil5g/2\rceil$。

## 第二方向的边界

反设 $2\delta<g+S$。由 R95 式 (4)，原点取第二方向时有 $\delta\ge2e>S$。这也只需 R90 原点的双出口引理。原点两处低零位自动满足，$3g+\delta-e<4g<p$，第一个出口下标 $-b$ 为负，第二个出口要求 $Z_{\delta-2e}=1$。于是可写
$$
  \delta=S+u,\qquad g=2\delta-S+w,\qquad b,d,u,w>0 .
$$
用[原表的 18 个形式下标](corridor.md)重建全部适用条件。关键是逐次检查上界。比如 $i=g+\delta-S$ 的末行是 $i+v=3g+2\delta-S<4g$，不必要求 $3g+2\delta<4g$。新参数下不会自动调用旧范围中的置换。$i+v=4g$ 时此规则不加入，故没有覆盖 $2\delta=g+S$。

[合并核验程序](bound.py)的第一支使用加强证明，第二支使用本页的正坐标，重新选择必要条件。每一行的数学理由及变量范围见[原始规则表](corridor.md)及[加强证明](extend.md)。两支合计 313 张必要条件表，71 加 51 共 122 个推理树节点均以矛盾闭合，详见[输出](bound.json)。只需标准库即可用 `python -I -B -S bound.py` 从头重建这两棵树。它们是同一方法的最终两支，与早期版本不累加。结论等级为纸面归约和外部精确整数检查。
