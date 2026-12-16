# From the original product to the 25 obstructions

**Claim.** If a real polynomial \(F\) has coefficients in \(\{0,1\}\) and at most 23 occupied exponents, every factorization \(F=AB\) into monic, coefficientwise nonnegative real polynomials has both factors binary. For 19 or 23 occupied exponents a factor must be a power of \(X\), possibly \(X^0\).

This is a computer-assisted proof. The discrete covering step is external, as detailed in [geometry.md](geometry.md). The transfer from that statement, including both normalization and the real algebra, is checked in Lean. The zero polynomial cannot have such a monic factorization.

## Reduction

Remove the least powers of \(X\) in the two factors separately. This preserves support counts and the issue of binarity. Every factor coefficient is at most 1, by pairing it with the opposite leading coefficient in a product coefficient. The two new constant coefficients therefore equal 1 since they multiply to 1. If either factor is binary then the other is binary by coefficient induction from the constant term. At each step its next coefficient is the difference of a bit and a sum of products of earlier bits, and is in \([0,1]\). These arguments apply also when a factor has become constant.

In a counterexample let \(X,Y\) be the two normalized supports ordered by cardinality \(r\le c\), and \(U,V\) the positions carrying 1. Write \(s=|\mathrm{supp}(AB)|\). Nonnegativity gives exactly
\[
 \mathrm{supp}(AB)=X+Y,\qquad E_z=\sum_{x+y=z,\ x\in X,\ y\in Y} a_x b_y=1\quad(z\in X+Y).
\]
All summands are positive. A cell is alone in its class if and only if both weights are 1. Thus both supports have endpoints carrying 1 and each has at least one nonunit. The full search uses just these facts and \(19\le s\le23\), since R28 handles the smaller sizes. The grid path in [geometry.md](geometry.md) gives \(r+c<s\). This also provides a direct reduction to the larger enumeration without using any of the following size improvements.

### Smaller interface in the kernel

R29 excludes exactly one strictly fractional position on either side through 25 occupied exponents. Thus each side has at least two and \(4\le r\le c\). The two normalized polynomial degrees cannot coincide since then the two opposite unit corners would collide. The R27 diameter bound counts once the support of greater diameter and twice that of lesser diameter, with total at most \(s+2\). Ordering by cardinality can only decrease this weighted count, so \(2r+c\le s+2\).

By R27 the combined deficit is at least 2. The earliest fractional contact gives a pair summing to 1, and reflection gives another, disjoint on both sides because each side has at least two fractional positions. Hence
\[
 4s = 4 A(1) B(1) \le (A(1)+B(1))^2 \le (r+c-2)^2.
\]
This requires \(r+c\ge11\) for \(s\ge19\), and \(r+c\ge12\) for \(s\ge21\). These conditions define the 127 size triples in the kernel interface. For these triples \(r+c\le s+2-r<s\), so the larger search covers them. The code checks 228 of the 252 tables satisfy all these tighter cardinality and mask restrictions. It certifies the other 24 too.

## From a table to an actual equation

For a cell with zero-based support indices \(i,j\), start with the two letters \(i,r+j\). Delete each letter whose weight is a unit. The empty monomial is 1. A row is the **multiset** of the remaining monomials for the whole rank, including multiplicities. The row at rank \(k\) has value \(E_{z_k}\) for the \(k\)-th increasing sum, whatever the actual spacings. The two kinds of letters correspond to the disjoint sum of left and right exponents in [Fibers31](../lean/Fibers31.lean). Distinct letters are allowed to represent equal weights.

The array [patterns.json](../evidence/patterns.json) gives the 25 patterns and a link for every table. Within each size, index the tables starting at zero by concatenating the groups in the stored order. A link lists the ordered ranks and a variable-to-letter map. Extend that map beyond the listed variables by using its first letter. The comparison code reconstructs the full cells afresh and verifies multiset equality at each listed rank. This is a witness of the discrete predicate **Occurs** on every realization of the rank table. Multiplication and summation of the matched multisets transport the true convolution equations. [The transfer proof](../lean/Fibers31.lean) formalizes this argument.

