# A strict gap bound for the remaining quartic

Normalize \(A=P+uX^t,\ B(0)=1\), and choose \(t<s=d-t\), where \(d=\deg A\). From R22, \(m(Y)=Y^4-Y^3+Y^2-CY+N\), \(P=P^*\) is the unit mask, and \(2a\le t\), with \(a\) the least positive unit position. Put \(h=s-t\). R23 proves the necessary inequality \(s+a<2t\). All shifts below zero are zero, including those landing outside the cofactor.

## What reciprocity gives

If \(b_j=1\) and \(P_p=1\), the pair \((d-p,j)\) fills the binary row \(d-p+j\). The distinct fractional slot in that row is \(ub_{s+j-p}\), so it must vanish when the index is nonnegative. At index \(s+j\), all the unit slots vanish. What remains is \(ub_{j+h}\in\{0,1\}\). Its value is less than one, so both \(b_{j+h}\) and the product coefficient vanish. In particular \(h\) cannot be a unit \(p\), or \(a+p\) for a unit \(p\), since \(b_t=1-u>0\) and \(b_{t+a}=u>0\). This excludes \(h=a\) and \(h=2a\).

For simultaneous reversal, the reflected index of \(j\) in \(B\) is \(\deg B-j\) and the signed shift changes to \(-h\). Pulling this index back gives \(j+h\) again. The argument proves \(b_{j-h}\ne1\) when \(j\ge h\), by applying the forward implication to a putative unit at \(j-h\). A strictly fractional value there requires a separate argument. The exact local example and its nonbinary row are recorded in the controls. [Lean unit-shift lemmas](../lean/UnitShift23.lean)

## Comparing two actual binary words

Continue with the signed integral quotient \(D\), and put \(M=P^3D,\ E=P^2D,\ J=PD\), \(U=M+X^tE+X^{2t}J\). Write \(F=H_tD,\ G=H_sD\) for the two integer binary polynomials in R22. Only \(F\) is the actual product in this orientation. Define \(I=F+X^sM+X^{2s}E-G\). For \(j<4t,\ j<3s\),
\[
 I_j=U_{j-t}+(C-1)J_{j-3t}.
\]
The exact equality uses reciprocity of \(P\). Multiplication by \(P\) preserves agreement through \(j\), and \((PU)_i=F_i\) for \(i<3t\).

Suppose \(s+a\ge2t\). Equality with \(2a=t\) would give \(h=a\), already excluded. In every remaining case, \(3t+a<3s\). For \(j\le3t+a\), whenever the corresponding slot is present, \(j-2s<a\) and \(i=j-s<2t\), with \(i\le t+2a\). The second slot \(E_{j-2s}\) is nonnegative since below \(a\) it equals \(M_{j-2s}=b_{j-2s}\).

For the first slot, \(M_i=b_i\ge0\) for \(i<t\). Write \(i=t+k<2t\) in the rest. For \(k<2a\), the identity \(E=(2-P)M+(P-1)^2 E\) gives \(E_k=2M_k-F_k\). Since \(M_k=b_k\) is binary and \(b_k=1\) forces \(F_k=1\), this lies in \(\{-1,0,1\}\). At the only possible extra endpoint \(i=t+2a\), we have \(s+a=2t\) and \(2a<t\). If \(b_{2a}=1\), the forward shift would force \(b_{2a+h}=b_{t+a}=0\), contradicting the true contact value \(u\). Hence \(b_{2a}=0\). At this endpoint \(((P-1)^2E)_{2a}=1\), and \(E_{2a}=1-F_{2a}\). The actual coefficient formula \(b_i=M_i+(1-u)E_k\), \(0\le b_i\le1\), now gives \(M_i\in\{0,1\}\) throughout the needed band.

Thus the sum of the two reverse slots in \(I\) is nonnegative through \(3t+a\). For \(j<3t\), \(I_j=U_{j-t}\). When the latter is nonzero, R22's actual cofactor identity and the irrationality of \(u\) imply \(b_{j-t}\ne0\). The true row then gives \(F_j=1\), and binary \(G\) gives \(I_j\ge0\). The same inequality holds at \(3t\) and \(3t+a\) because \(b_{2t}\) and \(b_{2t+a}\) are strictly fractional. At these two rows of \(PI\) all positive unit slots read index at most \(3t\), since their smallest shift is \(a\). Both rows of \(PI\) are therefore nonnegative.

The forward identity gives their exact values:
\[
 (PI)_{3t}=F_{2t}+(C-1)E_0=C,\qquad
 (PI)_{3t+a}=F_{2t+a}+(C-1)E_a=2-C .
\]
Here \(F_{2t}=F_{2t+a}=1,\ E_0=1,\ E_a=-1\). R22's integer quartic root obstruction excludes \(0\le C\le2\). Thus \(s+a<2t\). The original-factor theorem records the initial monomials and the alternative simultaneous reversal explicitly. [Original-factor gap theorem](../lean/GapResult23.lean) · [Paired rows](../lean/PairedRows23.lean)

## The reflected cubic term at contact

At \(j=3t+a\) the scalar multiplying \(C\) in \(G-F\) is \(J_{a-3h}-J_a\). The initial unit gives \(J_a=-2\), and \(J_i=D_i=b_i\) for \(0\le i<a\). The multiplier is \(2+b_{a-3h}\), including signed-zero indexing. It equals \(3\) when \(3h=a\), and equals \(2\) when \(3h>a\). When \(2s=j\), the reflected quadratic slot reads \(E_0=1\). The proof of the gap uses the full slot wherever it exists. [Formal cubic boundary](../lean/ThirdSlot23.lean) · [Exact signed-index controls](../evidence/controls.json)

## Sums of unit indices

For units \(p_0,p_1,p_2\) with \(p_1,p_2>0\) and \(w=p_1+p_2<3a\), also \(h\ne p_0+w\). Otherwise \(w\le h<t\) and \(d-p_0=2t+w\) is a unit, forcing \(b_{2t+w}=0\) by endpoint saturation. Its cubic coordinate vanishes since \(w<t\). Its quadratic coordinate is
\[
 J_w=M_w-2((P-1)M)_w+3((P-1)^2M)_w .
\]
All \(M_i=b_i\) through \(w\) are nonnegative. The first convolution is at most one by the actual row \(F_w\). The second convolution has the summand \(P_{p_1}P_{p_2}M_0=1\), including when \(p_1=p_2\). Hence \(J_w\ge1\). The zero real coefficient has quadratic coordinate zero, contradicting uniqueness of the degree-three power basis. [Formal sum obstruction](../lean/SumGaps23.lean)
