# From the eight grids to all supports of size at most eighteen

This is an account of the R27 argument and its R28 formal completion. The mathematics of the reduction and the eight input traces are inherited from the local R27 commit `7bf42489cc702c4dea65299e03852b3a15518f88`.

## Statement

Let \(F\in\mathbb R[X]\) have coefficients in \(\{0,1\}\), and let the number of nonzero coefficients be at most eighteen. In any identity \(F=AB\) with \(A,B\) monic and coefficientwise nonnegative over \(\mathbb R\), both factors have coefficients in \(\{0,1\}\).

The hypotheses permit initial zeros and arbitrary gaps. The zero polynomial is fair vacuously since a monic product is nonzero. A monic constant factor is 1.

## Reduction used as an existing theorem

For a nonzero product strip the lowest powers of \(X\) from both factors. This preserves support sizes and the property of having a fractional coefficient. Each coefficient is at most 1 by pairing with the other leading coefficient. The new constant coefficients multiply to 1, so both are 1. If one factor is binary, successive coefficient comparisons from the constant term show that the other has integer coefficients, hence is binary too.

In a counterexample order the two supports with sizes \(r\le c\), positions \(x_i,y_j\), and weights \(a_i,b_j\) all positive. Write \(s=|\operatorname{supp}F|\). Every occupied sum has mass
\[
  \sum_{x_i+y_j=z}a_i b_j=1 .
\]
In particular a pair of unit entries is isolated. Every cell with a fractional weight needs another representation of its sum. The sum rank is its zero-based position among the \(s\) occupied sums. The construction of this real grid, including all weight restrictions used below, is R16's `gridOf`.

The proof of R27's `fair_of_eight_sectors` includes the following reductions. The imported single-fraction estimate `single_support_bound` gives at least 19 product terms if either side has only one fractional position. R27 also contains a stronger bound of 20 in a separate module, outside this dependency chain. With at least two on each side, the first fractional contact and its counterpart at the other end account for a total loss of at least two in \(A(1)+B(1)\) from the size sum \(r+c\). Thus \(4s\le(r+c-2)^2\). The R16 bound through sixteen gives \(r+c\ge11\). The earlier four-row certificates then give \(r\ge5\). Folding at the larger diameter gives \(2r+c\le s+2\le20\). Together these bounds leave \(r=5,\ 6\le c\le10\), or \(r=6,\ 6\le c\le8\). R28 applies the existing theorem to a proof of this exact residual predicate.

## Why these eight finite proofs suffice

Fix any of the eight sizes and suppose such a grid exists with \(s\le18\). Evaluate each proposition in the trace in that grid. The atoms are assertions \(a_i=1\), \(b_j=1\), equalities of two cell sums, and lower bounds on sum ranks. They impose no upper bound on the integer exponents. The underlying clauses have formal proofs for this grid. For example, a monotone path before and after a cell gives
\[
 i+j\le R_{ij}\le i+j+19-r-c .
\]
Order comparisons, equality of ranks, incompatible linear relations between exponents, first and last contacts, and the grid's exact two-class weight implication are used where specified by the R27 trace. There is no assumption that all abstract assignments are realizable.

Represent a clause \(L_1\lor\cdots\lor L_m\) by a function from the signed opposites of all \(L_i\) to False. The empty clause has conclusion False with no literal arguments. To prove a derived clause, assume its opposites and follow the specified previous clauses. With one literal unassigned, assume its opposite as well, obtain False, and infer the literal by negation introduction or classical contradiction. The last referenced clause has all its literals refuted. Applying its proof finishes the implication. Induction over the trace therefore yields False for the actual grid. The same reasoning works for any real weights meeting the grid hypotheses.

The R28 term generator represents this induction explicitly. For \(d\) available proof slots after the three fixed binders \(s,G,\mathrm{cap}\), slot \(i\) (one-based) is bound variable \(d-i\). In the body of a fresh opposite assumption it is \(d+1-i\), with variable zero for the new assumption. A final application has no hole. Each local proof is a let-binding. A declaration gives its type independently from its derivation, and Lean checks the value against that type. Changing a reference to a different in-range slot is tested in the [negative control](../evidence/negative/Rejected28.lean.txt).

The eight empty clauses prove `Green28R28.tail_closed`. Applying R27's reduction proves the statement without any finite-computation hypothesis. See the [assembly](../lean/Eighteen28.lean). The Python replay provides an independent check of the literal instructions. It does not supply a proposition to Lean.

## Consequences

Every occupied pair of the two binary factors contributes 1. Consequently the map \((i,j)\mapsto i+j\) on their supports is injective, and evaluation at 1 gives \(s=rc\). For \(s=18\) and \(r\le c\), \(r^2\le18\), so \(r\le4\). The only divisors in this range are \(1,2,3\). The resulting pairs are \((1,18),(2,9),(3,6)\). All occur. For \(rc=18\), take
\[
 A=\sum_{i=0}^{r-1}X^i,\qquad B=\sum_{j=0}^{c-1}X^{rj}.
\]
Euclidean division gives one representation for every exponent from 0 through 17. Necessity and injectivity are Lean corollaries. These elementary examples are supplied here on paper.