## Algebra

For every pattern let \(w_i\) denote its real variables in \((0,1)\). For a sequence of rows with values \(E_i\), any polynomial combination of \(E_i-1\) must vanish. In 21 patterns the code forms an integer polynomial combination whose expansion pairs each negative monomial with a positive proper divisor. Multiplicity is respected. Each pair contributes \(M(1-N)>0\) for a positive monomial \(M\) and a nonconstant product \(N\) of strict fractions. Unpaired positive terms are also positive, and at least one positive contribution is present. Four further combinations yield positive integer constants. Every combination and strict sign proof occurs explicitly in [Basic31](../lean/Basic31.lean), [Weighted31](../lean/Weighted31.lean), [IdentityA31](../lean/IdentityA31.lean), [IdentityB31](../lean/IdentityB31.lean) or [IdentityC31](../lean/IdentityC31.lean).

For \(s=19\) only patterns 00 and 05 are needed. Pattern 00 asserts \(x+y=1=xz+yw\), impossible since \(xz<x\) and \(yw<y\). Pattern 05 asserts
\[
 w_0+w_1=w_2+w_3=w_1+w_2w_3=w_0w_4+w_3=1 .
\]
Thus \(w_0=w_2w_3<w_2=w_0w_4<w_0\). These two proofs deal with all 16 tables at this size.

Pattern 09 also shortens two original rational certificates. For the 23-term tables 14 and 27 its respective rank lists are \((20,13,10,9)\) and \((2,9,12,13)\). The corresponding letter lists are \((1,2,14,13,10,9,8,7)\) and \((2,1,5,6,9,10,11,12)\). In both orientations
\[
 E_0=w_0+w_1w_2+w_3,\quad E_1=w_1w_4+w_3,\quad
 E_2=w_0w_5+w_1w_6+w_7,\quad E_3=w_0w_6+w_1w_7 .
\]
Then \(w_6(E_0-E_1)+E_2-E_3=0\), whereas its expansion is
\[
 w_0w_5+w_1w_2w_6+w_1w_6(1-w_4)+w_7(1-w_1)>0 .
\]

### How the ten supplied polynomial certificates were checked

All ten were checked independently against original rows, including the two shortened above. In the supplied orientation put \(R_z=1-E_z\). If the supplier used simultaneous reflection, first reverse both axes about their maxima, retaining the full support order in reverse. Define recursively in increasing order
\[
 I_z=R_z-\sum_{\substack{x\in X,\ x>0\\ z-x\in Y\setminus V}}a_x I_{z-x}.
\]
At a fractional right axis \(z\), the constant left weight is 1, so \(I_z\) is the discrepancy between the recursively solved right coefficient and the true one. At every other occupied sum this formula gives the residual after substitution. In a polynomial combination of residuals, process multipliers in descending order. A multiplier \(H\) at \(z\) contributes \(-H\) to \(E_z-1\) and \(-a_x H\) to the indicated earlier discrepancies. Clear denominators and expand independently against the original complete rows. [proofdata.py](../scripts/proofdata.py) requires the result to be exactly the positive constant, also verifying a deleted positive cell changes the expansion.

After pattern reuse, eight tables require the four constant identities below. The other 244 use strict inequalities. Table identifiers are local to a given size.

| Pattern | Occupied size | Tables | Number of rows | Derived constant |
|---|---:|---|---:|---:|
| 20 | 22 | 38, 41 | 10 | 17 |
| 22 | 22 | 20, 21 | 12 | 26 |
| 23 | 23 | 76, 77 | 13 | 12 |
| 24 | 22 | 26, 27 | 17 | 31969 |

This exhausts the rank tables. Hence a counterexample would give an impossible row pattern. Equivalently the external covering statement supplies the hypothesis of **fair_through_23**. Once both factors are binary, every occupied coefficient has exactly one representation and \(s=rc\). A prime \(s\) forces a singleton support, and monicity makes that factor a power of \(X\). The [prime implication](../lean/Prime31.lean) itself has no size cutoff. The application at 19 and 23 uses the corresponding covering statement.
