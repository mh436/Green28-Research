# R35 初核记录

父库中 R32 的 13 个模块逐项核对了源码与本地成功对象的 SHA-256，见 [first-read.json](first-read.json)。本检查没有调用 Lean。已阅读 R32 的 Line32、Rows32、Projection32、Affine32、SmallField32 及两篇交接稿。

|已有定义或结果|R35 接口及待证内容|
|---|---|
|`Green28R32.Line A U V p`|有 `U₀=1`、`V_{<p}=0`、`V_p=1`、位上为零和有理拆分。尚须利用有理代数整数性证明非二值位置恰为 `V` 支撑，故 `t=deg A−deg V`。|
|`Green28R32.coordinate`、`remap`|分离子空间后可得有理线性函数。R32 的 `project_class` 带 `Tight B` 假设，不能直接调用。应改直接投影完整卷积。|
|`below_mul`、`below_cancel`、`first_mul`|若 $T_i$ 的下端是 $s$，用 $UT_{i-1}=-VT_i$ 得下一下端 $p+s$，系数变号。|
|`U_D=1` 和 `V_{D-t}=v`|上端比较给 $D+\deg T_{i-1}=D-t+\deg T_i$，系数乘 $-v$。故两端第 $k$ 个首读数为 $(-1)^k$ 与 $(-v)^k$，不会误用倒读后重新归一化的斜率。|
|`affine_spectrum`、`degree_three`、`span_shift`、`split_lowest`|已有共同域、$n\ge3$、$q\ge n$。位置列可在顶层相碰，必须另证严格性，计值只需比较第一个非零投影。|

先建立无位置数限制的递推。纸面与实际构建结果以本轮最终报告为准。
