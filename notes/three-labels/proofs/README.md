# 证明地图 · Proof map

[结论及符号 · Overview](../README.md) · [旧归约 · Earlier reduction](../../cubic-ratio/proofs/guide.md) · [算术复算 · Replay](../checks/replay.py)

> 本页记录 R48–R54 的路线。给定两型共有的对称性，[R103](../../reflection/)不再需要间距递推。The later reflection theorem excludes both arrangements without the spacing recurrences.

先选排列。II 型从 q 端读，I 型主要从 p 端读。两者都只对第一枚的最大权重位置使用反射对称性。第二枚翻转时，同一系数的下标随之改变。

Choose the arrangement first. Case II reads from the q end, case I mainly from the p end. Reflection preserves the first die's unit mask. The second die must actually be reversed when changing ends.

## II 型的反证 · Excluding case II

**定理。** 在[三次比值与三个小概率标签的假设](../README.md)下，三处小概率标签从 q 端算起不可能在 $q,q+d,q+2r+d$，其中 $r=q-p>0$。不限制标签间距或另一枚的概率种数。

**Theorem.** Under the cubic-ratio hypotheses, the three lighter labels cannot occur at $q,q+d,q+2r+d$ from the q end. Write $b=2r$ and $h=1-a$. The [input lemma](r52/interface.md) collects the hypotheses needed at the final stage.

| 步骤 · Step | 核心推导 · Argument |
|---|---|
| 1. 按列反射 · Reflect columns | [两端零位](r48/first.md) · [矩阵](r48/matrix.md) · [平移](r48/translate.md). A unit pair consumes a full row. Reflecting the first mask turns this into a column constraint. |
| 2. 延长递推 · Extend the recurrence | [起点](r49/start.md) · [递推](r49/extension.md) · [第五行](r49/five.md) · [两步平移](r49/shift.md) · [边界](r49/boundary.md). The same coefficient can be read from different rows. The extra row must respect both readings. |
| 3. 任意间距 · Arbitrary distances | [首次接触](r50/first.md) · [两次平移](r50/translated.md) · [两端比较](r50/two-ends.md) · [一般引理](r50/all-contacts.md). The translation uses the same blocking unit twice. It eliminates a whole range of spacings, extending the [nine test cases](../checks/nine.json). |
| 4. 锁定三循环 · Force a cycle | [接触](r51/first.md) · [容量](r51/blocks.md) · [远处](r51/global.md) · [阻断](r51/propagation.md) · [五单位](r51/five.md) · [近段](r51/near.md) · [三角](r51/triangle.md) · [平移表](r51/shifts.md) · [间距](r51/spacing.md). The first three additional units $u,v,w$ form a cycle. |
| 5. 方向检验 · Compare orientations | [方向](r52/first.md) · [最小步长](r52/minimum.md) · [前驱](r52/pairs.md) · [远端两表](r52/anchor.md) · [接触](r52/contact.md) · [次序](r52/order.md) · [矛盾](r52/close.md). The same positions must agree after translation even if the cycle changes orientation. |

**末段怎么读。** 将 $c_j=B_{q+j}$ 放进两张表，非对角格分别是 $c_{i+s-t}$ 和 $c_{b+i+s-t}$，其中 $s,t$ 取自 $u,v,w$。后一张表每行每列恰有一个 h。平移后不必一直同向。真正的限制是同一系数不能在不同表格中取不同值。

**The last step.** Put $\ell=v-u$, $m=w-u-b$, $\alpha=b-\ell$ and $\beta=\ell-m$. The tables force $m=\min(\alpha,\beta)$. When all three are equal, neither of the two distinct candidate entries can carry the required a. When $\beta=m<\alpha$, the table at $u-4b+(b-2m)$ needs both orientations. When $\alpha=m<\beta$, either orientation forces a repeated unit pair. In the last comparison at $u-m+d$, the correction $-Z_{d-m}$ must be retained when the index crosses u. The [last proof](r52/close.md) eliminates that term by a forbidden position.

## I 型的限制 · What case I requires

1. [输入](r53/setup.md) · [首行](r53/first.md) · [首段非负](r53/packing.md) · [延至三倍](r53/third.md). The nonnegative range of the formal quotient ends at $\min(3u,p)$ in the branch $U_S=0$.
2. [等号](r53/edge.md) · [长端](r53/return.md) · [平移](r53/shift.md) · [间距](r53/finish.md) · [另一支](r53/long.md) · [前缀](r53/progression.md). The two ends constrain the same first-die units. The branch $U_S=1$ uses a separate argument.
3. [起点附记](r54/supplement/chain.md) · [二选一](r54/first.md) · [三次坐标](r54/cubic.md) · [计数](r54/count.md) · [窄段](r54/narrow.md) · [余数](r54/residues.md). The count excludes a low head in the narrow range. The first residue test yields $x\ge11$.
4. [禁位](r54/supplement/holes.md) · [跨界](r54/supplement/wrap.md) · [另一支选择式](r54/supplement/two.md) · [间距](r54/supplement/gap.md) · [模六](r54/supplement/six.md). The two choices in the second branch need not be exclusive under the local constraints.
5. [第二起点](grid.md) · [整条链](switch.md). Applying the equality case at $d-r$ strengthens the narrow bound to 14. The final argument extends the choice from heads to all marked indices below d and constrains a late change.

**复核入口 · Controls.** [R48](r48/narrow.md) · [R49](r49/controls.md) · [R50](r50/controls.md) · [R51](r51/controls.md) · [R52](r52/checks.md) · [R53](r53/checks.md) · [R54](r54/controls.md). Earlier local examples and unresolved steps retain their role as tests. The progression above records the status at R54. The arithmetic scripts preserve the numerical outputs of the individual checks. Archive-specific input counts are replaced by one [digest manifest](../SHA256SUMS).

反射矩阵背景见 [twinheterodox 的单位矩阵推导](https://github.com/twinheterodox/combinatorics-and-probability/blob/02c51ad0a5e4ae573a64a76b9d1ac210a7bd30d2/letac-one-lighter-label/paper/units.tex#L85-L112). The cited construction motivated the reflected tables. All claims here are project research notes, pending external review.
