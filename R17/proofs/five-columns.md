# Exclusion of a cofactor with five fractional columns

Let \(F=AB\) have binary coefficients and both factors be monic and nonnegative over \(\mathbb R\). Suppose \(A\) has a single coefficient \(u\in(0,1)\). In arbitrary degrees **\(B\) has at least six coefficients in \((0,1)\)**. Initial zero coefficients may be stripped and restored. The proof for at most four columns is in [the first reduction](single-fraction.md). The argument below treats exactly five.

Use \(U,t,J_z\) from the first reduction. Write \(d,e\) for the degrees of \(A,B\) after normalization. The least and greatest fractional exponents of \(B\) are \(t,l\), both with weight \(1-u\). Reflection gives \(e-l=d-t\). They are distinct since there are at least two different fractional values. For every fractional \(z\), neither endpoint belongs to \(J_z\). Indeed, membership of \(t\) would force \(z\in U\). Then \((z,0)\) is a unit pair colliding with \((0,z)\), which has positive weight and is distinct since \(z>0\). If \(a+l=t+z\) with \(a\in U\), the equality \(a+e=d+z\) collides a unit pair with \((d,z)\); here \(z<e\). Also \(z\notin J_z\) because \(t\notin U\).

Remove \(t,l\). For exactly five fractional positions there are three interior columns of weights \(a,b,c\). When \(u\ne1/2\), the first-positive-unit lemma supplies an interior column of weight \(u\). Name it \(a\). When \(u=1/2\), any interior column can be called \(a\). For each interior row the residual \(1-u w\) is positive and must be a sum of a nonempty subset of the other two weights. The endpoint residual \(1-u+u^2\) is a subset sum of \(a,b,c\).

## Three-variable elimination

Write \(w=(a,b,c)^\mathsf T\). Choose the zero-diagonal \(3\times3\) matrix \(C\) whose rows mark the partners. There are precisely \(3^3=27\) possibilities. The row equations give \((uI+C)w=\mathbf1\). For each endpoint subset \(e\in\{0,1\}^3\), compute in \(\mathbb Z[T]\)
\[
 D=\det(TI+C),\quad z=\operatorname{adj}(TI+C)\,\mathbf1,\qquad
 E=D(1-T+T^2)-e^\mathsf Tz,\quad W=TD-z_1 .
\]
Thus \(D(u)w=z(u)\) and \(E(u)=0\), including when \(D(u)=0\). The polynomial \(E\) is monic of degree five; in particular \(E(1/2)\ne0\) by the rational-root theorem. The finite Lean proofs also evaluate it directly at \(1/2\). In the remaining case \(a=u\), whence \(W(u)=0\).

For all 216 pairs \((C,e)\), including the empty subset, the monic polynomial \(\gcd(E,W)\) is one of
\[
 1,\quad T,\quad T-1,\quad (T-1)^2,\quad T(T-1),\quad T(T-1)^2,\quad T^2-T+1 .
\]
They have no zeros strictly between zero and one. The Euclidean algorithm yields an integer identity \(A E+B W=k\,\gcd(E,W)\), \(k>0\). Each generated Lean case proves the three adjugate identities and verifies these polynomial identities by ring normalization. Positivity of \(T^2-T+1=(T-1/2)^2+3/4\) resolves the only quadratic factor. No determinant is inverted, and no rationality assumption is imposed on the weights. The independent discovery pass with SymPy tried all three choices of marked interior column and all seven nonempty endpoint subsets (567 systems); the proof source needs 189 after relabeling plus 27 empty controls.

For instance, when each of the three rows selects its first available neighbor, \(D=T^3-T\), \(z_1=z_2=z_3=T^2-T\). For the endpoint subset \(\{a\}\), \(E=T^5-T^4,\ W=T^4-2T^2+T\). One certificate is \((2T+3)E+(-2T^2-T-1)W=T(T-1)\). Its right side is nonzero on the open interval. The source generator uses standard-library rational arithmetic; every case is linked to the original real coefficient equations by SingleSix. This calculation excludes actual five-column cases in arbitrary degrees. It does not decide six-column feasibility.
