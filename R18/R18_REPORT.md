# Green28 R18 | Restrictions on a single fractional coefficient

Local research candidate, 6 December 2026. The parent is the public R17 commit 6ef79842075830c5e7b9518ddf90409dc4ddcab5. The principal result applies to a monic factorization \(F=AB\) over the nonnegative reals with \(F\) binary. A strict fractional value means a real coefficient in \((0,1)\), including irrational coefficients.

**If \(A\) has exactly one strict fractional coefficient and at most four coefficients equal to one, \(B\) has at least four distinct strict fractional values.** Equivalently, exactly three values in \(B\) force at least five unit positions in \(A\). Degrees, gaps and multiplicities are arbitrary. The raw theorem handles arbitrary initial powers of the indeterminate in either factor and has a version with the factors exchanged. [Main theorem](lean/FourValues.lean)

| Additional kernel theorem | Hypotheses and conclusion |
|---|---|
| Two units on each side | If \(B\) has exactly three fractional values and \(t\) is the unique fractional exponent of \(A\), there are two unit exponents strictly below \(t\) and two strictly above it. The theorem applies at the original exponent. |
| Repetition of every weight | Under the same three-value hypothesis every fractional value of \(B\) occurs at least twice, even for arbitrarily many unit rows in \(A\). |
| Third-weight partner | Normalize both lowest exponents to zero and put \(u=a_t\). At every third-value column \(n\), some different column \(m\) has the same value and \(t+n-m\) is a unit row. With exactly two such columns their gap occurs as the distance from \(t\) to a unit row on each side. |
| Degree bound | Let \(a,b\) be the first positive unit exponents in \(A\) and its reversal after normalization. Some unit exponents \(i<t<j\) give \(d_B\ge d_A+a+b+2+\max(t-i,j-t)\). In particular \(d_B\ge d_A+a+b+3\). |
| Quadratic integrality | The actual three complete fractional rows imply \(u^2=T u-N\) with integral \(T,N\), and every cofactor coefficient has the form \(a+c u\) with integral \(a,c\). This closes a formalization gap in R17's paper argument. |

[Endpoint and signed-window proof](proofs/four-values.md) · [Quadratic norm, repetition and span](proofs/repeated-weights.md)

## Evidence and provenance

The reviewing side supplied the two residual equations, the nine local convolution systems found by SAT, independent exact checks, and the deletion controls. Its exploratory reports also suggested studying endpoint bands and graphs of translated weights. The research side independently reconstructed the scalar equations and the integer-indexed word, encoded the complete finite deductions in Lean, and proved third-weight self-participation by an integral norm argument. The finite proof of the main theorem uses the nine rational-coordinate candidates directly. The new repetition theorem supplies a separate route to discard four of those candidates by integrality.

Each system uses 2 to 13 actual coefficient equations. The largest uses 33 sites. Together they use 13 search-tree nodes and admit 33 explicit positive controls after single-equation deletions. The arithmetic and signed-index checks cover 1,764 coefficient identities at 126 different geometries, including negative indices with nonzero product output and coincident physical positions. The general conclusions come from quantification over real factorizations in Lean. [Finite evidence](evidence/controls.json) · [Deletion witnesses](evidence/deleted-rows.json)

Lean 4.12.0 checked 32 R18 modules. The audit contains 76 full types and transitive axiom reports, including 15 inherited declarations. The shared driver verified and reused 296 historical project source/object pairs. The observed whole-job peak was 7.29 GiB under an 8 GiB limit. Nineteen unsuccessful proof-development inputs have separate diagnostics. [Verification report](LEAN_VERIFICATION.md) · [Raw type and axiom transcript](logs/audit.txt)

## Scope and next problem

The unrestricted conjecture remains open. R17's product-support bound stays at 17. The four-unit theorem treats a five-term factor only when precisely one of those terms is fractional. Local assignments produced by removing an equation need not come from either polynomial.

The next concrete case is exactly five unit rows opposite three weights. If the third weight occurs only twice, the unit set must contain the symmetric pair \(t\pm\Delta\). If it occurs more often, following partners gives a cycle of unit-row translations with mean exponent \(t\). A useful next test is whether either configuration can satisfy the complete \(u\)- and \(v\)-rows at both extremal third-weight columns. The graph condition alone supplies no contradiction. No enumeration for 18 occupied product exponents was needed.

The research-side API request concerned the singleton third weight. The connection timed out and no response or usage report returned. The shared ledger holds USD 0.313 for reconciliation. The four earlier reviewer requests were estimated at USD 0.456788. AI produced the research derivations, implementation and exposition with the review-side inputs credited above. Independent review of this candidate and the publication decision belong to the reviewing side. [Usage record](API_USAGE.json) · [Comparison with earlier work](NOVELTY_REVIEW.md) · [Reproduction](REPRODUCE.md)
