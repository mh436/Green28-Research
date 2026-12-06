# The short position in algebraic degree four

Let \(F=AB\) with monic nonnegative real factors and binary product. Remove the lowest monomials of both factors and orient the resulting pair so that \(A=P+uX^t\), \(0<u<1\), \(t<s=d-t\), \(d=\deg A\). Here \(P\) is the indicator of the unit coefficients, \(a\) its least positive exponent and \(b_i=[X^i]B\). Both constant coefficients are one. All reads at negative indices are zero. Assume that \(u\) has degree four over \(\mathbb Q\). Then
\[
                         3a\le t.
\]
R23 supplies \(2a\le t,\ s+a<2t,\ P=P^*\). The minimal polynomial is \(m(Y)=Y^4-Y^3+Y^2-CY+N\) with \(C,N\in\mathbb Z\). The R21–R22 norm construction gives a single integer quotient \(D\) such that \(F=H_tD\) and \(G=H_sD\) are binary, where \(H_z=P^4+X^zP^3+X^{2z}P^2+CX^{3z}P+NX^{4z}\). Binary coefficients of the second product are the only sign information about it used below. The theorem and its normalization in the source are [QuarticBand24.lean](../lean/QuarticBand24.lean).

## The actual rows

Suppose \(t<3a\). Put \(U=P-1,\ Q=F/P,\ J=F/P^2,\ K=F/P^3\), using integer power series, or finite inverses past the last index being read. Below \(t\) the equality \(Q_i=b_i\) makes each \(b_i\) a bit. At \(0\le i<t\) one has \(Q_{t+i}=b_{t+i}+uJ_i\). Thus \(J_i=1,-1\) force \(b_{t+i}=1-u,u\), respectively.

For \(e<a\) with \(b_e=1\), \(J_e=1\) and the unit \(P_a\) fills row \(e+a\). Therefore \(b_{e+a}=0,\ (UB)_{e+a}=1,\ J_{e+a}=-1\). The two values \(1-u,u\) now fill row \(t+e+d\) in the slots \(d,d-a\). For every \(p\in\operatorname{supp}P\setminus\{0,a\}\) the slot \(d-p\) gives \(b_{t+e+p}=0\). A unit \(a<p<2a\) would give \(b_p=0,\ (UB)_p=1,\ J_p=-1\), contradicting this rule at \(e=0\). Also \(b_t=1-u,\ b_{t+a}=u\), hence \((UB)_t=0,\ b_{t-a}=0,\ (UB)_{t+a}=1-u\).

Now \(U=X^a+O(X^{2a})\). Modulo \(X^{4a}\), \(U^2=2X^aU-X^{2a}\) and \(U^3=X^{3a}\). Below \(3a\) the square agrees with \(X^{2a}\). With \(\epsilon=b_{t-2a}\in\{0,1\}\), expansion of \(B/P\) gives \(1-u+\epsilon\) at \(t\) and \(2u-1-\epsilon\) at \(t+a\). Therefore
\[
 Q_{2t}=1,\qquad Q_{2t+a}=0.
\]
Indeed the first integer is positive and at most \(1+u\epsilon<2\) by the actual row \(2t\). The second is at least \(2u^2-2u>-1\). Substituting the first equality in \(b_{2t+a}+b_{2t}+ub_{t+a}\le1\) bounds the second by zero.

## The signed shifts

Write \(h=s-t,\ j=t-h,\ k=t-2h,\ v=j+a,\ y=k+a\). R22's two degree-three representations have nonzero leading coefficients at \(3t\) and \(3t+a\), so \(b_{3t},b_{3t+a}>0\). Row \(3t\) forces \(b_j=0\). In row \(3t+a\) the two reflected units give \(b_v+b_{v+a}<1\). If \(v<t\), early integrality forces \(b_v=0\). Otherwise \(e=v-t=a-h<a\). If \(b_e=1\) those two slots would sum to one by the preceding rule. Hence \(b_e=0\) and the integral \(Q_v=b_v+ub_e\) gives \(b_v=0\). This proves \(b_j=b_v=b_{v-t}=0\), including the zero extensions.

