# R25 scope and comparison with prior work

## Increment over the fixed parent

| Input | R24 | R25 |
|---|---|---|
| Arbitrary monic nonnegative real factorization with binary product and a single fractional position in one factor | \(q\ge\max(9,2n-1)\) | \(q\ge\max(9,3n-5)\), with the same quantifiers and the rational minimal-polynomial degree |
| A normalized orientation with least positive unit \(a\) and \(2a<r\) | \(q\ge3n-5\), with additional multicolumn bounds in suitable wider gaps | Uses the R24 theorem here |
| A normalized orientation with \(a<r<2a\) or \(r=2a\) | The fixed R24 third-column theorem requires \(2a<r\) | Explicit top and next coordinates handle overlap. Exact contact uses both ends and their independently chosen first positive units |
| Quartic short side with \(t<s,\ s+a<2t,\ 3a\le t\) | These geometry conditions, the four-column enumeration and the global nine-value bound | The actual row at \(t+s+a\) forces \(P_{t-a}=0\). A hole at \(2a\) forces ten values. Both conclusions apply at \(t=3a\) |

The gain in the uniform bound is zero at \(n=4\) and \(n-4\) at \(n\ge5\). This comparison fixes only the hypotheses of the raw theorem. Actual positions with a suitable separation can already benefit from stronger specialized bounds in the parent. The public-parent hash, bundled artifact checksum and the independent review record bind the comparison to R24. [R24 source](https://github.com/mh436/Green28-Research/blob/8b85a95f972ff8f5a7c1c7763ee44c1dd5ccc1fc/R24/lean/StrongSpectrum24.lean) · [Parent review](review/Green28-R24-independent-review.json)

## External results examined on 6 December 2026

* Luca Ghidelli's work treats the specific trinomial \(1+aX^2+X^5\) by recurrence and analytic and computational methods. Kevin G. Hare studies finite searches and coefficient patterns experimentally and computationally. Both provide context for extracting constraints from actual factorizations. [Ghidelli, arXiv:2209.09843](https://arxiv.org/abs/2209.09843) · [Hare, arXiv:2307.07363](https://arxiv.org/abs/2307.07363)
* The Hexagon Math v2 preprint states fairness whenever one factor is a trinomial, for arbitrary exponents. Its stated result would exclude the entire last branch of our normalized proof. The new Lean interface proves the spectrum inequality in that branch from genuine rows within the project. The general interface also covers masks with arbitrarily many unit coefficients. We do not claim a new exclusion of trinomial factors. [Hexagon Math v2, *The unfair 0–1 polynomial conjecture for trinomial factors*](https://hexagonmath.org/pdf/2611.00674v2)
* Emina Hasanbegović's preprint proves fairness for a separated product \(X^{N-\deg W}W+V\) when \(V\) is fair and \(N\ge\max\{\deg W+2\deg V,2\deg W\}\). The criterion assumes structure in the product. R25 assumes a unique fractional position in a factor, and its conclusion bounds the opposite factor's distinct values at arbitrary product support. [Hasanbegović, arXiv:2611.14596](https://arxiv.org/abs/2611.14596)

A focused search used the conjecture name together with “one fractional coefficient”, “algebraic degree”, and “distinct fractional values”. The reviewed sources did not supply an implication yielding the R25 inequality for all masks. No priority claim or external referee decision follows from the search. General Green–28 and unrestricted support size 18 remain open in the project record.

## Attribution and verification levels

The reviewer’s task and addendum supplied the open-overlap coordinate formulas, single-direction cubic comparisons, and the specific shifted fourth-layer construction for trinomials. The reviewer’s two complete paid responses investigated a \(5a\) mass argument and the quartic endpoint. The reviewer extended the latter to \(P_{t-a}=0\). Exact copies of the prompts, responses, input hashes and usage receipt are in the local handoff. [Task](review/Green28-R25-task.txt) · [Addendum](review/Green28-R25-task-addendum.txt) · [Cloud handoff](review/Green28-R25-cloud-handoff.txt)

The research-side proof gives a shorter cross-orientation argument for all exact-contact masks, computes the lower separating coefficient of the ternary column directly, and derives the conditional ten-value result from a kernel-checked count over the four possible bit triples. The internal proof of the global bound uses these arguments and the shifted fourth-layer construction. The alternative cubic-difference and \(5a\) mass arguments are retained as reviewer calculations with independent finite checks. The source audit identifies the actual kernel dependencies. [Proof](proofs/global-spectrum.md) · [Lean record](LEAN_VERIFICATION.md)
