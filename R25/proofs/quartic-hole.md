# A forbidden unit in the short quartic orientation

In a normalized real factorization with a unique strictly fractional coefficient \(u=A_t\) of algebraic degree four, choose the orientation \(t<s=d-t\). Let \(a\) be the least positive unit exponent and \(P\) the unit mask. Then
\[
 P_{t-a}=0,\qquad P_{2a}=0\ \Longrightarrow\ q\ge10 .
\]
In particular \(t=3a\) implies both \(P_{2a}=0\) and \(q\ge10\). [QuarticHole25.lean](../lean/QuarticHole25.lean) · [QuarticEndpoint25.lean](../lean/QuarticEndpoint25.lean)

R22–R24 supply \(P=P^*\), \(3a\le t\), \(s+a<2t\), and the two top nonleading coefficients \(-1,1\) of the monic quartic for \(u\). Use the historical common integral norm quotient \(D\). The forward norm word times \(D\) is the actual product \(F\), and the norm word with the fractional position replaced by \(s\), times the same \(D\), is a binary word \(G\). Thus \(G\) uses the same integral quotient. Let \(K=F/P\) and \(J=F/P^2\) in the formal power series ring. Constant coefficient one makes their coefficients integers. Expanding the quartic norm up to degree below \(3t\) gives
\[
 G=F+(X^s-X^t)K+(X^{2s}-X^{t+s})J\pmod {X^{3t}}.
\]
Indeed the forward norm multiplier divided by \(P^4\) starts with \(1+X^t/P+X^{2t}/P^2\). Its inverse through this order is \(1-X^t/P\). The reverse multiplier starts with \(1+X^s/P+X^{2s}/P^2\). These equalities use \(s>t\). The Lean proof applies the polynomial coefficient version of this identity with both reflected slots retained.

Suppose \(P_{t-a}=1\). Reflection gives \(P_{s+a}=1\). In row \(s+a\) this unit occupies the entire coefficient with \(b_0=1\), so \(b_{s+a}=0\). At any \(t\le i<2t\) the actual coefficient is \(b_i=K_i-uJ_{i-t}\). The irrationality of \(u\) therefore gives \(K_{s+a}=0\). At \(a\), the single unit contact yields \(b_a=0,f_a=1,J_a=-1\). Since \(b_{t+a}=u\), one also has \(K_{t+a}=0\).

Put \(h=s-t>0\) and \(N=t+s+a<3t\). Its forward coefficient is one because the unit at \(s+a\) pairs with \(b_t=1-u>0\). The displayed identity gives
\[
 g_N=f_N+K_{t+a}-K_{s+a}+J_{a-h}-J_a=2+J_{a-h}.
\]
If \(a-h<0\) the last read is zero. Otherwise it is \(f_{a-h}\) since \(P=1\bmod X^a\). Both cases contradict \(g_N\le1\). This proves the hole even at \(h=a\) and accounts for the read at index zero.

For the counting assertion reflect to the long side \(s>3a\). Palindromicity identifies the two unit masks, so \(a\) is also its first positive unit. R24's four-column, three-layer calculation provides actual witnesses for its distinct nonzero pairs of degree and integer leading coefficient. Its input bits are \(z,e,x,y\), with \(e\le y,\ z+e\le1,\ x+y\le1\), and \(z=P_{2a}\). The four possibilities with \(z=0\) give the cardinalities below.

| \(e\) | \(x\) | \(y\) | Distinct witnessed pairs |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 10 |
| 0 | 0 | 1 | 11 |
| 0 | 1 | 0 | 10 |
| 1 | 0 | 1 | 12 |

The small Boolean implication uses Lean's kernel reduction. R24's witnesses connect each nonzero pair to a strict value and distinguish unequal pairs at \(u\). For \(t=3a\), the first result gives \(P_{2a}=0\). The raw interface strips leading powers of \(X\), records both shifts and the fractional value, and specifies which of the two orientations satisfies the conclusions. [OriginalQuartic25.lean](../lean/OriginalQuartic25.lean)