Expanding the quotient \(H_s/H_t\) through terms of order strictly less than \(4t\) gives
\[
G\equiv F+(X^s-X^t)Q+(X^{2s}-X^{t+s})J+
 ((1-C)X^{3t}-X^{t+2s}+CX^{3s})K.
\]
Here \(K_0=1,\ K_a=-2,\ K_i=b_i\) for \(i<a\). Set \(W_i=Q_{t+i}-J_i,\ V_i=J_i-K_{i-t}\). The two binary tests become
\[
 G_{3t}=1-C+W_j+J_k,\qquad
 G_{3t+a}=(2+b_{a-3h})C-1+W_v+V_y .
\]
At \(3h=a\) the additional summand is \(C b_0=C\). The mixed term is \(-K_{a-2h}\) inside \(V_y\). For \(3h>a\) the former term vanishes, while the mixed term still has to be read at its own index. Both signs and the cut \(3t+a<4t\) are explicit in [ReflectedEnds24.lean](../lean/ReflectedEnds24.lean).

## Integer bounds and the last case

Below \(3a\) the early inverse read gives \(J_i=b_i-(UB)_i+b_{i-2a}\) for \(i<t\). Thus \(-1\le J_j\le1,\ J_k\ge-1\). The integer \(W_j=b_{t+j}-(1-u)J_j\) lies in \(\{0,1\}\). Since \(b_{v-t}=0\) and \(v-t<a\), the longer inverse read gives
\[
 J_v=-(UB)_v+2(UB)_j-b_{j-a}-b_{j-2a}.
\]
The last two terms have sum at most one by the row at \(j-a\). Thus \(-2\le J_v\le2\), \(W_v\ge-1\) and \(W_v\le1\) if \(u>1/2\). For \(y-t<a\), \(Q_y=b_y+u b_{y-t}\) is integral and \(b_{y-t}\le Q_y\le F_y\). Put \(T_y=Q_y-(UB)_y-b_{y-t}\). The identity \((UB)_y=F_y-Q_y\) gives \(T_y\in[-1,1]\cap\mathbb Z\), with \(T_y=1\) only if \(b_y=1\). The second inverse read yields
\[
 V_y=T_y+2(UB)_k-b_{k-a}-b_{k-2a}\ \ge -2.
\]
The first binary test now gives \(C\ge-1\). For \(C\ge3\) the second is at least \(6-1-1-2=2\).

If \(C=-1\), then \(N=-u-u^2(1-u+u^2)\) is a negative integer. For \(u\le1/2\) it is strictly between \(-1\) and 0, so \(u>1/2\). The first test requires \(J_k=-1\). Hence \(b_k=b_{k-2a}=0,\ (UB)_k=1,\ b_{t+k}=u\). An actual positive unit \(p\) has \(b_{k-p}=1\) since all these slots are early bits. A choice \(p\ne a\) would give \(p\ge2a,\ 0\le k-p<a\). The reflected saturation rule would force \(b_{t+k}=0\). Thus \(b_{k-a}=1\) and \(V_y=T_y+1\). If \(b_y=1\), actual row \(t+y\) contains \(u b_y+b_{t+k}=2u>1\). Hence \(T_y\le0,\ V_y\le1\). Together with \(W_v\le1\) this makes the second binary test negative.

We have \(C\in\{0,1,2\}\). As \(0<u^2(1-u+u^2)<u\), \(N=Cu-u^2(1-u+u^2)\) is nonintegral for \(C=0,1\). For \(C=2\) its only possible integer is 1, making \(m(1)=0\) incompatible with irreducibility in degree four. This finishes the band exclusion. The parent ingredients and the actual types and transitive axioms are listed in [the kernel transcript](../logs/audit.txt).
