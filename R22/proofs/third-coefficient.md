# The third symmetric coefficient of the single fractional value

Use the normalization of [the spectrum proof](spectrum.md). Set \(R=P^*\), \(s=d-t>t\) in the short orientation, \(h=s-t\). With \(m(Y)=Y^n-TY^{n-1}+QY^{n-2}-CY^{n-3}+\cdots\), let \(H_r(P)\) be the polynomial norm of \(P+uX^r\). R21 gives \(T,Q\in\{0,1\}\) and integer \(D\) with \(D_0=1\), such that \(F=H_t(P)D\) and \(G=H_s(R)D\) are binary. The corresponding construction applied to the reversed actual pair yields an integer quotient of its own. All out-of-range slots, including negative ones, have value zero. [R21 norm and reflection](https://github.com/mh436/Green28-Research/releases/tag/r21)

Write \(M=P^{n-1}D\), \(E=P^{n-2}D\), \(J=P^{n-3}D\). Through degrees less than \(4t\) the forward word is
\[
 P^nD+TX^tM+QX^{2t}E+CX^{3t}J .
\]
The reverse word uses \(R,s\). If the two masks agree below \(j\), then the difference of their unshifted \(n\)-th powers times \(D\) at \(j\) is \(n(P_j-R_j)\), by expansion of \(P^n-R^n\). Positive shifts read only earlier mask coefficients. Both \(b_{2t}\) and \(b_{3t}\) are nonzero by the value sequences. Thus \(F_{3t}=1,\ P_{3t}=0\) since the center contributes \(u b_{2t}>0\). Also \(R_{3t}=0\). In range a unit at \(d-3t\) paired with \(b_{3t}>0\) would collide with the unit pair at \(d\). Out of range both masks vanish. [Comparison lemma](../lean/ThirdCompare22.lean) · [Actual coefficients](../lean/ActualThird22.lean)

## Zero trace

For \(T=Q=0\), the first mask discrepancy below \(3t\) would make the difference of the binary words have magnitude \(n\ge4\). There is no discrepancy at \(3t\) either. The endpoint gives \(C=1-G_{3t}\in\{0,1\}\).

For \(T=0,Q=1\), R21's zero-trace early-unit obstruction forces \(a>t\) in the short orientation and \(u<1/2\). Consequently \(E_i=D_i=b_i\) for \(0\le i<t\), and \(E_t=D_t=1\). Up to \(3t-1\), both second shifts are bits or zero. Their difference cannot absorb the first discrepancy. At the endpoint
\[
  1-G_{3t}=C+1-b_{3t-2s}.
\]
This gives \(-1\le C\le1\). The term \(b_0\) is read when \(2s=3t\). For a quartic the nonzero integer constant term is \(Cu-u^4-Qu^2\). When \(Q=0\), \(0<u<1\) and \(C=0,1\) place it strictly between \(-1\) and \(1\). When \(Q=1\), use \(u<1/2\) and \(|C|\le1\) for the same strict bound. [Zero-trace theorem](../lean/ZeroThird22.lean) · [Quartic arithmetic](../lean/QuarticRoot22.lean)

## A third-layer comparison when \(t<2a\)

The following uses both actual factors. Below \(t\) the coefficients of \(B\) are bits. At a positive unit \(p\le t\), the slot \(b_{t-p}\) is zero by saturation at \(F_t\). At \(2t\), a unit \(p>t\) reads a bit. If \(0<p<t\), put \(k=t-p<a\). At \(t+k\) the center reads \(b_k=0\) and all positive units read earlier bits. Thus \(b_{t+k}\) is integral and in \([0,1]\). The remaining slots at \(2t\) are all bits, forcing \(b_{2t}=1-u(1-u)\). The row \(2t+a\) contains this value and \(u b_{t+a}=u^2\), giving \(u\le1/2\). Irrationality makes it strict. [Real overlap](../lean/RealOverlap22.lean)

Now take \(T=1\). R21's real cofactor comparison gives \(M_i=b_i\) for \(i<t\), \(M_t=0\), and
\[
 b_i=M_i+(1-u)E_{i-t}\quad(i<2t).
\]
Since \(M=PE\), all nonconstant unit slots in \(M_i\) for \(i\le t\) read \(E_{i-p}=b_{i-p}\) when present. Indeed \(i-p<a\) and \(P\) agrees with one below \(a\). For \(i<t\) this gives \(E_i=2b_i-F_i\in\{-1,0,1\}\), and \(E_i=1\) implies \(b_i=1\). At \(t\) the unit slots vanish, giving \(E_t=0\). The displayed real equality and \(0\le b_i\le1\) show that \(M_i\) and \(M_i+E_{i-t}\) are bits for \(i<2t\); \(M_i=1\) implies \(b_i>0\). At \(2t\) the second cofactor term and the expression for \(b_{2t}\) give \(M_{2t}=1-Q\). [Signed prefix](../lean/SignedPrefix22.lean) · [Integer rounding](../lean/TraceOneRows22.lean)

At \(j<3t\) the forward combination \(M_{j-t}+QE_{j-2t}\) is one bit. The reverse combination with shifts \(s,2s\) lies in \([-1,2]\) until a first mask discrepancy. Its difference from the forward combination has magnitude at most two. Hence no discrepancy is possible below \(3t\), and
\[
 C=1-G_{3t}-(1-Q)+M_{3t-s}+Q E_{3t-2s}.
\]
Both reverse slots cannot be one. If so, the actual row at \(t+3t-s=d+3t-2s\) contains the positive \(u b_{3t-s}\) and the unit \(b_{3t-2s}=1\). Therefore \(-1\le C\le1+Q\). With \(0<u<1/2\), \(N=Cu+u^3-u^4-Qu^2\) lies strictly between \(-1\) and \(1\). This excludes quartics with \(t<2a\). [Endpoint and boundary](../lean/TraceOneThird22.lean)

## Trace one, second coefficient zero at every gap

The following also holds for all \(n\ge4\). The proof reads integer cofactors in both orientations. Let \(L=R^{n-1}D'\), where \(D'\) belongs to the actual reversed product \(F'\); call its flipped word \(G'\). For a hypothetical first mask discrepancy \(j<3t\), if \(j<s\), the actual reversed word has no positive shift yet. In \(G'_j-F'_j\) the only correction to \(n(P_j-R_j)\) is \(L_{j-t}\), a bit since the index is below \(s\). If \(j\ge s\) and lies in range, its reflected index \(d-j\) is smaller. Induction and the zero endpoint give agreement through \(3t\). In particular \(P=R\) when \(s<2t\). [Mask agreement](../lean/ZeroQGeometry22.lean)

For \(i<2t\), \(G_{t+i}-F_{t+i}=M_{i-h}-M_i\), and \(G'_{t+i}-F'_{t+i}=L_i-L_{i-h}\). The actual real cofactor and irrationality give \(M_i\ne0\Rightarrow b_i>0\); the reversed statement holds for \(L_i\ne0\) at \(i<2s\). Inductively \(M_i\ge0\), since \(M_i<0\) would force \(F_{t+i}=1\) and \(G_{t+i}>1\). The ordinary row of \(F=(P+X^t)M\) through degrees \(<3t\) gives \(M_i\le1\), also at \(2t\). For the reverse sequence, \(L_i\le1\) at \(i<2t\): when \(L_{i-h}\ne0\), the row \(F'_{t+i}\) is one, and otherwise the asserted bound follows from the difference of bits. This argument permits negative \(L_i\). [Sign controls](../lean/ZeroQSigns22.lean)

The two \(3t\) rows give
\[
 C=1-G_{3t}+M_{2t-h}-M_{2t},\qquad
 C=G'_{3t}-F'_{3t}+L_{2t-h}-L_{2t}.
\]
Here \(L_{2t-h}\le F'_{3t}\), by the same contact argument, also for an absent slot. Thus \(C\ge-1\) and \(C\le1-L_{2t}\). When \(s>2t\), \(L_{2t}\) is an actual early bit. Equality \(s=2t\) would give a unit at \(d=3t\).

For \(s<2t\) the two masks coincide in all degrees. If \(h<a\), use \(G'-F'\) at \(s+2t\). The \(L_{s+t}\) slot is zero since the true \(b'_{d}\) vanishes by saturation against the unit at \(d\), and \(d<2s\). The cubic shift on the right reads the early coefficient \(b'_h\). Thus
\[
 G'_{s+2t}-F'_{s+2t}=-L_{2t}+Cb'_h .
\]
If \(C>1\), then \(L_{2t}<0\), \(F'_{s+2t}=1\) and this difference is positive, a contradiction. [Back endpoint](../lean/ZeroQEndpoints22.lean)

If \(a\le h<t\), then \(a<t\). At \(a\) the mask first differs from one and \(F_a=1\). Comparing powers against the constant mask gives \(M_a=0,E_a=-1,J_a=-2\). The actual \(b_{t+a}=u\) gives \(M_{t+a}=1\). The case \(a=h\) would make \(G_{t+a}=2\). For \(a<h\) put \(N_a=\sum_{p>a,\;P_p=1}M_{2t+a-p}\ge0\). The true contact \(F_{2t+a}=1\) gives \(M_{2t+a}=-M_{2t}-N_a\). The second sequence in degree two ensures \(b_{2t+a}>0\), hence \(F_{3t+a}=1\). The forward and reverse third-order rows at \(3t+a<4t\) give
\[
 G_{3t+a}=1+M_{2t+a-h}-M_{2t+a}+2C .
\]
Adding the \(3t\) comparison yields
\[
 C=G_{3t+a}+G_{3t}-2-M_{2t+a-h}-M_{2t-h}-N_a\le0 .
\]
This closes \(-1\le C\le1\) in every geometry. For a quartic \(N=Cu+u^3(1-u)\), and \(0<u^3(1-u)<1-u\). Thus \(-1<N<1\), contradicting the nonzero integer constant term. Every actual quartic must have \(T=Q=1\). [Paired contact](../lean/ZeroQContact22.lean) · [Theorem for original factors](../lean/ZeroQResults22.lean)
