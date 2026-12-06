# Boundary checks and competing proof routes

## Actual coordinates at \(r=2a\)

At the coincidence \(kr+2a=(k+1)r\), counting both sites would count a coefficient twice. The proof compares the reversed first tower. An additional single-direction check was carried out on exact integer prefixes as follows. For \(Z=P-1\), put \(M=[X^{3a}]Z^2B\), and let \(T\) be the trace of \(u\). One has \(b_a=0,\ b_{2a}=1-u,\ b_{3a}=u\), and \(f_{3a}=1\). Expanding \(ZF\) and \(Z^2F\) using the actual product gives
\[
 [X^{3a}]ZF=[X^{3a}]Z^2F=1+M,\qquad [X^{3a}]Z^3F=1 .
\]
For \(ZF\), the mass of \(ZB\) at \(3a\) is \(1-u\), and \(u[ X^a]ZB=u\). For \(Z^2F\), three copies of the least positive exponent give the only \(Z^3B\) contribution. The leading normalized coordinates of \(b_{nr}, b_{nr+a}\) are \(1,-n\). On reducing modulo the monic minimal polynomial, their normalized coordinates at degree \(n-1\) become
\[
 1+\binom n2-T,\qquad
 1+\binom n2 M-\binom{n+1}3-n(1-T).
\]
Indeed the first next coordinate before reduction is \(1+\binom n2\). For the second, \([X^{3a}]F/P^n=1+\binom n2(1+M)-\binom{n+2}3\). Dividing the degree-\(n-1\) coefficient by its sign changes a contribution from degree \(n\) by minus its normalized coefficient times \(T\). This agrees with the reviewer's \(D_{2a},D_{3a}\) formulas. These two reduced-coordinate checks and the single-direction \(5a\) mass argument are recorded as supplementary calculations. The kernel proof of the global bound uses the opposite first tower.

The reviewed \(5a\) argument uses nonnegativity and a binary product at a later row to give \(M\le1\). Prefixes ending at \(3a\) alone allow \(M=2\). The independent controls include 162 evaluations with this value. They are local words at two trace values and several degrees. They demonstrate precisely the extra input needed for the \(5a\) deduction. [Reviewer’s mass calculation](../review/Green28-R25-resonance-mass.txt) · [Exact controls](../evidence/controls.json)

## Scope of the computations

The local overlap check enumerates binary product prefixes for \(2\le a\le4,\ a<r\le2a\), with a range restriction tested at both endpoint evaluations of the affine cofactor prefix. This constructs a reproducible test subset. For 199 admitted prefixes and seven levels each, it checks the two signed-normalized coordinates by exact division. The split is \(80,41,8,70\) for \((e,z)=(0,0),(0,1),(1,0)\) in the open interval and then exact contact. Additional tests at exact contact give 1,062 two-read checks counted by mass \(M=0,1,2\). Negative exponents always read zero.

A second local calculation uses integer-polynomial division coefficient by coefficient at \(3\le r\le14,\ r<d<2r,\ 3r\ne2d\). It imposes the short word constraints and tests all four possible highest indices \(j\). There are respectively 588, 588, 532, and 266 layer checks. A constructed word may have signed cofactor coordinates and need not extend to a binary product with admissible real factors. The quantifiers over all actual real factors are discharged by the Lean row identities. [Replay script](../scripts/controls.py)

Both independent programs supplied by the reviewer were replayed and their JSON results matched. The three-column checks cover 252 second-unit words, 481 four-unit words over 14 layers each, and 406 shifted ternary words with 3,248 higher-coordinate reads and 406 fourth-layer comparisons. The second program covers 258 signed quartic norm-ratio rows, 584 leading-coordinate checks, and 351 rational positivity tests. The supplied cubic-difference routes handle special distributions of units. The kernel proof for masks with an early unit works directly by orientation and the shared norm prefix. [Three-column checks](../review/Green28-R25-three-columns-controls.json) · [Cloud-argument checks](../review/Green28-R25-cloud-controls.json)

## Outstanding boundaries

The proof leaves the possibility \(q=3n-5\) when \(n\ge5\). In an open overlapping direction the weak subcase is \(e=0,z=1\), where the degree-two leading coordinate can coincide with the first base value. In the trinomial argument \(j=3\) requires a separate fourth-layer read. At the quartic endpoint \(t=3a\) there remains the case \(P_{2a}=0,\ q\ge10\). The signed row comparisons prove necessary restrictions there. They give neither an example nor an exclusion for that endpoint. The project still distinguishes these conditional bounds from fairness of all binary polynomials of a specified support size.
