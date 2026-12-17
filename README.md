# Green28-Research

This repository documents an exploratory AI-assisted mathematical research project on Ben Green's Problem 28.

Mathematical exploration, proof development, implementation, and internal verification were conducted primarily by AI systems, with human project coordination and resource allocation. Selected results have been checked using Lean 4 or exact computational certificates. The scope of verification is documented separately for each result.

**The general conjecture remains open.** The originality and mathematical significance of these results have not been independently established through professional human peer review. Corrections, counterexamples, independent verification, and relevant references are welcome through GitHub Issues.

## The question

If independent integer-valued random variables with finite supports have a sum that is uniform on its support, must each variable be uniform on its own support? Gaps in all three supports are allowed. Equivalently, if a polynomial with coefficients in $\{0,1\}$ is a product of two monic polynomials with nonnegative **real** coefficients, must both factors have coefficients in $\{0,1\}$? We call a binary polynomial **fair** when all its factorizations of this kind have binary factors. The two formulations are equivalent by normalizing the probability generating polynomials at their leading coefficients. [Green's problem list, p. 16](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf) · [Proof of equivalence](proofs/equivalence.md)

## R42 · Two and four distinct probability values

Suppose two independent integer-valued dice with finite supports use at most **two and four distinct positive probabilities**, respectively. If every attainable sum is equally likely, both dice are uniform on their own supports. There is no bound on the number of labels or the number of representations per sum. This drops the latter restriction of [Theorem 1 of twinheterodox](https://hexagonmath.org/pdf/2612.01146v1#page=1) and settles the remaining cubic case described in [Long’s §3](https://github.com/octonion/unfair_dice/blob/30e4820264521cabf5d4cfea66468ea2688d92fb/research/arithmetic/coefficient_fields.md).

The [real polynomial theorem](R42/R42_REPORT.md) has a Lean 4.12.0 proof in `Green28R42.binary_two_four`. [Positive weights](R42/lean/Weights42.lean) · [Unnormalized weights](R42/lean/Uniform42.lean) · [Statement and axioms](R42/logs/audit.txt) · [R27–R42 results, proof outline and 中文摘要](R27-R42.md) · [Reproduction](R42/REPRODUCE.md)

Separately, fairness through [19 occupied positions](R33/R33_REPORT.md) is kernel-checked. The extension through [25 positions](R37/R37_REPORT.md) uses external exact coverage.

## R10 fourth-layer theorem in Lean

For every $k\ge5$, let $V,W$ be binary polynomials of degree $2k-4$ with constant coefficients one. Suppose that at least one whole block is fair and both original windows are fair. The low window consists of positions $0$ through $k$ of $V$. The high window consists of positions $k-4$ through $2k-4$ of $W$, shifted to the origin. Its first coefficient may be zero. Then $V+x^{3k-8}W$ is fair for every monic nonnegative real factorization. The Lean theorem `Green28R10.fourth_two_blocks_k` takes precisely these hypotheses. [Kernel statement and axioms](R10/logs/audit.txt) · [Proof](R10/proofs/fourth-gap.md)

The proof compresses the central case to a degree-28 product with zero coefficients in positions 13, 14 and 15. A separate degree-23 gap covers a small parameter. Lean checks 14 new degree splits, 10,461 RUP additions and 130 forbidden-position witnesses against the original real-coefficient encoding. These finite results concern products with the stated gaps. [Degree coverage](R10/DEGREE_COVERAGE.md) · [Reproduction](R10/REPRODUCE.md) · [R10 report](R10/R10_REPORT.md)

## Fourth-layer results from R08 and R09

The R09 wide-end theorem holds for every $g\ge5$. Set $d=2g+4$ and $L=3g+4$. For a normalized crossing factorization of $V+x^LW$ over the nonnegative reals, let $s$ be the largest occupied index of the long factor at or below $d$. If $d-s\ge g$ in either orientation, both factors are binary. The width is measured anew after reversal. This step needs no fair block, fair window or finite-degree theorem. The narrow-end theorem handles support contained in the two ends using the original fair windows. [Proofs and six mixed coefficients](R09/proofs/wide.md) · [Exact Lean types and axiom audits](R09/logs/audit.txt)

For every $k\ge5$, take binary blocks of degree $2k-4$ with constant coefficients one. If at least one block and both original windows of $k+1$ positions are fair, then $V+x^{3k-8}W$ is fair. The high window may begin with zero. Lean proves the structural implication with the explicit hypothesis `FairThrough 28`. A separate exact replay of the R02 certificate supplies that hypothesis across 196 factor-degree pairs. [Central reduction and evidence](R09/proofs/central.md) · [Reproduction](R09/REPRODUCE.md) · [R09 report](R09/R09_REPORT.md)

## R08 fourth-layer crossing result

Let the two binary blocks have degree $d=2g+4$, unit constant coefficients and shift $L=3g+4$, with $g\ge5$. For a monic nonnegative real factorization $AB=V+X^LW$, write $p=d-\deg B$. If some occupied index $i$ of $A$ satisfies $i\le d$ and $i+\deg B\ge L$, then $p\ge g$ suffices for both factors to be binary. The crossing theorem uses no fairness assumption on a block or a window. With one fair block the result covers every factorization with $\deg B\le g+4$. [R08 proof](R08/proofs/fourth-layer.md) · [Exact Lean statements](R08/logs/audit.txt) · [Reproduction](R08/REPRODUCE.md)

## R05 and R06 results

For every integer $k≥4$, take equal-degree binary blocks $V,W$ with constant terms one, of degree $2k-3$. If at least one block is fair and both original windows are fair, then $V+x^{3k-6}W$ is fair. The windows consist of positions $0$ through $k$ in $V$ and $k-3$ through $2k-3$ in $W$, with the latter shifted to the origin. Its first coefficient may vanish. R05 supplies this structural criterion and R06 proves its finite premise, fairness through total degree 21, in Lean. For $K=32$ the 29 additional gap points compare two optimized criteria and use the separate R02 exact finite certificate to eliminate the windows uniformly. [R05 archive](R05/ARCHIVE.md) · [R06 archive and evidence](R06/ARCHIVE.md) · [Replay from a clean checkout](REPRODUCE_R06.md)

## R04 results

For binary equal-degree blocks with constant terms one, let $k\ge3$, $d=2k-2$, $L=3k-4$, and $F=V+x^LW$. If either block and the original first and last $k+1$ positions of $F$ are fair, then $F$ is fair. A unit coefficient in a binary convolution excludes any second positive contribution at the same exponent. Using this at both ends resolves the new overlaps, including a nonzero term strictly inside a window. The finite-input transfer now gives $d\ge2K-2,\ L\ge2d-K$ for $K\ge3$. Degree ten is kernel-checked, degrees 26 and 32 use the project’s exact certificate, and degree 66 is conditional on an external report. [Statements and evidence](R04/NEW_THEOREMS.md) · [Proof of the second layer](R04/proofs/second-layer.md)

There is also a window-free theorem for unequal block degrees $v,w$. For $g=L-v>0$, assume $|v-w|\le g$ and $\min(v,w)\le g+2$. Fairness of either whole block suffices. At arbitrary overlap depth $h$, a separate reduction uses the hypothesis that binary products with a factor of at most $2h+3$ terms have binary factors. That hypothesis has no degree bound. When the shorter factor actually contains a middle term, a coefficient-preserving compression reduces that branch to total degree at most $7h$ for $h\ge1$. [Kernel replay](R04/REPRODUCE.md) · [Updated English manuscript](R04/paper/green28-r04.pdf) · [LaTeX](R04/paper/green28-r04.tex) · [Prior work and limits](R04/NOVELTY_REVIEW.md)

## R03 results

For equal-degree binary blocks $V,W$ of degree $d>0$ with constant terms one, assume **at least one block is fair**. Write $\mathcal F(K)$ for fairness of every binary polynomial of degree at most $K$. We prove

$$
\mathcal F(K),\qquad d<L,\qquad 2K\le d+1,\qquad L\ge2d-K
\quad\Longrightarrow\quad V+x^LW\ \text{is fair}.
$$

The new boundary is $d=2k-1,\ L=3k-2$ for $k\ge2$. At that boundary fairness of the actual first and last $k+1$ coefficient windows suffices in place of $\mathcal F(k)$. At $K=32$ the improved degree threshold is $d\ge63$. Lean verifies the structural implication, and a separate exact Python certificate supplies the degree-32 input. The degree-ten specialization is entirely in Lean. [Theorems with all hypotheses](R03/NEW_THEOREMS.md) · [Kernel and certificate checks](R03/REPRODUCE.md)

The unequal-degree criterion uses a fair lower block and two windows of different lengths. One example has degree 143 and an unconditional Lean proof. Its support excludes the previously compared large-gap criteria in both orientations. A separate short proof of this particular example follows from Hasanbegović's double-pair theorem. The research paper and review document this distinction. [R03 paper](R03/paper/green28-r03.pdf) · [LaTeX](R03/paper/green28-r03.tex) · [Literature and priority](R03/NOVELTY_REVIEW.md)

For blocks of degrees $v,w$ with constant terms one, the finite-input form assumes $V$ is fair and $\mathcal F(K)$. It gives fairness for $v>0$, $2K\le v$, $K\le w$ and $L\ge v+\max(v,w)-K$. Iterating this bound gives a result for arbitrarily many successive blocks. [Unequal-degree theorem and endpoint cases](R03/proofs/unequal-closed.md)

## Earlier equal-degree result

Let $V,W$ be binary polynomials of the same degree $d>0$, both with constant coefficient 1. Assume **at least one of the two blocks is fair**. For nonnegative integers $K,L$, suppose every binary polynomial of degree at most $K$ is fair. Then

$$d\ge 2K,\quad L\ge 2d-K\quad\Longrightarrow\quad V+x^LW\ \text{is fair}.$$

The local argument uses the first and last few coefficients. At $d=2k,\ L=3k$, the expected identities between short products and truncated windows can fail. Four possible extra convolution pairs account for the discrepancy. This gives a proof at the boundary and an explicit family of arbitrarily large degrees. [Paper and proof in English](R02/paper/green28-r02.pdf) · [LaTeX](R02/paper/green28-r02.tex) · [Detailed proof and failed identities](R02/proofs/critical-and-transfer.md)

| Input | Consequence with the block assumptions above | Evidence |
|---|---|---|
| Fairness through degree 10 | $d\ge20,\ L\ge2d-10$ | Both the finite result and the structural implication have Lean proofs. |
| Fairness through degree 32 | $d\ge64,\ L\ge2d-32$ | Lean checks the implication. A separate exact Python verifier checks the finite input over all real weights. Degree 26 is also covered. |
| Reported fairness through degree 66 | $d\ge132,\ L\ge2d-66$ **conditional on that finite input** | Zhang reported the computation. This project independently verified the finite range through 32. [Zhang's report](https://mathoverflow.net/questions/339137) |

Hasanbegović proved a gap criterion implying $L\ge2d$ in equal degrees. Cairn C-64 reached $2d-1$ with a fair lower block. These are previous results. The computational technique using polynomial identities positive on an open cube follows Zhang. [Hasanbegović, Theorem 4](https://arxiv.org/html/2611.14596v1#S4) · [Cairn C-64](https://cairn-commons.com/claims/C-64) · [Literature and priority review](R02/NOVELTY_REVIEW.md)

## Verify and explore

- Check the complete degree-32 certificate with Python's standard library using `python -S R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 32`. It covers 256 possible degree splits, 2,762 candidate pairs of coefficient types and 122,325 checked propositional proof steps. [What the certificate proves](R02/proofs/finite-certification.md)
- Build the pinned Lean project and inspect its exact statements and axiom lists. [Reproduction instructions](VERIFY.md) · [R01 source](lean/Green28) · [R02 source](R02/lean/Green28R02.lean) · [Verification report](R02/LEAN_VERIFICATION.md)
- Read the historical research reports in Chinese. Both rounds include failed approaches, exact boundary examples and limits on their claims. [R01](REPORT.md) · [R02](R02/R02_REPORT.md) · [Internal review](R02/REFEREE_REPORT.md)

The public history starts with a curated snapshot of the R01 and R02 results. The original internal revision identifiers are recorded in the historical reports. [Licenses and attribution](LICENSE.md)
