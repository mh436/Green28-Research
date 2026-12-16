# R35 与前作对照

本页记录 2026-12-17 本轮核过的公开材料及项目历史。没有用检索空白推断数学优先权，也未将外部源码作为形式化输入。

|材料|实际假设与结论|与 R35 的关系|
|---|---|---|
|[twinheterodox 的 Letac 项目说明](https://github.com/twinheterodox/combinatorics-and-probability/blob/6e25877c76/letac-unfair-dice/lean/README.md) 与 [FieldBounds.lean 第 66 行起](https://github.com/twinheterodox/combinatorics-and-probability/blob/6e25877c76/letac-unfair-dice/lean/Letac/FieldBounds.lean#L66-L92)|`affine_bound` 要求一侧恰有两个较轻标签，第二权重是第一权重的有理仿射函数。用本页符号，另一侧较轻位置数 $M\ge2n-3$。|在这两个位置的特例，首非有理权重生成系数域，所以次数可比较。R35 给 $M\ge2n-2$ 并允许任意多个位置，但仍要求有理张成维数为 2。|
|[FieldProbe](https://github.com/twinheterodox/combinatorics-and-probability/blob/6e25877c76/letac-unfair-dice/lean/Letac/FieldProbe.lean) 和 [FieldRay](https://github.com/twinheterodox/combinatorics-and-probability/blob/6e25877c76/letac-unfair-dice/lean/Letac/FieldRay.lean)|取幂坐标、投影卷积、从两端定位、用非零读数比较层号的技术已有公开实现。|本轮以整个 $U,V$ 处理任意多位置，保留同层斜率和完整递推。不可把从两端取坐标的方法整体归为本轮发现。|
|[aiXiv 2612.02680 的摘要](https://aixiv.online/abs/2612.02680)|包含两边均至多两种正概率时的公平性，以及左侧恰一个较轻标签时右侧至少三种较轻概率等结果。|这里的维数并非正概率值数。即使同一侧有许多不同值，其有理张成仍可能为 2。单位置情形本轮没有异值端增强。|
|本地 R30 和 R32 固定父树|共同域、维数和 R32 的 $q\ge n$ 已过核。`R32/proofs/positions.md` 已写出严格分离及 $M\ge2h$ 的共轭证明。|本轮接入多项式坐标证明及原始实数接口。R32 的历史位置结果按项目内已有纸证处理。|
|审核方 `positions-coordinate.md` 与 `ends-and-columns.md`|交接稿给出相接排除、斜率计数、首次偏离及 $2h-1$，还按正负斜率分别建议 $3h-3$ 与 $3h-5$。|本轮将这些机制形式化。对最后两界，本地证明用一次合并计数给出同一适用条件下统一的 $3h-2$。|

审查时核对了公开 [LetacSolution.lean 的入口](https://github.com/twinheterodox/combinatorics-and-probability/blob/6e25877c76/letac-unfair-dice/lean/LetacSolution.lean#L69-L72)及所调用的 `Fields.affine_bound`。公开版按源码阅读，本轮未重建其工具链。归一化时一个较轻标签对应一个正且小于最大值的支撑位置，重复权重仍作为多个位置。项目中的 `strictValues` 先用系数映射再去重。

## 本轮可送审内容

最值得审查的是两层不同值计数和 `usefulSize` 的带符号接触界。后者在实数直线斜率任意、幂底为非零有理数且绝对值不为 1 时有效，不要求幂底为正。`threeColumns` 将其用于实际多项式。两个端值同属一个仿射直线的假设来自整个系数空间维数为 2，单独指定一对值之间的关系不足以替代该维数假设。

这组结论是对假想非公平分解的必要条件。尚未据此证明一般猜想，也没有据此认定独立论文贡献。两份交接材料的 SHA-256 绑定见 [first-read.json](evidence/first-read.json)。审查包不附第三方源码。
