# 补偿必须逐步延续

本页沿用[窄段证明](narrow.md)的条件 $U_S=0,\ p<2u+S$。已知 $d>r,\ \lambda=d-r>0$。

## 一切起点的共同限制

在 $0\le j<d$，若 $Z_j=1$，反复退 x，直至得到 $k=j-mx$ 且 $Z_k=1,Z_{k-x}=0$。由[计数](count.md)，因为 $T=p$，只能走高位选择且必须 $Z_{k+\lambda}=1$。沿 x 回升，$j+\lambda<2d<S$，得到
$$
               Z_j=1,\quad 0\le j<d \quad\Longrightarrow\quad Z_{j+\lambda}=1.
$$
由原点起，所有 $i\lambda$（$0\le i\le\lceil d/\lambda\rceil$）都是单位，其沿 x 升至 S 之前的各项也是单位。特别若 $r\in\mathbb N\lambda+\mathbb N x$（允许系数 0），那么会在 r 出现单位，矛盾。例如每个 $r=m(d-r), m\ge1$ 的比例都排除整个窄段，无须约分指数。

## 余数筛选

[R53 的前缀](../r53/progression.md)排除 $[0,S)$ 中与 $d,e,r,r+d,S-r$ 同余的单位。[审核方越界递推](supplement/wrap.md)加入 $S+r$，因为此处 $p>2S+r$。由[窄段等号](narrow.md)已知 $Z_0=Z_\lambda=Z_{2\lambda}=1$、$Z_{\lambda-x}=0$，故 $x\nmid\lambda$。R53 给 $x\nmid b$。还有
$$
                     x\nmid 2d,\quad x\nmid 3r+d,\quad x\nmid 4r .
$$
确实，$2d<S$ 与 $\lambda$ 相距 $r+d$，故 $Z_{2d}=0$。而 $3r+d=\lambda+4r<S$ 与已知高位 $2e$ 也相距 $r+d$。若 x 整除 $3r+d$ 或 $4r$，则从 0 或 $\lambda$ 按 x 前进即达该处。两次交叉均在 $2p$ 前。

于是以下极小有限核验给出 **$x\ge11$**，只需检查模 x 的余数，不限 r、d、p 的大小。对 $x=6,\dots,10$ 遍历 $0\le r_0,d_0<x$，将上述公式中的 r、d 代成 $r_0,d_0$。删去 $2r,\lambda,2d,3r+d,4r$ 任一同余于 0 的对，再删去 $\{0,\lambda,2\lambda\}$ 与 $\{d,e,r,r+d,S-r,S+r\}$ 模 x 相交的对。每组剩余 0 对。更小的 x 已由[审核侧禁位](supplement/holes.md)排除。详见 [复核结果](../../checks/r54.json) 中的 residues。

这只给出必要条件。例如取 $x=11$ 时，仅这些模条件仍有余数存活。不能从通过余数测试推出存在实际分解。
