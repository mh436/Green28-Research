# R85　用 S 列余量锁定第三个单位

这里只用长端，推广到 R80 全部 $g=S$ 分支。不预设等分、闭环或零轨道的方向。设首四单位 $0,S,u=2S+x,v=u+j,\ 0<j<S,\ x\ge2S$，$z=S-j$。仍有 $q\ge2u+e$。所有标记均为长端 Z。

## 一、校正四值界

早稿尝试以 $J_{x+y}=1$ 直接排掉 $w=u+S+y,\ 0<y<e,\ Z_y=1$。审核侧指出 $w-S=u+y=x+2S+y$，实际 $w-S+d>u$，而 $J_{w-S}=Z_{w-S}-J_{x+S+y}$。早稿的 $x+S+y$ 不是 $w-S$。读到 $c_{w-S}=0$ 与 R80 的反射相符。本稿不使用越界推论。

## 二、从三处普通槽逼出回零接手者

现设 $Z_{d-z}=1$，则 $0\le d-z<d$。R80 在 $d-z$ 的接手位置不可能是 v，因为像为 d。若另一单位在 $u+S$ 左边，它与 v 一起都是正步。需要先确认这种排列不会漏掉。下面统一写 $w=v+\delta$，实际接手条件是
$$
             0<\delta\le d,\qquad Z_{d-\delta}=1 .
$$
由 [R81](../../Green28-R81/proofs/window.md) 原地排除，$\delta=z$ 会给 $w=u+S$，故不可能。因 $w-u=S-z+\delta<S+d<S+e$，R81 四点跨度表明 u 至 w 间只有 v。

在 $Q+v$ 行，v 和 w 分别读 $h,c_{-\delta}=h$。由 [R80 双行式](../../Green28-R80/inputs/current/successor.md) 第 1 节，$c_{v-S}=a-h,\ Z_{v-e}=0,\ Z_{u-e}=1$。由 $Q+D-S$ 行的 D−S、D−v 两列，$c_{w-S}\le h$，因为这两项已经给 $h+(a-h)=a$。另 $Z_{w-e}=0$ 由 $Z_{u-e}=1$ 与单位差。

现在读 $Q+w$。w 对角给 h，0 由反射读零，S 至多 h，三轻槽 $Z_w,Z_{w+d},Z_{w-e}$ 全零。这里 $Z_{w+d}=0$ 因 $Q+w+S$ 行 w 已读 a。所有轻槽均在 q 前取整数。剩下的单位 $t\ge u,\ t\ne w$ 在 $\Delta=w-t< S+d<2S$ 读四值。由于 $Z_\Delta=0$，有 $J_\Delta=-Z_{\Delta-S}$。给 h 必须 $Z_{\Delta+d}=1$，所有这类 t 至多一处，因为 $t+\Delta+d=w+d$ 固定。

若无 a，整行至多 $3h<1$。给 a 必须 $Z_{\Delta-S}=1$，只能 t=u，因为 $w-v\le d<S$。于是 $w=u+S+y$，$0<y=\delta-z<e$，且 $Z_y=1$，于是 $0<z<\delta\le d$。低区 y 由 w 送回 0。这里保留了早稿中第一眼容易遗漏的可能性，即 $\Delta\ge S$ 的格子可以读 a，必须专门排除，不能由 $Z_\Delta=0$ 一步删去。
