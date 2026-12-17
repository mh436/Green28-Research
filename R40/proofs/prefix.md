# Five axis rows without assuming a regular support

Use the notation of the [main proof](main.md). Assume $R$ is binary. For the rest of this proof write $w_i=M_i,q_i=Q_i,r_i=R_i$. At a positive position the two endpoint contributions give $A_i+B_i\le1$. In particular $U_i=1$ precludes a nonzero cofactor weight. The following consequences of $0\le w_i-aq_i+a^2r_i\le1$ will be used. [Local rules](../lean/Letter40.lean)

| $(q_i,r_i)$ | forced $w_i$ |
|---|---|
| $(0,0)$ | 0 or 1, with 0 forced if $V_i=1$ |
| $(1,0)$ or $(1,1)$ | 1 |
| $(2,1)$ | 1 |
| $(-1,0)$ | 0 |
| $(-1,1)$ | at most 0 |

## Current and delayed readings

For a proposed prefix $W=\sum_j c_j X^{jp}$ of $V/U$, put $E=V-WU$. If $E$ vanishes below $n$ and $\delta=E_n$, the equations
$$U(Q-WD)=ED,\qquad U(R-WT)=ET$$
imply
$$
 q_n=(WD)_n+\delta,\qquad
 r_n=(WT)_n,\qquad
 r_{n+p}=(WT)_{n+p}+\delta.
$$
Here $U_0=D_0=T_p=1$ and $T$ vanishes below $p$. The delayed equation needs no other information from $(n,n+p]$. At an axis position $n=jp$, appending $\delta X^n$ to $W$ cancels this discrepancy without changing lower positions. These are finite polynomial computations in [Read40](../lean/Read40.lean).

## Why the intervening intervals are valid

Suppose $n=ip+d$, $0<d<p$, were the first failure after the last axis position. For this paragraph alone index letters by $j$ at positions $jp+d$. The previous $j<i$ obey the readings above with discrepancy zero. In particular $q_0=r_0=0$. The new reading has the form $r_{i+1}=2\delta+C$. In every case needed below $C$ is zero or one, forcing $\delta=0$ by integrality. The checks are as follows.

* For $W=X^p$ and $i=1$, $C=w_0$.
* For $W=X^p+xX^{2p}$ and $i=2$, the earlier letters give $r_1=0,q_1=w_0$. Then $C=w_1+(k+2x)w_0$. If $w_0=0$, $w_1$ is a bit. Otherwise $w_1=1$ and the axis reading $1+k+2x$ is a bit.
* For $W=X^p+X^{3p}$ and $i=3$, $r_2=w_0$ and $q_2=w_1$. We use this only for $m\in\{2,3\},k\in\{-1,0\}$. Here $C=w_2+(2-m)w_0+k(w_1+kw_0)$. If $w_0=0$ then $w_2\ge w_1$ and both are bits. If $w_0=1$ then $w_1=w_2=1$ and $C=3-m$.
* For the same $W$ and $i=4$, now $k=-1$. The earlier readings give $r_3=w_1-w_0$ and $q_3=w_2+(1-m)w_0$. At $m=2$ we get $C=w_3-w_2+w_1$, and at $m=3$ we get $C=w_3-w_2+2w_0$. If $w_0=0$, $w_1\le w_2$ are bits. For $w_2=0$, $w_3$ is a bit. For $w_2=1$, $w_3=1$. If $w_0=1$, then $w_1=w_2=1$ and $r_3=0$. This makes $w_3$ a bit for $m=2$ and forces $w_3=0$ for $m=3$. Both formulas therefore give bits.

For $i=4$ the actual prefix also carries a fourth coefficient equal to zero. The interval proof uses strong induction over the actual index, without a bound on $p$. [First two gaps](../lean/GapStart40.lean) · [Later gaps](../lean/GapLate40.lean) · [Last gap at $m=3$](../lean/LastGap40.lean)

## Axis positions

Now abbreviate $q_j=Q_{jp}$, and likewise for $r_j,w_j$. Put $x=V_{2p}$ and $y=V_{3p}$. Starting from $W=X^p$, the first two axis readings, including their delayed equations, give
$$
 r_2=1,\quad q_2=1+x,\quad w_2=1,\quad r_3=1+2x+k,
$$
$$
 q_3=y+1-m+x,\qquad r_4=y+q_3+kr_3+x(q_2+k).
$$
Here the corrections on the axes are $x$ and $y$ since $U_p=U_{2p}=0$. The four bits $x,y,r_3,r_4$ determine $k,m$ exactly. Substituting $k=r_3-1-2x$ and $m=2y+1+x+kr_3+x(1+x+k)-r_4$, only five choices satisfy $m\ge0$ and $m+k\ge1$. All have $x=0$. [Axis equations](../lean/Axis40.lean) · [Exact case split](../lean/Split40.lean)

| $k$ | $m$ | $y$ | $q_3$ | $r_3$ | $r_4$ |
|---|---|---|---|---|---|
| 0 | 1 | 0 | 0 | 1 | 0 |
| 0 | 2 | 1 | 0 | 1 | 1 |
| 0 | 3 | 1 | $-1$ | 1 | 0 |
| $-1$ | 2 | 1 | 0 | 0 | 1 |
| $-1$ | 3 | 1 | $-1$ | 0 | 0 |

The first two cases already give the claimed two distinct quadratic labels. In the third, $w_3\le0$ and the next reading gives $q_4=\delta_4+w_3-3+1\le-1$ since $\delta_4\le1$. This supplies the fourth value.

In the last two cases $q_3=2-m$ and $w_3=0$. At $4p$ the reading is $q_4=\delta_4+1$ and $r_5=2\delta_4+m-2$. Thus $\delta_4=0$, $q_4=w_4=1$. We may now use the fourth interval check above. Since $U_{4p}=U_{2p}=0$, the correction at $5p$ equals $v=V_{5p}\in\{0,1\}$. Then
$$
 q_5=v+2-mr_4-m,\qquad r_6=v+q_5-r_5+q_3.
$$
For $m=3$ the latter equals $2v-3<0$. For $m=2$ it is $2v-2$, so $v=1$ and $q_5=-1,r_5=0$. This forces $A_{5p}=B_{5p}=a$. Yet $a^3-a^2+2a=-l\ge1$ gives $2a>1$. Both cases are impossible. [Final readings](../lean/Finish40.lean)

The auxiliary Python check [controls.py](../scripts/controls.py) reconstructs the five possibilities from the four bits and enumerates the permitted earlier letters on a single intervening residue. Neither a cutoff on degree nor a catalogue of possible weights is used.
