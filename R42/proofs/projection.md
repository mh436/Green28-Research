# 二值投影的整数范数障碍

## 引理

取 $U,V,D,Q,R\in\mathbb Z[X]$，$d=\deg U$，并设

* $U_0=U_d=1$，$V$ 是非零二值多项式，$V_0=0,\ \deg V<d$，
* $D\ne0,\ R\ne0,\ DR=Q^2,\ (U-kV)R=VQ$，
* $k,b\in\mathbb Z,\ T=k-1,\ T^2<4b$。

则 $P=D+TQ+bR$ 不能是二值多项式。这一版本直接对应 [projection_impossible](../lean/Projection42.lean)。不需要给 $D,Q,R$ 附加符号条件。

## 四因子分解和反读

由 R38 的整数分解引理，在 $\mathbb Z[X]$ 中取
$$D=fg,\qquad Q=fh=tg,\qquad R=th.$$
其中 $t,h$ 均非零。令 $A=U-kV$。由 $AR=VQ$ 分别消去 $t,h$ 得 $Vf=tA,\ Vg=hA$。下文记 $r^*=r(X^{-1})$。Lean 具体使用 $\operatorname{reflect}_m r=X^m r^*$，将 $f,g,h,t$ 填零至同一宽度 $m$。反读 $U,V$ 时二者的宽度都取 $d$。

为解释恒等式，令 $\sigma$ 是 $Y^2-TY+b$ 的一个非实根，则 $\sigma+\bar\sigma=T,\ \sigma\bar\sigma=b$。于是

$$P=(f+\sigma t)(g+\bar\sigma h).$$
另取
$$Z=(f+\sigma t)(g^*+\sigma h^*)=X_0+\sigma Y_0,$$
$$X_0=fg^*-bth^*,\qquad Y_0=fh^*+tg^*+Tth^*.$$

重新配对即有 $Z\overline{Z}^*=PP^*$。在形式化中不构造复数，改用整数多项式恒等式

$$
2X_0X_0^*+T(X_0Y_0^*+Y_0X_0^*)+2bY_0Y_0^*=2PP^*.
$$

这可直接展开并用 $fh=tg$ 及其反读代换。见 [ProjectionPatch42](../lean/ProjectionPatch42.lean)。若改用带填零的多项式，双方同乘 $X^{2m}$，常数位改读 $2m$ 位。

## 整数向量何时一致

反设 $P$ 二值。对各系数对 $z_i=(x_i,y_i)$ 定义
$$N(x,y)=x^2+Txy+by^2.$$
判别式条件意味着 $4N=(2x+Ty)^2+(4b-T^2)y^2$，故非零整数向量的范数为至少一的整数。取前述恒等式的常数系数以及在 $X=1$ 的值，利用 $\sum P_i^2=\sum P_i=P(1)$ 得

$$\sum_i N(z_i)=P(1),\qquad N\left(\sum_i z_i\right)=P(1)^2.$$

记 $N_i=N(z_i)$，$B_{ij}=N(z_i+z_j)-N_i-N_j$。每一对均满足

$$
2N_iN_j-B_{ij}=N_i(N_j-1)+N_j(N_i-1)+N(z_i-z_j)\ge0.
$$

若某向量为零，左侧为零。若两向量非零，右侧三项均非负，且等号要求 $z_i=z_j$。将左侧求双和，由上面的两条恒等式得到零。因而所有非零向量相同。特别对每个 $i$ 都有

$$ y_i X_0=x_i Y_0. $$

这就是 [integerNorm_columns](../lean/IntegerNorm42.lean)。下一步不需要另选一个非零向量。

## 两端的约束

在上式两侧乘 $VV^*$，利用 $Vf=tA$ 与 $(Vg)^*=h^*A^*$，再消去非零公共因子 $th^*$，得

$$
y_i(AA^*-bVV^*)=x_i(AV^*+VA^*+TVV^*).
$$

同乘 $X^d$，左括号常数项为一，右括号常数项为零。故对所有 $i$ 都有 $y_i=0$，于是 $Y_0=0$。由计算 $Y_0 VV^*$ 时的恒等式和 $th^*\ne0$，得 $AV^*+VA^*+TVV^*=0$。

令 $W=X^dV^*$、$A'=X^d A^*$。$V_0=W_0=0$，$A_0=A'_0=1$。取 $V,W$ 两者中第一个被占据的位置 $j$。该位置 $[X^j](AW+VA')=V_j+W_j>0$，而 $[X^j]VW=0$，矛盾。[ProjectionEnds42](../lean/ProjectionEnds42.lean) 对每个位置作归纳等价地证明两列必须全部为零。

## 两个抽象边界

* **判别式取等号。** 取 $k=-1,b=1,\ U=1+X^2,\ V=X,\ \lambda=1-X^2+X^4$。令 $G=U-kV$，$D=\lambda G^2,Q=\lambda GV,R=\lambda V^2$。此时 $T^2=4b$，且 $N(1,1)=0$。所得 $P=(1+X^2)(1+X^6)$ 确实二值。
* **缺少高端条件。** 取 $k=-1,b=2,\ U=1,\ V=X,\ \lambda=1$，仍按上式构造 $D,Q,R$。此时 $T^2<4b$，但 $\deg V>\deg U$，所得 $P=1+X^2$ 仍二值。

两个例子仅表明不能直接删除相应引理条件。它们均未构造非负实多项式分解，不能作为 Green–28 的反例。可用 [独立整数检查](../scripts/check_norm.py) 复算。
