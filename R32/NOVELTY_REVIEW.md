# R32 前作核对与边界

这里比较的是不同正权重数、不同严格分数值数和严格分数**位置**数。它们在归一化后的关系为

\[
 |\mathrm{classes}(B)|=q+1,\qquad q\le h,
\]

其中 1 是必有的单位值，\(h\) 是 B 侧严格分数位置数。同一数值出现多次只给 q 贡献 1。支撑外的零不算一类。概率表示中先按最小标签处的正概率归一化，同侧所有权重乘同一个非零标量，保持有理张成维数及相等关系。此处数域取归一化系数。

## 两个固定版本

1. **不同权重数。** [When unfair dice need at least four ways to make one sum](https://hexagonmath.org/2612.01146v1) 的[题面](<https://github.com/twinheterodox/combinatorics-and-probability/blob/81024633499930c595247cfcb014a3b8c15e343a/letac-dice-and-representations/lean/LetacRollsChallenge.lean>)和[解答入口](<https://github.com/twinheterodox/combinatorics-and-probability/blob/81024633499930c595247cfcb014a3b8c15e343a/letac-dice-and-representations/lean/LetacRollsSolution.lean>)区分读取。解答中 `product_relations` 调用 `class_products`。对左侧有理维数至多 2 且指定权重无理的情形，该声明给出该权重次数至少 3，至多为 B 的正权重类别总数，并有额外乘积关系。在二维情形 1 与该无理权重张成所有左系数，故这个次数就是本轮 n。对应数值界为 \(n\le q+1\)。R32 排除了等号情形，得到 \(n\le q\)。这里只比较该声明中的数值部分，没有证明已有附加关系不能通过其他推理推出同样加强。
2. **分数位置数。** [Letac’s dice conjecture through seven lighter labels](https://hexagonmath.org/2612.00708v1) 的[证明索引](<https://github.com/twinheterodox/combinatorics-and-probability/blob/4e193f50d0dc339f79f1a407411ed3337f890a2b/letac-unfair-dice/lean/README.md>)、[实际 Lean 定理](<https://github.com/twinheterodox/combinatorics-and-probability/blob/4e193f50d0dc339f79f1a407411ed3337f890a2b/letac-unfair-dice/lean/Letac/FieldBounds.lean>)和[论文附录](<https://github.com/twinheterodox/combinatorics-and-probability/blob/4e193f50d0dc339f79f1a407411ed3337f890a2b/letac-unfair-dice/paper/field-bounds.tex>)中，`affine_bound` 以恰有两个较轻标签、两个权重有理仿射相关为条件，给出 \(2n\le h+3\)。它统计位置，允许取值重复。该项目另有共同系数域与相对次数的结论。R32 不要求左侧恰有两个分数位置。R32 的纸面补充给出严格分离推论 \(h\ge 2(n-1)\)，未计为 Lean 成果。

已记录[固定提交的 Git blob 标识](evidence/comparison.json)。此次对外部工作只核对了声明、源码入口与纸面参数，未在本机重编外部项目。外部文件均不作为内核依赖。

## 同项目的关系

| 轮次 | 实际适用条件和结论 | 本轮关系 |
|---|---|---|
| R21 | 一侧系数来自全实数域即推出二值性 | 在本轮排除共同域次数至多 2 |
| R26 | 一侧恰有一个严格分数位置，\(q\ge\max(10,3n-5)\) | 对这个更窄分支已有更强计数 |
| R30 | 系数空间幂等式在左维数 2 时给出 B 的张成空间等于共同域。两个分数位置同值时已有 \(n\le q+1\) | 保留公共接口，将同值分支提升到 \(n\le q\)，并允许单一分数值出现任意多次 |
| R30 | 恰两个分数位置时 B 系数空间平方等于共同域，异值时 \(n\le q(q+1)/2\) | 二维仿射子族可用 R32 线性界。有理独立的三维情形仍保留 R30 结果 |
| R31 | 通过支撑几何处理乘积项数至多 23 | 是本轮的 Git 父版本。R32 证明不导入 R31 的覆盖条件或代码 |

## 研究来源与判断

审核侧交接的两份工作稿提供了三掩码刚性、幂基和边界论证，来源包括项目已由审核侧管理的云端推导。本轮研究侧改用权重类的分离泛函，直接证明首次出现位置的递推，以端点系数读数封闭原分解，并完成 Lean 实现及负对照。初次读取的两份稿件摘要见[接口记录](evidence/interface-check.json)。随包自足证明重新给出全部要点。未附云端账户或请求材料。

相对所核对的数值陈述，本轮取得一个严格加强和可复用的形式化证明。它未证明该下界可达，也未排除其他论文或尚未核对的推论已经包含这个结论。没有原创优先权或专业同行认可声明。
