# Fairness over a totally real coefficient field

Let \(K\) be a number field such that every complex embedding of \(K\) has real image. Fix an embedding \(\iota:K\hookrightarrow\mathbb R\). Let \(A,B\) be monic, coefficientwise nonnegative real polynomials with binary \(AB\). If every coefficient of \(A\) lies in \(\iota(K)\), both \(A\) and \(B\) are binary. Swapping the factors gives the other orientation.

The product is a monic integer polynomial. Every coefficient of either monic divisor is an algebraic integer. For example its roots are algebraic integers, and its coefficients are elementary symmetric functions of those roots. Lean uses the monic divisor theorem for the integral closure and transports integrality through the injective map \(\iota\). Thus the coefficients of \(A\) actually belong to \(\iota(\mathcal O_K)\). Strip the first powers of \(X\). The first remaining coefficients are units equal to one, since each coefficient is bounded by one and their product is one. Integer power-series division at the constant term shows that the normalized \(B\) has coefficients in the same order.

For \(x\in\mathcal O_K\), \(2x-1\ne0\): otherwise the rational number \(1/2\) would be integral over \(\mathbb Z\). Its integer norm therefore satisfies
\[
 \prod_{\sigma:K\hookrightarrow\mathbb C}(2\sigma(x)-1)^2
 =N_{K/\mathbb Q}(2x-1)^2\ge1 .
\]
The embeddings in this equation have real image. For the normalized \(A,B\), write \(G=A^* B\). Reversing \(A\) preserves both the sum of coefficients and the sum of their squares, so \(\sum_jg_j(g_j-1)=0\). The same equality holds in each embedding. For every \(g_j\), apply arithmetic–geometric mean to the positive numbers \((2\sigma(g_j)-1)^2\). Their average is at least one. On summing over \(j\), the embedded equalities force equality at every position. The equality condition forces all squares there to be one, in particular \(g_j\in\{0,1\}\). The R20 embedding theorem formalizes this step.

The degree-\(\deg A\) coefficient of \(AB\) is saturated by the leading term of \(A\) and the constant of \(B\). Hence \(A^*\) and \(B\) have no common positive exponent. In their binary product, induction over the first potentially nonbinary position forces both factors binary. Reflect back and restore the initial shifts. Constant monic factors are included.

The interface uses the standard Mathlib number field and real embedding predicates. No degree cap, integrality assumption, nonzero constant-term assumption or separate norm certificate remains in the caller's statement. See [StandardReal21.lean](../lean/StandardReal21.lean).
