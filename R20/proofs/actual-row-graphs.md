# Reading a finite translate graph from real convolution

Normalize a monic nonnegative real factorization by removing both lowest monomials. Write \(A=\sum_{i\in U}X^i+uX^t\), with \(u\) its only fractional weight. Let \(\beta_y\) be the actual \(B_y\) extended to all signed indices by zero. Put \(D=U-t\). A column \(x\) contributes through an ordinary unit row to center \(y\) exactly when \(y-x\in D\). Each such pair specifies the unique unit index \(t+y-x\). In particular, equal numerical weights at different indices count separately. The finite integer set of sites with a given nonzero fractional weight is obtained by filtering the support of \(B\), then casting its exponents to integers. This gives the exact correspondence between predecessor cardinalities and the counts in R19's signed row theorem. See RowSets20.lean.

Let \(i,j,k\) be the numbers of ordinary occurrences of \(u,v=1-u,w\) at a fixed center. When the center is positive or there is an ordinary fractional weight, the output is 1 and every ordinary unit is excluded. Otherwise all ordinary fractional counts vanish. On the former rows let \(x=X+Yu\) be the central coefficient in the integral quadratic basis. For \(w=a+cu,\ u^2=Tu-N\), the complete row has
\[
 j+ak=1+YN,\qquad i+(a+c)k=1-X+Y(N-T).
\]
These coordinates permit zero centers. A zero center with an ordinary unit has no other positive term.

For family II with \(K=3\), the basis gives \(u^2=2-2u,\ w=-2+3u\). The positive ordinary multisets are

| Center | Full ordinary possibilities |
|---|---|
| 0 | empty, one unit, \(u+v\), or \(3v+w\) |
| 1 | \(v\) |
| \(u\) | \(v+w\) |
| \(v\) | \(3v\) |
| \(w\) | \(v+3w\) |

For arbitrary \(K\ge3\) in II the count of ordinary \(u,w\) is \(1-X\). At \(w\) this count is \(K\), and \(j=1+(K-1)(k-K)\). Nonnegative \(i,j\) force \(k=K\). At \(u\), \(j=2-K+(K-1)k\) forces \(k\ge1\). At every other center outside the \(w\) sites the ordinary \(u,w\) count is at most one. Thus all \(K|W|\) possible edges from \(W\) into \(E=R\cup W\), according to the cube bound, would be consumed just by \(W\) centers, while an actual \(u\) center requires another edge.

In I put \(E=V\cup W\). At \(w\), \(j+k=K+1,\ i=(K-1)(k-K)\), hence \(k\ge K\). At \(v\), the alternatives are \(v+w\) and \((K-1)u+2w\). Outside \(E\), \(j+k\le1\). Every \(v\) site therefore needs a \(w\) ordinary partner, while the specific site \(t\) of value \(v\) cannot be an ordinary partner for any fractional center. This last assertion uses the first part of R17's inactive_ends theorem after converting the signed output and index back to its actual natural index fiber. One inactive source suffices to make the degree sum strict at \(K=2\). For \(K\ge3\), every terminal of a full cube receives \(K+1\) ordinary \(w\)'s by its \(K\)-fold faces. Thus the excess outgoing capacity beyond \(K|W|\) cannot exceed the number of \(w\)-centers with \(K+1\) ordinary \(w\)'s. The required incoming \(W\)-edges into \(W\) alone exhaust that bound, leaving the \(v\) center unsupplied.

The two incidence conclusions apply to signed supports in the original infinite lattice. The only finiteness used is the actual finiteness of each polynomial. The cube argument acts on integral exponents and allows equal sums of different subsets. The lists above describe necessary complete local rows, without giving a polynomial factorization realizing any listed spectrum.
