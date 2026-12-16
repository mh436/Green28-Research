# R30 initial interface check

The sole Git parent was resolved locally as 874d9a6262c4831f9a874342a9105187edcb2180. Both arguments in the reviewer note field-power.md were read on 16 December 2026.

| Available input | Precise role | Required bridge |
| --- | --- | --- |
| R17 FractionRows, mem_fracs | A nonzero coefficient different from 1, indexed by position | R29 strict_eq under the original product hypotheses |
| R17 DistinctWeights, weightValues | Finite image of those positions under the coefficient function | Count values without multiplicities |
| R29 strictPositions, strictValues | Strict inequalities on the support and their image | Use the original polynomial, including all initial zeros |
| R21 WeightDegree21 | Submodule.span over the rationals and finrank_span_finset_le_card for a single fractional position | Construct the span of all coefficients and its submodule powers |
| R21 FactorIntegers21.factor_integral | Every factor coefficient integral over the integers | Bridge to the rational coefficient field |
| R21 FieldTrace21 | Simple IntermediateField extensions | Two generators and the common field need a separate argument |
| R17 split_lowest | Independent removal of both lowest monomials | Needed for end contacts if a direct leading-term argument is unavailable |

The new targets concern exactly two positions. The equal-value case has two occurrences too. A polynomial with two distinct fractional values occurring at more positions requires separate reasoning. The prefix proof uses a rational constant in the left prefix at every stage. The two-position elimination uses the positive gap between ordered indices. The dimension improvement also needs both complementary weights to occur on the opposite side.
