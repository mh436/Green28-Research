# R04 mathematical results

A binary polynomial has coefficients in $\{0,1\}$. A polynomial $F$ is fair if every factorization $F=AB$ into monic, coefficientwise nonnegative **real** polynomials has binary factors. Every block below is binary with constant term one. For $n=\deg F$ write $P_k=\sum_{i=0}^k f_ix^i$ and $Q_k=\sum_{i=0}^k f_{n-k+i}x^i$. Both use the actual $k+1$ coefficient positions. The upper window may start with zeros.

| Result | Hypotheses and conclusion | Verification |
|---|---|---|
| Second layer | $k\ge3,\ d=2k-2,\ L=3k-4,\ \deg V=\deg W=d$. If either whole block and both $P_k,Q_k$ are fair, then $F=V+x^LW$ is fair. | Real-coefficient Lean theorem and independent boundary analysis. [Proof](proofs/second-layer.md) · [Formal statement](lean/LayerTwo.lean) |
| Finite transfer | Let $\mathcal F(K)$ mean fairness of every binary polynomial of total degree at most $K$. If $d>0,\ d<L,\ 2K\le d+2,\ 2d\le L+K$, then $\mathcal F(K)$ and fairness of either degree-$d$ block imply fairness of $F$. | Lean implication. The finite input has its own verification status. [Source](lean/LayerTransfer.lean) |
| Arbitrary overlap | Let $k>h\ge0,\ d=2k-h,\ L=3k-2h$. Assume either block and both original windows are fair. It suffices that every admissible binary product of unit constant with one factor of at most $2h+3$ nonzero terms has binary factors. | Lean, including reversal. The sparse assertion has unbounded product and factor degrees. [Proof](proofs/adversarial.md) · [Two orientations](lean/EndApplications.lean) |
| Unequal blocks without window assumptions | Set $v=\deg V,\ w=\deg W,\ g=L-v>0$. If $\lvert v-w\rvert\le g$ and $\min(v,w)\le g+2$, then either block being fair implies $F$ fair. | Lean. Uses a classification of end width two and excludes the remaining fractional trinomial by the actual product gap. [Transfer](proofs/unequal-transfer.md) · [Width two](proofs/width-two.md) |
| Extra convolution terms at any depth | In a crossing factorization, the additional pairs in the original lower and upper windows fall into three and two disjoint classes, each specified by index inequalities. | Both coefficient-position equivalences are in Lean. [Classification](proofs/mixed-pairs.md) |
| A finite problem inside the central branch | Write $g=k-h>0$. When the shorter factor has a genuinely occupied position outside its two end bands, its real coefficients can be carried into a bounded-degree test. $\mathcal F(12h+5)$ suffices by separated rows. For $h\ge1$, actual binary products admit the sharper bound $\mathcal F(7h)$. | Both transfers checked in Lean over arbitrary real coefficients. [Tight re-encoding](lean/BandPacking.lean) · [Verification record](LEAN_VERIFICATION.md). [Central compression proof](proofs/adversarial.md) · [Separated rows](lean/CentralGrid.lean) |

## Four finite inputs

For $K\ge3$, the simple conditions $d\ge2K-2$ and $L\ge2d-K$ imply the separation and the bounds in the finite transfer. Fairness of at least one whole block remains an explicit assumption throughout.

| $K$ | Range | New corner $(d,L)$ in this row and total degree | Finite input |
|---|---|---|---|
| 10 | $d\ge18,\ L\ge2d-10$ | $(18,26)$, 44 | Entire implication and input in Lean. |
| 26 | $d\ge50,\ L\ge2d-26$ | $(50,74)$, 124 | Covered by the project's exact degree-32 certificate. |
| 32 | $d\ge62,\ L\ge2d-32$ | $(62,92)$, 154 | Separate exact certificate over the reals. [Method](../R02/proofs/finite-certification.md) |
| 66 | $d\ge130,\ L\ge2d-66$ | $(130,194)$, 324 | Conditional on Zhang’s externally reported computation. [Report](https://mathoverflow.net/questions/339137) |

Optimizing both the R03 and R04 transfers over all smaller inputs $0\le t\le K$ yields a difference of exactly $(2t-2,3t-4)$ for $3\le t\le K$ in the full separated parameter plane. The number outside the immediate total-degree bound $n\le K$ is respectively 7, 20, 25 and 52 for the four inputs above. In the $K=10$ family all eight corners have total degree at most 66. Known criteria specific to a polynomial can also settle individual examples. [Exact comparison](experiments/gap_comparison.py) · [Literature review](NOVELTY_REVIEW.md)

## What the structure explains

For arbitrary $h$ the small number of nonzero terms in a potential obstruction depends only on $h$. A bound on the number of terms leaves the exponents free to grow. Only a particular central branch has been reduced to bounded total degree. Exact support enumeration and the representative compression exclude actual central terms at $h=2,3$ when the original block endpoints are occupied. At $h=4$ the supports $\{0,7,14,21\}$ and $\{0,6,12\}$ give a binary product with an actual central term. The universal second-layer theorem has its own proof independent of that enumeration. [Finite experiment, certificates and explicit example](proofs/adversarial.md)

The English R04 manuscript develops the second-layer proof and the window-free unequal theorem. It follows the [archived R03 version](../R03/paper/green28-r03.pdf). The general conjecture remains open. The project has received no external professional peer review. [R04 PDF](paper/green28-r04.pdf) · [LaTeX](paper/green28-r04.tex)
