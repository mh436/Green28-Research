# A quartic unit mask cannot follow the arithmetic progression through the short position

Use the normalized, shorter orientation and notation of [the spectrum proof](ten-values.md). Put \(F=AB,\ u=A_t,\ P=A-uX^t,\ Z=P-1,\ \Delta=1-X^a,\ I=1/P\). All quotients are truncated at the required order and negative subscripts read zero. Define \(Q=IF,\ J=I^2F,\ K=I^3F\), and \(U_i=(IB)_i\). Let \(m(Y)=Y^4-Y^3+Y^2-CY+N\) be the minimal integral polynomial of \(u\), using the previously established coefficients. R22 excludes \(0\le C\le2\); \(C=-1\) requires \(u>1/2\).

Assume \(P\Delta\equiv1\bmod X^{t+1}\). Since \(X^a\mid Z\), the exact identity
\[
 P(1-Z+X^a Z)=1-Z(P\Delta-1)
\]
gives an inverse through \(t+a\) without specifying the remaining units of \(P\). With \(\tau_i=(ZB)_i\), this says
\[
 U_i=b_i-b_{i-a}\quad(i\le t),\qquad
 U_i=b_i-\tau_i+\tau_{i-a}\quad(i\le t+a).
\]
The real convolution gives \(0\le\tau_i\le1\) for every signed index. The unit contacts supply \(b_t=1-u,\ b_{t-a}=0,\ b_{t+a}=u,\ \tau_t=0,\ \tau_{t+a}=1-u\). Thus \(U_t=1-u,\ U_{t+a}=2u-1\). In the integer rows \(Q_{2t}=b_{2t}+uU_t\), \(Q_{2t+a}=b_{2t+a}+uU_{t+a}\), the first is positive and less than 2. Their sum is \(b_{2t}+b_{2t+a}+u^2\), positive and at most 1 by the actual \(2t+a\) row. Therefore \((Q_{2t},Q_{2t+a})=(1,0)\). [Exact inverse update](../lean/PrefixReads26.lean)

Write \(h=s-t>0,\ j=t-h,\ k=t-2h,\ v=j+a,\ y=k+a\). Set \(W_i=Q_{t+i}-J_i,\ V_i=J_i-K_{i-t}\). The common norm quotient gives a second binary word \(G\) satisfying
\[
 G_{3t}=1-C+W_j+J_k,\qquad
 G_{3t+a}=(2+b_{a-3h})C-1+W_v+V_y.
\]
In particular \(b_{a-3h}=1\) at \(a=3h\). The endpoint rows of the original product give \(b_j=b_v=b_{v-t}=0\). Indeed the two reflected units \(d,d-a\) contribute at \(3t,3t+a\), both of which have a strictly positive contribution from \(b_{3t},b_{3t+a}\). This kills the early bit \(b_j\). If the early bit \(b_{v-t}=1\), the adjacent contact values \(b_v=1-u, b_{v+a}=u\) oversaturate the latter row. Then the integer \(Q_v=b_v\) is strictly below 1, giving \(b_v=0\). [Norm rows](../lean/ReflectedRows26.lean) · [Real endpoint contacts](../lean/ActualEnds26.lean)

For \(i=j,v\) we have \(b_i=b_{i-t}=0\), hence \(U_i=-\tau_i+\tau_{i-a}\in[-1,1]\) and \(W_i=b_{t+i}-(1-u)U_i\) is an integer strictly between \(-1\) and 2. Thus each \(W_i\) is a bit. Also \(J_k=b_k-b_{k-a}\ge-1\). If \(J_k=-1\), the integer \(Q_{t+k}=b_{t+k}-u\) forces \(b_{t+k}=u\).

Since \(y-t<a\), write \(T=b_y-(1-u)b_{y-t}\). The early bit \(b_{y-t}\) is 0 or 1. If it is 0, the integer \(Q_y=b_y\) gives \(T=b_y\in\{0,1\}\); if it is 1, \(Q_y=b_y+u\) gives \(b_y=1-u\) and \(T=0\). Consequently \(T=1\) requires \(b_y=1\). The inverse update yields
\[
 V_y=T-\tau_y+\tau_k\ge-1.
\]
When \(J_k=-1\) and \(u>1/2\), the actual \(t+y\) row contains \(b_{t+k}+u b_y\). This excludes \(b_y=1\), so \(T=0\) and \(V_y\le1\).

Now \(G_{3t}\le1\) gives \(C\ge-1\). For \(C\ge3\) the other row exceeds 1, since its right hand side is at least \(2C-1-1\). If \(C=-1\), the first row forces \(J_k=-1\); the second is at most \(-2-1+1+1=-1\). The remaining integers \(0,1,2\) are excluded by the quartic root constraint. This proves \(P\Delta\not\equiv1\bmod X^{t+1}\) for **every** short quartic of this type. [Kernel conclusion](../lean/PrefixExclusion26.lean)

The reviewer derived a contradiction under \(P\Delta\equiv1\bmod X^s\) by classifying complete reciprocal masks and studying two possible corrections. The argument above uses only \(t+1\le s\), upgrades the lower bound for \(V_y\) to \(-1\), and applies before either global shape has been determined. The documented modulo-three and short-side parity arguments provide separate paper checks of narrower conclusions. [Reviewer's full-prefix argument](../review/Green28-R26-grid-exclusion.txt) · [Separate parity and modulo-three analyses](../review/Green28-R26-cloud-results.txt)
