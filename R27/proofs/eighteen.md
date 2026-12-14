# Fairness through eighteen occupied powers

**R27 local theorem, computer-assisted.** Let \(A,B\in\mathbb R[X]\) be monic with nonnegative coefficients. Suppose that \(F=AB\) is binary and \(|\operatorname{supp}F|\le18\). Then both factors are binary. The proof below uses an exact finite certificate. Its Lean reduction ends with eight explicit grid sizes. See [the certificate argument](certificate.md) and [the formalization record](../LEAN_VERIFICATION.md).

## From real products to finite grids

Strip the lowest powers of \(X\) from the factors. This merely translates each support. The highest coefficient on the opposite side is 1, so each coefficient is at most 1. The new constant coefficients are positive with product 1, hence both are 1. If one factor is binary, its constant term lets us recover the coefficients of the other recursively as integers, all between 0 and 1. This covers constant factors. The zero output admits no monic factorization and is fair vacuously.

Take a counterexample and write its two ordered supports as \(x_0<\cdots<x_{r-1}\) and \(y_0<\cdots<y_{c-1}\), both starting at zero. Order the factors so \(r\le c\). Write \(a_i,b_j\) for the positive coefficients, \(S=X+Y\) for the support sumset and \(s=|S|\). Here \(X,Y\) denote sets of exponents. Every sum class has exact mass
\[
 \sum_{x_i+y_j=z}a_i b_j=1.
\]
Consequently each unit pair is alone, and a cell touching a fractional entry has a partner. A partner crosses the first cell in the two support orders. Both factors have an interior fraction, so \(r,c\ge3\). No bound on \(\max S\) is imposed.

Two historical bounds apply.

1. R16 gives \(r+c+2\le s\) in a nonbinary grid ([CornerEquality](https://github.com/mh436/Green28-Research/blob/51c634d264b8337af2914ee9cb5fcb51847a01aa/R16/lean/CornerEquality.lean)). After deleting the two isolated off-diagonal corners, a monotone path gives \(r+c-1\) ranks. In the equality case every surviving cell must have reduced rank \(i+j\), by paths through it from both ends. The adjacent surviving diamonds force the missing corner equality with another occupied cell, or equality of the two off-diagonal corners in the smallest case. Either violates isolation.
2. R17 gives \(c+2r\le s+2\) ([DiameterFold](https://github.com/mh436/Green28-Research/blob/51c634d264b8337af2914ee9cb5fcb51847a01aa/R17/lean/DiameterFold.lean)). Equal diameters would collide at a unit pair. For the larger diameter \(D\), call its support \(P\) and the other \(Q\). Reduce \(P\setminus\{D\},Q\) modulo \(D\). The zero sum is unique by saturation at \(D\). The historical unique-representation inequality gives at least \(|P|+|Q|-2\) residues. Each \(y\in Q\) contributes two lifts \(y,D+y\). Hence \(s\ge |P|+2|Q|-2\ge c+2r-2\), independent of which side has the larger cardinality.

The resulting 29 pairs consist of \(r=3,4,5,6\) and respectively \(r\le c\le13,12,10,8\). R16 excludes \((3,3)\) directly. The archive contains an exact grid proof for **each other pair at cap 18**, including the pairs also eliminated analytically below.

## An independent analytic reduction

Use \(q\) for the number of distinct strictly fractional coefficients on the side opposite a sole fractional position. The [contact argument](contact-count.md) gives \(s\ge\max(20,q+10)\) in that situation. Thus both factors here have at least two fractional positions. This uses R26's ten-value theorem, its hypotheses preserved. None of the 28 direct grid computations needs this step.

Consider the smallest exponent \(t\) at which either side has a fraction. An interior pair at sum \(t\) would have two smaller positive exponents and be a unit pair. It would collide with the fractional axis contribution. So only the axes contribute, and both do, with fractional weights adding to 1. Apply the same argument after reversing each factor through its own degree. These two reads use distinct positions on each side. The total loss from setting every occupied weight to 1 is therefore at least 2. This proves the unrestricted two-end estimate
\[
 A(1)+B(1)\le r+c-2,\qquad 4s=4A(1)B(1)\le(r+c-2)^2.
\]
If \(r+c\le10\), then \(s\le16\), contradicting the kernel-checked R16 theorem. Thus \(r,c\ge4\) and \(r+c\ge11\). This eliminates the eleven three-row sizes and four more sizes \((4,4),(4,5),(4,6),(5,5)\).

## Completion

Lean closes every four-row size still needed, \(c=7,\ldots,12\), directly from grid refutations. In the \(c=9\) sector we use the additional mass facts proved for the actual grid. For the remaining eight pairs
\[
 (5,6),(5,7),(5,8),(5,9),(5,10),(6,6),(6,7),(6,8)
\]
the standard-library checker verifies the root clauses and every implication of the stored proof, ending with the empty clause. These eight proofs require only the R16 grid properties. In particular the real two-class exclusions among them are consequences of the grid field `two`. This is the external finite step in the short proof. The full 29-pair route offers a cross-check independent of the analytic cuts. The two routes share the same remaining eight traces.

The contradiction proves fairness. Reinsert the stripped powers. In probability language shift each integer support to start at zero, and divide each probability polynomial by its leading coefficient. Independence gives the product, whose occupied coefficients equal its leading coefficient before scaling. The theorem forces each normalized factor to have constant positive weights on its support. Conversely normalizing binary products at 1 gives the equivalent probability question. With exactly 18 attainable sums the binary factors have unique pair sums. Their unordered sizes are therefore \((1,18),(2,9),(3,6)\), all attained by taking consecutive labels on one side and the corresponding multiples on the other.
