# Unit locations, four witnesses and the paper-only boundary

## Two unit-position tests proved in Lean

Let \(A=P+uX^t,\ A(0)=B(0)=1\), \(a\) the first positive unit exponent, and \(F=AB\) binary. For **any** unit \(0<p<2a\), \(b_{t+p}=u\). This uses neither a field-degree restriction nor a lower bound on \(t\). The unit at \(p\) forces \(b_p=0\). At row \(p+t\) the pair \((p,t)\) reads \(1-u\). Every other potential nonzero slot except \((0,p+t)\) can be ruled out. For a positive unit \(i>p\) its cofactor index is below \(t\), hence a bit. For \(0<i<p\), one has \(p-i<a\), and \(b_{p-i}=0\) by the saturated unit pair \((p,0)\). The R22 first-band lemma makes \(b_{t+(p-i)}\) a bit as well. A unit in either of these slots would overfill the row already reading \(1-u\). The fractional slot at \(t\) reads zero. This leaves exactly \(b_{p+t}=u\).

Under \(P=P^*\), the contributions of \(P_d b_t\) and \(P_{d-a}b_{a+t}\) exhaust \(F_{d+t}\). Thus for every other unit \(p\), the slot \(P_{d-p}b_{p+t}\) vanishes. Combining the two observations proves that \(P\) has no units strictly between \(a\) and \(2a\). Both results hold for general real factorizations satisfying the displayed hypotheses. [Proof and exact types](../lean/UnitBand23.lean)

For quartics with \(3a\le t\), every unit \(p\in[2a,3a)\) satisfies \(b_{p-2a}=1\). Indeed \(b_p=b_{p+t}=0\), \(F_p=1\), and the first two cofactor coordinates imply \(E_p=0\) for \(E=P^2D\). Write \(M=P^3D,\ Z=P-1=X^a+X^{2a}L\). The identity \(E=2M-P^4D+Z^2E\) at \(p\) reads \(0=-1+E_{p-2a}\), since \(M_p=0\). Below \(a\) all of \(E,M,D,B\) have the same coefficients. If \(p\) and \(q\) are two such units, the two unit pairs \((p,q-2a),(q,p-2a)\) force \(p=q\). Thus this half-open interval contains at most one unit. [Formal statement](../lean/ThirdUnit23.lean)

For the R22 example \(t=7n\) with unit positions \(\{0,2n,15n,17n\}\), every integer dilation \(n>0\) is excluded. The actual rows give \(b_{13n}=0,\ b_{9n}=u\) and
\[
 F_{13n}=1+u(b_{6n}-1-b_{4n}).
\]
The two low cofactor coefficients are bits. Irrationality forces \(b_{6n}=1,\ b_{4n}=0\). Row \(21n\) now contains the unit pair \((15n,6n)\) and the positive term \(ub_{14n}\). The statement permits arbitrary values in the cofactor and arbitrary degree of that cofactor. [Formal family](../lean/MaskExample23.lean)

## Four locations for an eighth value

In the actual long direction \(r>2a\) let the six R22 tower values be given, and let the seventh comparison value have cubic coordinate \(-K,\ K\ge3\). This describes in particular the seventh value from the short direction, since reversal preserves the generator \(u\) and the real spectrum. In at least one of the four positions \(3r+2a,3r+3a,2r+2a,2r+3a\) the actual coefficient differs from all seven. A cubic coordinate outside \(\{0,-1,3,-K\}\) certifies the first two positions. A zero cubic coordinate together with quadratic coordinate \(3\) or \(4\) certifies the last two.

Here is the argument used in the kernel. If \(J_{2a}=3\) or \(4\), the coefficient at \(2r+2a\) works. Otherwise \(D_{2a}=3,\ z_{2a}=1\). If \(K\ne3\), take \(3r+2a\). If \(K=3\), test \(D_{3a}\) directly. When it belongs to the permitted alphabet, the **reciprocal** unit-position exclusion on \((a,2a)\) and \(z_{2a}=1\) give \((Z^2M)_{3a}=2,\ (Z^3M)_{3a}=1\). The same endpoint calculation as in the main proof now yields the forbidden quadratic coordinate at \(2r+3a\). This also explains why an absence of untested cubic letters elsewhere is unnecessary for the localized theorem. [Kernel certificate](../lean/LocatedSlots23.lean)

