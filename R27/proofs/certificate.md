# What the finite certificate proves

All indices below start at zero and refer to positions in the ordered supports. A class is the set of cells of one common sum. A retained root is a necessary clause for the alleged nonbinary product. Each stored JSON file uses signed one-based identifiers into the atom list, with a null placeholder at zero. A false final empty clause rules out every assignment coming from a genuine product. There is no need to realize arbitrary Boolean models.

## Ground interpretation

* An axis flag means its occupied coefficient is 1. A false flag means a strictly fractional coefficient. Both ends are unit positions. Each side must have a false interior flag.
* The atom \(e_{ijkl}\) says \(x_i+y_j=x_k+y_l\), with \(i<k,j>l\). Other pairs with distinct sums forced by coordinate order have no atom. An occupied unit pair forbids partners. Each fractional entry requires a partner in every cell touching it. The first and last fractional contacts follow from the two-end argument in [eighteen.md](eighteen.md). The coincidence is valid even if those contacts are not distinct.
* Write \(R_{ij}\) for the zero-based rank of the cell sum among all occupied sums. Two monotone chains ending and starting at the cell give \(i+j\le R_{ij}\le i+j+19-r-c\). Disjoint windows prohibit equality. The threshold atom means \(R_{ij}\ge h\). The checker recomputes constant thresholds and every surviving disjunction. Higher thresholds imply lower ones, an increasing step advances a true threshold by at least one, and equal sums share thresholds. Conversely equal exact ranks imply equal sums. These are the rules called `nest`, `advance`, `eqge` and `same`. Omitting some or all rank constraints only enlarges the space being refuted.
* Linear clauses forbid inconsistent collections of crossing equalities and disequalities. A false negative literal assumes an equality. A false positive literal assumes a disequality. Rewrite \(x_k-x_i=y_j-y_l\) using the \(r+c-2\) strictly positive successive increments of the two supports. Every equality now has coefficients \(0,\pm1\). These variables are exponent differences, unrelated to the real factor weights.

## Exact arithmetic

The verifier in [replay.py](../scripts/replay.py) performs integer row elimination. To kill coordinate \(k\) of a row \(a\) against an equality row \(b\), replace it by \(|b_k|a-\operatorname{sign}(b_k)a_k b\), then divide by the positive gcd if needed. This is valid also for a strict inequality. A disequality reduced to zero is impossible. In all other accepted cases discard the disequalities and derive a contradiction from strict positivity alone. For each eliminated coordinate combine every strict lower bound with every strict upper bound using positive multipliers, and retain zero-coefficient rows. A zero or componentwise nonpositive row cannot have positive dot product with the original positive gap vector. Opposite strict rows are also impossible. Absence of a contradiction is an error, never evidence of unsatisfiability. The checker certified 2,064 equalities forced by the span and 12,941 contradictions by positivity.

The check is over an unbounded domain. A filter on sample gap sizes would not suffice. The discovery solvers, their arithmetic models and previous hints are absent from replay.

## All real-weight roots

The R16 two-class rule reads \(x+y=1\) in one complete double class and \(xv+uy=1\) in another, with \(x,y>0\) and \(u,v<1\). This is impossible. Seven retained roots use this rule. In these statements \(x,y,u,v\) are weights.

Four more roots come from two patterns and their simultaneous reversals, supplied by the independent R27 geometry review. A complete pair requires its two sums to coincide and every possible competing **row** other than those two to be excluded. A fixed row cannot contribute twice to one sum. When a third positive cell is specified, the first two masses instead add to strictly less than 1. The proof needs no limit on the class size in this last step.

**Four by nine.** For the representative \(X=(0,1,3,8)\), \(Y=(0,1,2,3,4,6,9,11,16)\), the classes of ranks 6, 13 and 16 give
\[
 b_5+a_2 b_3=b_5+a_2 b_7=1,\qquad a_2+b_7=1.
\]
The two equalities with common multiplier force \(b_3=b_7\). The cells \((2,0),(0,3),(1,2)\) share rank 3, hence \(a_2+b_3<1\), impossible.

**Three by eleven.** For \(X=(0,3,5)\), \(Y=(0,3,6,8,9,11,12,13,15,17,19)\) set \(a=a_1\). Classes of ranks 1, 4, 12 and 16 give
\[
 a+b_1=b_3+b_1=b_6+b_9=a+b_9=1.
\]
Hence \(b_1=b_9,\ b_3=b_6=a\). Ranks 10 and 15 give \(b_8+ab_6=b_8+ab_9=1\), forcing \(b_6=b_9\) and then \(b_3=b_1\). Rank 3 has \(b_2+ab_1=1\). Rank 6 contains \((2,2),(1,3),(0,5)\), so \(b_2+ab_3<1\), impossible.

Both arguments use only the specified incidences. Replacing \(i,j\) by \(r-1-i,c-1-j\) respectively preserves every needed equality, absence of competitors and endpoint value. Neither argument assumes numerical values for the exponents. The four patterns are transcribed in [patterns.py](../scripts/patterns.py). All eleven exact signed roots are separately proved in [Parallel27.lean](../lean/Parallel27.lean) from the R16 grid and [actual mass lemmas](../lean/CellMass27.lean). The six formal sector proofs discharge the extra mass predicate wherever necessary. The eight remaining sectors do not require that predicate.

## Propositional termination and checks

Assume all literals of an added clause false. At each indicated premise all but one literal must be false, so the remaining literal is forced. The last premise must have every literal false. This reverse unit propagation proves the addition. [rup_check.py](../scripts/rup_check.py) checks literal indices, signs, non-tautology, premise order, every propagation, the final conflict and the empty last conclusion. The arithmetic pass separately validates each root against its actual literals. A wrong diagnostic label cannot justify a step.

The 28 retained traces have 64,632 roots, 398,207 additions and 16,626,531 premise references. The additional pair \((3,3)\) is excluded by the historical theorem. The [sector manifest](../evidence/sectors.json) records each digest and each rule count. The two linear subcounts partition the linear total.

The review-side cone computation is a second check at exactly 18, with no diameter cut. The provided script enumerates 36 pairs using positive rays of the homogeneous order constraints. Its eight surviving geometric tables, checked again against the actual signed root clauses, occur in four reversal pairs. Each violates a real-weight root, as recorded in [controls.json](../evidence/controls.json). They are candidate support and unit patterns only. This independent test is not a premise of the RUP proof. The positive controls include shifted labels at enormous gaps. Negative controls change a root sign, remove the final refutation hints and present a feasible arithmetic system. Each must be rejected.
