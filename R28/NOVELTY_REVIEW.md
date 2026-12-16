# Scope and prior work

R28 continues the local R27 candidate `7bf42489cc702c4dea65299e03852b3a15518f88`. R27 already gave an exact computer-assisted proof for arbitrary supports of size at most eighteen. Its Lean implication still required `Green28R27.TailClosed`. R28 uses the same mathematics and proof traces to discharge that proposition inside Lean. The ordered factor-size statement follows by evaluation at 1. The contribution claimed here is formal verification of a previously supplied result. No priority claim is made.

## Focused check on 16 December 2026, Hong Kong

| Source | What it covers | Relation to this verification |
| --- | --- | --- |
| [aiXiv overview](https://aixiv.online/problems/unfair-0-1-polynomial-conjecture) | The retrieved index listed partial progress dated 10 December 2026. | This is an index, not a comprehensive priority search. |
| [esonde, unfair-polynomials-conjecture](https://github.com/esonde/unfair-polynomials-conjecture) | Lean work on a factor with three nonzero coefficients. | A restriction on a factor can apply to much larger products. R28 restricts the product support. |
| [Hexagon 2612.00708v1](https://hexagonmath.org/2612.00708v1) | A lower bound of eight submaximal positions across the dice, a single-position bound and a five-by-six corollary. | The five-by-six case overlaps. R28 verifies its own R27 grid proof at cap eighteen. |
| [Hexagon 2612.01146v1](https://hexagonmath.org/2612.01146v1) | Restrictions involving numbers of probability values and representations of a sum. | R28 makes neither of those assumptions. |

Those sources are comparison points. The audited proof uses the project's earlier Lean modules and the pinned toolchain. The limited review does not establish that no other proof covers this range. The full Green–28 conjecture is outside this result.

The R28 changes were generated and checked with a local Codex research session using Python and Lean. R27 contributions remain attributed to their original project sources. This is a local submission for independent review. No professional endorsement, external peer review of this increment or publication is claimed.