The independent cloud proof instead uses an ordered-pair count and the congruence \(D_{3a}\equiv M_{3a}-1\bmod 3\) once \(K=3\). The missing residue \(2\) forces \(M_{3a}=1\). Its finite prefix comparisons were replayed independently of the Lean module. [Second derivation](../review/r23_api_spectral_answer.txt) · [Control results](../review/Green28-R23-four-slots.json)

## Further exclusion on paper

The first review-side response derives \(t\ge3a\) for a hypothetical quartic. To check the third-order signs, set \(Q=F/P,\ J'=F/P^2,\ K'=F/P^3\) as integral formal power series at zero. Through degree \(3t+a<4t\),
\[
 G\equiv F+(X^s-X^t)Q+(X^{2s}-X^{s+t})J'
 +\big((1-C)X^{3t}-X^{t+2s}+CX^{3s}\big)K' \pmod {X^{4t}} .
\]
When \(2a\le t<3a\), the reciprocal contact calculation makes \(Q_{2t}=1,\ Q_{2t+a}=0\). Write \(j=t-h,\ k=t-2h,\ v=j+a,\ y=k+a\), \(W_i=Q_{t+i}-J'_i,\ V_i=J'_i-K'_{i-t}\). Retaining both terminal slots gives
\[
 G_{3t}=1-C+W_j+J'_k,\qquad
 G_{3t+a}=(2+b_{a-3h})C-1+W_v+V_y .
\]
In particular \(V_y\) includes \(-K'_{a-2h}\). The bounds in the supplied proof give \(W_j\ge0,\ J'_k\ge-1,\ W_v\ge-1,\ V_y\ge-2\). Binary \(G\) then forces \(-1\le C\le2\). If \(C=-1\), the integral constant term forces \(u>1/2\). The first row requires \(J'_k=-1\), the unique early occupied slot is at shift \(a\), and \(u b_y+b_{t+k}\le1\) forces \(b_y\ne1\). The refined upper bounds \(W_v,V_y\le1\) make the second row negative. The R22 quartic root obstruction now applies. The full response supplies the intermediate saturation and integrality arguments, including signed zero extension. We checked the ratio expansion, the integer and real inequalities, and the last contradiction separately. The resulting extra condition \(3a\le t\) has a paper proof in this candidate. Its original-factor Lean interface remains open. [Full paper proof](../review/r23_api_overlap_answer.txt) · [Signed coefficient checks](../review/Green28-R23-reflected-identity.json)

## A third column in arbitrary field degree

An additional paper argument uses any normalized orientation with \(2a<r\). Write \(e=b_{2a}\) and \(z=[X^{2a}](P-1)B\), so \(e,z\) are nonnegative integers with \(e+z\le1\). Introduce an indeterminate \(Y\). The coefficient of \(X^{kr+2a}\) in the formal expansion of \(F/(P+YX^r)\) is an integer polynomial in \(Y\) of degree at most \(k\), since \(P(0)=1\) and \(2a<r\). Evaluation at \(u\) gives the actual coefficient. Its leading coordinate is
\[
 (-1)^k[X^{2a}]F/P^{k+1}
 =(-1)^k\bigl(e-kz+\tbinom{k+1}{2}\bigr).
\]
Only \(1,Z,Z^2\) contribute, with \(Z=P-1\) and \((Z^2B)_{2a}=1\). For \(3\le k<n\) the expression in parentheses is at least \(k(k-1)/2>1\), so it differs from the two earlier normalized leading coordinates \(1,-k\) in that degree. Cross-degree collisions are excluded by uniqueness modulo the degree-\(n\) minimal polynomial. This supplies \(n-3\) more strict values, hence \(q\ge3n-5\) under \(2a<r\). With \(z=0\) the same argument at \(k=2\) gives \(q\ge3n-4\). This conditional general-degree argument is recorded for follow-up. The R23 kernel results use the quartic calculation and the R22 two-column degree bound. [Supplied derivation](../review/Green28-R23-third-sequence.txt)
