# Seventeen occupied exponents

Let \(F=AB\) be a binary polynomial over the reals with monic nonnegative factors. Strip lowest powers using the R16 reduction. In a hypothetical unfair product neither factor can be binary, by the binary cofactor theorem. Let \(r,c,s\) denote the support sizes of \(A,B,F\). Each factor has at least three terms; its occupied coefficients are in \((0,1]\) and the two endpoints are one. Write \(r\le c\) by interchanging factors. R16 proves \(s\ge r+c+2\). For \(s\le17\) the additional diameter inequality \(s+2\ge c+2r\) leaves the following sizes.

| \(r\) | \(c\) inclusive |
|---|---|
| 3 | 3–12 |
| 4 | 4–11 |
| 5 | 5–9 |
| 6 | 6–7 |

There are 25 unordered cases. For \(3\times3\) the prior structural argument works at every degree and every support size. The remaining 24 cases have real-clause resolution certificates at cap 17. The established support-16 result discharges all smaller products immediately in the final statement.

## Kernel proof

Use a grid whose row and column coordinates are the exact occupied natural exponents \(x_i,y_j\) and whose weights are the actual positive real coefficients \(a_i,b_j\). The rank of \(x_i+y_j\) in the occupied output powers lies between 0 and \(s-1\). The hypotheses of every grid lemma follow from the real-polynomial reduction. In particular a unit–unit cell is alone in its class; every cell involving a nonunit needs a partner; equal ranks identify actual equal sums. Two two-cell classes with masses \(x+y\) and \(xv+uy\), where \(x,y>0,\ u,v<1\), cannot both have mass one.

The root clauses in each retained certificate encode endpoint weights, support ranks and monotonicity, collisions, exact integer relations, or these real-weight obstructions. Each root has an individual Lean derivation about an arbitrary such grid. The subsequent unit-propagation hints build ordinary proof terms from prior clauses, ending in False. Lean does not take a solver verdict or a Python enumeration as a premise. The output inventory binds every certificate digest to its modules, generated source, root counts and checked objects. The same public R16 checked prover handles the resolution logic. For \(3\times12\), constructing the finite product of excluded partners directly removes an elaborator timeout in a long disjunction.

## Separate enumeration at exactly seventeen

The second route begins with all 30 sizes from the R16 symmetric inequality, even those the diameter bound can exclude. Fix which positive cells have unit row and column, with endpoint weights one and at least one fractional weight on each side. Distinct unit–unit cells require distinct classes. Along any increasing lattice path each cell meeting a fraction has a new rank, disjoint from all unit–unit classes. The resulting bound leaves 406 flags. At the first fractional coefficient of either factor only the two axis cells can occur: any other occupied pair there would consist of smaller units and saturate the class. Both first fractional exponents must therefore agree and both cells form the complete class. Reverse both factors for the last analogous pair.

Process classes in increasing order using the minimal unprocessed cells in the product partial order. Each permitted class consists of a single unit–unit cell or at least two cells containing a fractional weight. Rank and path bounds ensure that exactly seventeen classes are used. Introduce sixteen positive gaps between consecutive occupied sums, starting at zero. The ranks of the two axis cells determine the coordinates of each internal cell, forcing linear equalities on the gaps. A nonzero entrywise nonnegative linear combination of the equality rows contradicts positivity. Direct elimination prunes prefixes; the remaining terminal systems carry explicit integer dual multipliers or a positive integral gap vector. Every enumerated table is checked against its entire sum grid.

The replay visits 758,819 prefixes; 1,764,628 proposed extensions have a direct positive-gap obstruction. There are 2,293 terminal uses of a nonnegative combination, and two positive terminal uses. In total 1,995 distinct terminal systems are checked. For each of the two positive gap systems the equality matrix has exact rational rank 15 out of 16. Its primitive positive generator fixes the ordered coordinates up to dilation. Rational Gaussian elimination in scripts/controls.py checks this additional description.

| Primitive supports \(X;Y\) | First complete class | Second complete class |
|---|---|---|
| \(\{0,3,5,7\};\ \{0,3,5,6,9,11,13,15\}\) | \(a_3+b_3=1\) at 3 | \(a_3b_5+a_5b_3=1\) at 8 |
| \(\{0,2,4,7\};\ \{0,2,4,6,9,10,12,15\}\) | \(a_2+b_{10}=1\) at 17 | \(a_2b_{12}+a_4b_{10}=1\) at 14 |

The symbols \(a_i,b_i\) in this table are indexed by the primitive exponents. Only the endpoints carry unit weights. Each second sum is strictly less than the first. Thus both geometric types are impossible with actual weights. The second type reflects both supports at their own degrees. This route uses exact external computation with a replayable completeness argument; the separate grid-resolution proof supplies the kernel theorem.

For exactly seventeen occupied positions, fairness gives \(17=F(1)=A(1)B(1)=|\operatorname{supp} A|\,|\operatorname{supp} B|\). Primality forces one factor to be a single monomial \(X^j\). Consequently a uniform distribution on any seventeen-element integer set cannot have two nonconstant independent integer summands. The probabilistic reading also uses the generating-polynomial equivalence from R01. The conclusion about factors uses no upper bound on the exponents and permits initial zeros.

For a positive boundary test, \(\{a+iM:0\le i\le15\}\cup\{a+16M+1\}\) has seventeen elements for arbitrary \(a\ge0,M\ge2\). The eighteen-term case remains outside this theorem. A weighted sum with a negative factor coefficient, or an abstract grid failing the coefficient equations, supplies no counterexample.
