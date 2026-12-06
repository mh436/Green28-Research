# Reversing just one factor preserves two coefficient sums

Let \(A,B\) be real polynomials, \(d=\deg A\), \(e=\deg B\), \(F=AB\) and \(G=A^*B\), where \(A^*=X^dA(X^{-1})\). Write \(f_i=[X^i]F,\ g_i=[X^i]G\). Use width \(d+e\) for both coefficient vectors even if a reversal removes leading zeros.

For a polynomial \(P\) supported in \([0,N]\), use the fixed-width reversal \(P^{*N}\). The coefficient at \(N\) of \(PP^{*N}\) is precisely \(\sum_{i=0}^N [X^i]P\, [X^{N-i}]P^{*N}=\sum_{i=0}^N([X^i]P)^2\). Fixed-width reversal of a product is multiplicative when the widths are added. Consequently
\[
 GG^{*(d+e)}
   =A^*B\,A B^{*e}
   =AB\,A^* B^{*e}
   =FF^{*(d+e)} .
\]
Taking the coefficient at \(d+e\) proves equality of the squared sums. Evaluation at one gives \(G(1)=F(1)\) since reversing \(A\) permutes its coefficient vector. Subtraction yields
\[
 \sum_{i=0}^{d+e}(g_i^2-g_i)
 =
 \sum_{i=0}^{d+e}(f_i^2-f_i).
\]
For binary \(F\) the right hand side vanishes term by term. This proof uses arbitrary real inputs and requires neither factor to have a nonzero constant term. [Lean module](../lean/FlipEnergy20.lean)

The equalities hold for arbitrary nonbinary \(G\). Deducing that \(G\) is binary requires a separate arithmetic argument, since a real number strictly between zero and one contributes a negative term. The review-side golden-word response proposed applying the total-real trace inequality to this zero sum. In the quadratic branch the coefficient ring is an order \(\mathbb Z[u]\) and the integer discriminant gives an elementary proof of that inequality.
