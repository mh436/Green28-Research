# Counting occupied output exponents

All polynomials below have real coefficients. A binary polynomial is a polynomial whose coefficients belong to `{0,1}`. Fairness quantifies over every factorization into two monic polynomials with nonnegative coefficients. Write $S(P)$ for the finite set of exponents with nonzero coefficient.

## Reduction to ordered supports

Suppose $F=AB$ is binary. Each positive weight of $A$ contributes its full value at the sum of its exponent with the highest exponent of $B$, whose coefficient is one. All other contributions are nonnegative, so the weight lies in $(0,1]$. The same bound holds for $B$. Monic factors exclude a zero product. Strip the lowest monomial from each factor. Their product is the original output translated by the sum of those two lowest exponents. Translation preserves support cardinality, all weights, and binarity. Both new constant terms are positive. Their product is one, so each is one. If either normalized factor is binary, the previously verified cofactor lemma gives binarity of the other. This includes constant factors. Shifting back preserves binarity.

In a counterexample list the positive exponents as $x_0<\cdots<x_{r-1}$ and $y_0<\cdots<y_{c-1}$, with respective weights $a_i,b_j$. Swap factors to make $r\le c$. Each has a fractional interior weight and unit endpoints, hence $3\le r\le c$. Every cell $(i,j)$ has positive mass $a_i b_j$ at its sum. Conversely an occupied sum must have an occupied pair by the coefficient formula. The strictly increasing list of distinct sums indexes the output support. Only membership of occupied sums, strict order of their ranks and the bound on their number are required in the formal reduction.

Every class has total mass one. A unit–unit cell excludes any other cell there. A cell involving a fractional weight needs a second cell, because its own positive mass is less than one. Distinct cells with equal sums have strictly opposite coordinate order. These claims quantify over all positive real weights. The proof of `gridOf` uses the real convolution formula to obtain both the possible partner and saturation. `fair_of_grids` passes a counterexample of any degree to this model.

## Two classes excluding fractional weights

Suppose a complete class consists of a cell of weight $x$ times a unit and a unit times $y$, and another complete class has the two weights $xv,uy$ with $0<x,y$ and $u,v<1$. The equations give $1=xv+uy<x+y=1$. A finset antidiagonal with the two cells erased has zero residual sum. This gives `coeff_two_cells` and transports the argument from original exponents to occupied indices. No exponent size or common scaling of the two supports is assumed.

The first surviving flag table in the review evidence has representatives $\{0,5,7,8,9\}$, $\{0,5,7,8,10,11\}$. The occupied pairs at 5 are $(5,0),(0,5)$, and at 12 they are $(5,7),(7,5)$. In the reverse table the classes at 12 are $(1,11),(9,3)$, and those at 7 are $(1,6),(4,3)$. These are integer realizations of rank tables. Their internal real weights cannot give binary products. The two instances use opposite directions of the same strict inequality.

## Counting paths and unit pairs

Let $U,V$ be sets of unit positions. Their product gives $|U||V|$ different occupied sums. The sums of fractional cells on any monotone lattice path are strictly increasing and disjoint from them. More generally any set $D$ of such cells on which the sum map is injective gives
$$
                 |U||V|+|D|\le |S(F)|.
$$
In `Grid.unit_chain_bound` the witness is an arbitrary finite set $D$. It is enough to verify injection on the union, using saturation at any unit pair. Maximizing the number of fractional cells on a monotone path is a two-predecessor recurrence. Applied to cap 16, it leaves 254 of the review's 17,805 initial masks. That count comes from `scripts/chain_counts.py`. The certificate search for the main result runs independently of this screening.

There are always at least $r+c+1$ different sums when $r,c\ge3$ and all four corner cells are unit pairs. Traverse the second column and the last row along a path from $(0,0)$ to $(r-1,c-1)$ that omits the two opposite corners $(0,c-1),(r-1,0)$. Its $r+c-1$ sums are strictly increasing. Each omitted corner contributes its own uniquely represented sum. The proof of `Grid.two_extra` gives an injection by indexing these cells. Thus a counterexample with at most 16 occupied output powers would have $r+c\le15$. Exactly 30 ordered size pairs with $3\le r\le c$ survive that dimension bound.

## A second count when the preceding bound is tight

The following argument was suggested by a project API mathematics review. We give its independent rank formulation. Delete the ranks of the two opposite unit corners. Every remaining vertex lies on a maximal monotone path avoiding the corners. To see this by induction, at any remaining noninitial vertex take the preceding vertical step if it exists and its starting vertex is allowed. Otherwise take the preceding horizontal step. The inequalities $r,c\ge3$ exclude simultaneous obstruction. Reverse the argument for the suffix. Ranks in the shortened ordered set increase strictly on these paths. If the original number of classes were $r+c+1$, the shortened set would contain exactly $r+c-1$ ranks. The rank of each allowed vertex $(i,j)$ would therefore equal $i+j$, its path index.

Write $R=r-1, C=c-1$. In every elementary square, comparison of the two off-diagonal vertices gives $x_{i+1}-x_i=y_{j+1}-y_j$, except possibly at $(i,j)=(0,C-1),(R-1,0)$. If $R\ge3$, the interior gap $x_2-x_1$ equals the first and last column gaps. The lower-left square also identifies the first row and column gaps. If $C\ge3$, the interior column gap $y_2-y_1$ equals the first and last row gaps, and the upper-right square identifies both last gaps. In either case $x_1-x_0=y_C-y_{C-1}$, contradicting uniqueness at $(0,C)$. For $R=C=2$, the first gaps agree and the last gaps agree, so the two opposite corners coincide in sum. This proves $s\ge r+c+2$. The 30-sector finite proof uses the weaker $r+c+1$ count.

## Independent finite formulas

For a fixed size introduce a unit predicate for each occupied coordinate and a predicate for equality of the two actual sums of each incomparable pair. The larger searches also use predicates $h\le\rho(x_i+y_j)$, where $\rho$ is the rank in the ordered output support. Saturation and the partner rule give initial clauses. The first fractional exponents coincide, as do the distances of the last fractional exponents to the two respective top exponents. For example, a strictly smaller first fractional exponent would have a partner with two earlier unit weights, saturating that sum. `Grid.first_contact` and `Grid.last_contact` implement both directions. Monotone successor steps give
$$
 i+j\le\rho(x_i+y_j),\qquad
 \rho(x_i+y_j)+r+c\le s+1+i+j.
$$
The second inequality follows by continuing to the opposite corner. An equality between actual sums preserves every rank threshold. Conversely two ranks with the same exact value have equal sums. When a threshold is forced true or false, the proof inserts the relevant inequality.

During proof discovery a SAT model chooses candidate equalities. Linear arithmetic over strictly increasing exponents can refute an inconsistent conjunction or force an equality assigned false. Each retained arithmetic clause is proved again on the actual natural exponents in Lean. A realizable 5 by 6 model can instead supply a two-class weight exclusion, proved on the actual real factors. The trimmed reverse-unit-propagation derivations refer only to proved clauses. Python chooses the hints. Every implication ultimately has an ordinary Lean proof term. The compact emitter constructs checked theorem declarations and never derives a mathematical proposition from an external exit code. The $(3,3)$ case has a direct proof: the interior–interior cell needs a mate, while the two opposite eligible corners are saturated. The final assembly exhausts integer sizes using $3\le r\le c$ and $r+c\le15$.

The reviewer's independent algorithm orders entire equal-sum classes by frontiers of the rectangular grid and checks signed obstructions on the positive differences of consecutive sum values. This offers a second certificate representation. Its finite replay and counts are recorded separately from the kernel proof.
