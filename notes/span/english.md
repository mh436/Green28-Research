# Why four endpoints can rule out a uniform sum

[Theorems and example](README.md) · [Illustrated note, pp. 4–6](span.pdf#page=4) · [Detailed proofs in Chinese](proof.md) · [Verification](VERIFY.md)

This is a guide to the proofs, with links to the precise statements. It helps to distinguish three questions. What is the ratio of the two probabilities? How many labels carry each probability? Where can those labels sit?

## From weights to integers

Shift each support to start at zero. On the first die let $U$ mark the heavy labels and $V$ the light labels, both measured from the same origin. Their coefficients are 0 or 1 and their supports are disjoint. The two probabilities are $z$ and $za$, where $0<a<1$. If $C$ is the common mass of an attainable sum, scale the second die’s probability polynomial by $z/C$ to obtain $B$. Then

$$
F=(U+aV)B
$$

has all coefficients in $\{0,1\}$. A zero indicates a missing sum. At the smallest sum just one pair contributes. If either label in that pair had less than maximal probability, switching it to a maximal one would already exceed $C$. The same reasoning works at the other end. Thus $U$ contains both endpoints and $B_0=1$.

The [cubic argument](ratio.md) starts with the degree of $a$ over the rationals. It compares the first coefficients of the product and a reflected product to force $a^3+a=1$. For that root the norm of $U+aV$ is

$$
N(U,V)=U^3+UV^2+V^3.
$$

One must keep a common factor when reflecting. Write $U=GL$, $V=GT$ with $L,T$ coprime, and reverse both at width $\deg L$. For $R=GL^*$ and $W=GT^*$ the proof supplies another binary polynomial $H$ with $N(U,V)H=F N(R,W)$. Reflecting a factor of an integer product preserves both the sum of coefficients and their sum of squares. Their equality forces every integer coefficient to be 0 or 1. This explains where an extra binary comparison comes from. It does not give a new nonnegative factorization of $H$.

Comparing the first discrepancies from the two ends and using the [reflection theorem](../reflection/) rules out three light labels. The [necessary conditions](lean/Actual106R.lean#L38) include asymmetry of the light set about **its own** midpoint and at least four light labels. The [unequal sums theorem](lean/Sums106R.lean#L11) takes the two actual weights as inputs. No upper bound on the number of partner weights enters either statement.

## Why a count ratio controls distances

Let $D$ and $S$ be the spans of the full and light sets on the first die. The outer gaps are $p<q$, so $D=p+S+q$. The [span alternative](lean/Span108.lean) separates two cases.

* When $L$ differs from its reversal, the first discrepant coefficient forces a long span. The bound retains a contribution from $\deg G$.
* When $L$ agrees with its reversal, the proof builds [an array with ten columns](lean/Reduced107.lean). Each column corresponds to a monomial of total degree three in $L,T,T^*$. Summing a column amounts to evaluating at 1, so the label counts $m$ and $k$ appear as cubic monomials up to a common factor. Reversal gives identities between inner products of columns.

Each of [eight certificates](lean/Intervals109R.lean) assigns a quadratic expression to an individual row. It is nonnegative on every permitted integer row. When summed, the quadratic terms cancel by the inner product identities. The remaining expression has the sign of a cubic in $m,k$ and is strictly negative on the indicated interval. The [combined result](lean/Dice109R.lean#L16) gives $D\ge4q+5$ if $7/30\le m/k\le11/10$ or $m/k\ge35/27$.

The second bound now follows from an identity and the fact that the two gaps are distinct integers.

$$
2S-D=D-4q+2(q-p)\ge 5+2=7.
$$

## What was missing at nine labels

There are at least two heavy and four light labels. With $m+k\le10$, only $(5,4)$ lies outside both intervals. For $k=4$, it is also the only remaining pair even with no bound on $m$. The [earlier search](finite.md) checked small spans. The following argument has no cutoff.

Assume a violation, so $D\le4q+4$. In this branch the heavy positions are symmetric about the midpoint. With five of them, the midpoint is itself heavy. Write

$$
\begin{aligned}
D&=2M, & U&=\{0,c,M,2M-c,2M\},\\
V&=p+\{0,i,j,S\}, & W&=q+\{0,S-j,S-i,S\}.
\end{aligned}
$$

Here masks also denote their supports, $c$ is the first positive heavy position, and $W$ is the reflection of $V$ in the full interval. The two orientations have separately normalized partners. Comparing two sums on the same side must nevertheless use the **same** partner.

For example, suppose $B_t=1$ and $w\in W$. For every $u\in U$ the sum $(D-u)+t$ is already full. A positive partner weight at $w+t-u$ would contribute again to that sum via the light label $D-w$. Consequently $(UB)_{w+t}=0$. The formal proof uses this [forced zero](lean/Shade112R.lean) and a [comparison across all five heavy positions](lean/ShortBank112R.lean).

Put $d=S-j$. At the first nonzero coefficient of either $X^p(V-X^pU)$ or $X^q(W-X^qU)$, the common index is $2q+d=2p+e$. The long side gives 1. The short side gives $\alpha=0$ or 1. The [case analysis](proof.md) uses five alternatives.

| Case | Obstruction | Formal endpoint |
|---|---|---|
| $\alpha=1$, $e=i$, $c>p$ | Contributions make a difference of two bits at most $-2$. | [Late](lean/LateEnd112R.lean) |
| $\alpha=1$, $e=i$, $c<p$ | Two coefficient comparisons force an impossible mass on a real row. | [First](lean/IEnd112R.lean) |
| $\alpha=1$, $e=j$, $i=c$ | Forced complementary weights overfill another sum. | [Second](lean/JEnd112R.lean) |
| $\alpha=0$, $i=c$ | Two forced unit positions have a forbidden difference. | [Equal](lean/NEnd112R.lean) |
| $\alpha=0$, $i<c$ | Two reflected rows, at $D+p$ and $D+p-c$, impose incompatible conditions. | [Strict](lean/UEnd112R.lean) |

The intermediate [`dice_ten`](lean/Result112.lean) still has an exception. [`no_exception`](lean/UEnd112R.lean#L39) discharges it, giving [`span_ten`](lean/SpanTen112R.lean#L7) and [`span_four_light`](lean/Counts112R.lean#L9). Those are the statements to use.

## Two useful limits

If all first-die labels lie in one residue class modulo $h>0$, restrict the partner to any one of its nonempty residue classes. No discarded partner label can reach a sum from the selected class. Translate both classes and divide their labels by $h$. Applying the theorem and scaling back gives the [lattice bounds](lean/Grid112R.lean#L64).

At eleven labels, [`eleven_boundary`](lean/Counts112R.lean#L27) leaves just $(2,9)$ and $(6,5)$ as possible exceptions to the span inequalities. This does not exhibit a pair of dice. Even at ten labels the theorem gives necessary geometric restrictions, leaving the existence question open.
