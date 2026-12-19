# 两个互补的读数和第一次增长

## $\boldsymbol{Z_\beta=1}$ 不需要预选排列

由 $F(0)$ 有 $c_\beta=h$。若 $Z_\beta=0$ 则 $Z_{\beta-d}=1$。在 $q+b+v-d$ 行，$U_v$ 和 $U_w$ 各读 h，$U_0$ 因后者的满差读零。与[两行证明](pairs.md)一样，$U_b$ 必读 $x=c_{v-d}=1-2h$ 或 $1-3h$。在 $q+v-d$ 行，$U_v,U_w$ 读整数，$U_b$ 读四值，因为 $v-d-b<u$。所以还必须有 $U_u$ 读 $c_{l-d}=h$。由 [R47](../../../cubic-ratio/proofs/r47/pair.md) 知 $Z_{l-d}=0$，故 $Z_{l-2d}=1$。这与 $Z_\delta=1$ 同在首段，间距 $\alpha$，由[换向](first.md)知 $\delta$ 是 G，但由 0 的保向又是 F。矛盾。

## 一个必须在早段终止的交替序列

写
$$
 A=u-4b,\quad B_0=v-4b,\quad t=A+\beta=B_0-m,\quad T=t-d .
$$
此处 $B_0$ 是位置，勿与另一因子的系数混淆。[R51](../r51/triangle.md) 给 $c_t=h$。上节使 $s=u+\beta$ 在 [R50](../r50/all-contacts.md) 的范围内得到 $J_{t+2b}=1$。若 $Z_{t+2b}=0$，则 $J_{t+b}=-1$，故 $c_{t+b}=a,c_t=c_{t+2b}=h$。取[平移](anchor.md) $i=t$ 合法，因 $t+2b+m=v-2b<u$，$t+b+w=u+v-2b$。但 G 的 $c_{t+2b-\beta}=c_{u-2b}$ 与 F 的 $c_{t+2b+m}=c_{v-2b}$ 都是 h。故
$$
 Z_{t+2b}=1,\quad J_{t+b}=J_t=0,\qquad Z_T=1.                       \tag{7}
$$
用到 $Z_{t+b}=0$ 和 $-[a]c_t=1$。尤其 $T\ge0$。

设 $J_T=1$。由 [R51 阻断引理](../r51/propagation.md) 得 $Z_{T+b-d}=0$，且 $Z_{T+b}=0$ 由 (7) 中的 $Z_{t+2b}$ 相距 e 得出。因此 $c_{T+b}=a$，$C_{2q+t+b}>0$。令 $\mathcal G_j=Z_j+J_{j-2b}=J_j+Z_{j-b}$，$g=b+2d$。由同篇 (7) 有
$$
 1=\mathcal G_{t+2b}\le\mathcal G_{t+b-2d}
    = Z_{T+b-d}+J_{T-b-d}=J_{T-b-d}.
$$
故 $J_{T-b-d}=1$。由 $Z_{T-d}=0$ 得 $J_{T-d}=-1$，进而 $c_{T-d}=a$。这使 $2q+T+b$ 行三个小标签分别读 $a,h,a$，贡献 $a(2a+h)>1$。矛盾。

故 $J_T=0$，由 $Z_T=1$ 得 $J_{T-b}=1$，$Z_{T-b}=0$，$J_{T-2b}=-1$，$J_{T-3b}=1$。因此
$$
          T\ge3b,\qquad u\ge7b+d-\beta,\qquad v\ge7b+d+m.           \tag{8}
$$
上述两节采用审核侧的引理，重新检查了所有下标和两种排列。$J_T=0,Z_T=1$ 意味着分母 $1+X^b$ 产生的递推在 T 从 1 变为 0。下文进一步检查这种终止能否出现在所需的位置。
