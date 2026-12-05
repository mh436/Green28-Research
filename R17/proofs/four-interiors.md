# A four-interior certificate for six fractional positions

**Verification level.** Lean proves that any actual factorization with \(m\) fractional coefficients in the cofactor supplies the system below on exactly \(m-2\) indices. It also proves that excluding the system on four indices implies \(m\ge7\), allowing both original factors to have initial zeros. The four-index exclusion has an external exact certificate checked with standard Python. The unconditional kernel theorem in this release gives \(m\ge6\) and at least three distinct values.

Let \(I\) consist of all fractional columns except the leftmost and rightmost. Its weights \(w_i\) satisfy \(0<w_i<1\). For each \(i\in I\) there is a nonempty subset \(J_i\subseteq I\setminus\{i\}\) with \(u w_i+\sum_{j\in J_i}w_j=1\). Some nonempty \(E_0\subseteq I\) satisfies \(\sum_{j\in E_0}w_j=1-u+u^2\). These statements follow from full coefficients and endpoint inactivity. Also \(0<u<1\), and either \(u=1/2\) or an interior weight equals \(u\). The Lean definition InteriorSystem has exactly these assumptions. It gives a necessary condition that remains available for any larger interior.

When \(|I|=4\), call the weight equal to \(u\) the first, or choose any first index in the half case. For each row, the nonempty subset of its three other indices can be chosen in seven ways. This gives \(7^4=2,401\) labelled matrices \(C\). Define
\[
 D(T)=\det(TI+C),\qquad z_i(T)=\det((TI+C)_{\text{column }i\gets\mathbf1}),
 \quad W(T)=T D(T)-z_1(T).
\]
For each of 15 nonempty endpoint subsets put \(E(T)=(1-T+T^2)D(T)-\sum_{i\in E_0} z_i(T)\). The adjugate identity gives \(E(u)=0\), without assuming invertibility. The polynomial \(E\) is monic of degree six, so cannot vanish at \(1/2\). This leaves the marked case \(w_1=u\), with \(W(u)=0\).

The 36,015 labelled choices give 2,801 distinct ordered polynomial pairs \((E,W)\). The certificate supplies, for each pair, integer polynomials \(a,b\), an integer \(k>0\), and exponents \(e_j\ge0\) with
\[
                aE+bW=k\prod_j f_j^{e_j}.
\]
The factors \(f_j\) that are used are
\[
 T,\ T-1,\ T+1,\ T-2,\ T^2+1,\ (T-1)^2+1,\ T^2-T+1,\ T^2-T-1 .
\]
Every factor is nonzero on \(0<T<1\); the final factor is \(T(T-1)-1<-1\). Thus \(E,W\) have no such common root. Across all pairs there are 23 distinct exponent vectors in the certified products. This proves that no four-interior system exists. Along with the previously excluded \(m\le5\), the exact calculation gives \(m\ge7\).

**Independent replay.** Generation uses symbolic Laplace expansion, rational polynomial Euclidean division and denominator clearing. Replay computes each determinant by summing the 24 signed permutation products at seven distinct integers; seven values distinguish all the possible endpoint polynomials of degree at most six. For every certificate identity, replay checks both sides at more distinct integers than its maximum degree, verifies the factor whitelist and checks the half value. Every one of the 2,401 matrices is traversed in its labelled orientation. A corrupted Bézout multiplier is rejected. No real-root approximation, external computer algebra library or search solver is required. [Checker](../scripts/four_interiors.py) · [Recorded totals](../logs/four-interiors.json)

The kernel objects for the four-interior representation and conditional bound are separate from the exact polynomial certificate. The smallest case untouched by these combined arguments has seven fractional columns with at least three distinct values. R17 did not extend this enumeration to a five-column interior.
