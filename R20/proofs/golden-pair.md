# Two occurrences of the golden third weight

Suppose the two monic factors are nonnegative real polynomials, their product is binary, one factor has just one fractional position, and the other has three distinct fractional values. R19 shows that if the third value occurs at just \(L<H\), the weights are \(u,v=1-u=u^2,w=uv\). Normalize both constant terms to 1, denote the unit indices of \(A\) by \(U\), its fractional index by \(t\), and write \(\alpha\) for its least positive unit index. Write \(\delta=H-L\), \(D=U-t\), and \(\beta\) for the cofactor coefficients, extended by zero on all other signed indices. An edge \(x\to y\) means \(y-x\in D\). Thus an edge from a cofactor site to center \(y\) accounts for an ordinary summand in the output at \(t+y\).

## Row and endpoint checks

In coordinates \(1,u\), the possible complete lists of positive ordinary values are

| Center | Lists |
|---|---|
| 0 | empty, a single unit, \(u+v\), \(2v+w\) |
| 1 | \(v\) |
| \(u\) | \(u\) or \(v+w\) |
| \(v\) | \(2v\) |
| \(w\) | \(u+w\) |

For example, a \(w\) center has \(i+k=2,\ j-k=-1\) where \(i,j,k\) count ordinary \(u,v,w\). It admits \(v+2w\) before the two-site constraint. Its ordinary slots are distinct and exclude the center, leaving at most one \(w\) when there are only two sites. R18's partner theorem gives \(p=t-\delta,q=t+\delta\in U\). If \(p=0\), the \(v\) center \(t\) would read \(\beta_0=1\) from \(q=2t\). Thus \(\delta<t\). At any positive unit index \(i\in U\) the output \(i\) is saturated by the pair \((i,0)\), forcing \(\beta_i=0\).

For \(d\in D\setminus\{-\delta,\delta\}\), both centers \(L+d,H+d\) receive an ordinary \(w\), neither is \(w\), and they read each other via the opposite offsets. Each can only be 0 or \(u\) and cannot receive an ordinary \(u\) in that row. Hence both are zero. In particular the center \(L-t\) is zero and needs two distinct ordinary \(v\)'s besides the \(w\) at row 0. Every \(u\) center receiving a \(w\) must lie at one of the exterior positions \(L-\delta,H+\delta\). The first \(u\) is \(a=t+\alpha<L\) by the early band. Applying the early band to the factors reflected at their own degrees gives a \(u\) strictly after \(H\).

## Four units on either side

Suppose at most three units lie below \(t\). The \(v\) center at \(t\) receives two distinct ordinary \(v\)'s from below \(t\). The lower row \(p=t-\delta>0\) reads \(\beta_q=0\), so the zero row is among those supplying \(v\) and \(\beta_{2t}=v\). Center \(a=t+\alpha\) reads this \(v\) via \(\alpha\), so it must receive \(w\). Since \(a<L\), this gives \(a=L-\delta\). If \(\alpha=p\), the \(v\) center \(2t\) would read \(u\) at \(a=2t-\delta\). Thus \(p>\alpha\), and the only lower rows are \(0,\alpha,p\). At output \(L\) the two ordinary \(v\)'s must come from indices at most \(L-t=\alpha+\delta<t\). Its zero row already supplies \(w\), its \(\alpha\) row reads \(\beta_q=0\), and only \(p\) remains. Reflection and monomial shifts give the original-coordinate conclusion on both sides.

## Excluding two and three \(u\) positions

Every row receives at most one ordinary \(u\), since \(2u>1\). If one site sends edges to two \(u\) sites \(x+d,x+e\), the center \(x+d+e\) receives both, forcing \(d=e\). Each \(w\) center has a unique \(u\) source. Call the respective sources \(x,y\). These are different by R19's disjointness of \(U+L,U+H\).

If \(x\) also supplies a \(u\) center \(x+e\), the center \(L+e\) receives both \(L\) and \(x+e\), as an ordinary \(w\) and \(u\). Only a \(w\) center permits both. Since \(e\ne0\), this gives \(L+e=H,\ y=x+\delta\). An outgoing edge from \(y\) to any \(u\) center gives the same conclusion in reverse. In that case \(x,y\) supply each other via the offsets \(\pm\delta\). If a third \(u\) vertex \(z\) exists, it cannot be an exterior \(u\) since each such site supplies a \(w\) center and would have to equal \(x\) or \(y\). It therefore requires a \(u\) predecessor. This predecessor cannot equal \(z\) since \(0\notin D\). It also cannot equal \(x\) or \(y\) since then those vertices would already be one another's only \(u\) successors. Thus a third \(u\) forces a fourth.

If at most three \(u\)'s exist, only \(x,y\) remain. They strictly enclose \(L,H\) as a pair of extreme \(u\)'s, so their spacing exceeds \(\delta\). Neither can feed a \(u\) center. Since \(u\) centers outside the two exterior positions need an ordinary \(u\), the \(u\) set is exactly \(\{L-\delta,H+\delta\}\). In particular \(L-\delta=a\).

For the remaining contradiction set \(k=L-t=\alpha+\delta\). We have \(p=t-\delta\ge\alpha\), so \(k\le t\), and equality contradicts \(\beta_k=0,\ \beta_t=v\). Also \(k\notin U\) since \(\alpha\in U\) and \(U\) is disjoint from \(U+\delta\). Any \(i\in U\) with \(0<i<k\) has \(\beta_i=0\). The ordinary \(i\)-slot in the output \(t+i<L\) contains \(v\), and the whole row has no \(w\). Its ordinary \(u\) must be at the only \(u\) site below \(L\), namely \(a\). Hence \(i-\alpha\in U\). Now the two ordinary \(v\)'s at output \(L\) come from distinct unit rows \(i,j\in(0,k)\). At output \(L-\alpha\), rows \(i-\alpha,j-\alpha\) read those same two \(v\)'s. The center is \(\delta<t\), hence binary. This output precedes the first \(w\), and neither binary center permits two ordinary \(v\)'s without a \(w\). This proves \(r\ge4\).

The proof also gives a local result with unrestricted \(r\). If the left exterior position is \(u\), at least two \(u\) positions lie strictly before \(L\). Reflection gives the corresponding statement beyond \(H\). The full cycle decomposition of the other \(u\) positions appears in the review handoff. The argument above needs only distinct preimages, uniqueness of \(u\) successors and the finite cardinality test for at most three.

Finally let \(h=|U|,\ z=\#\{j:\beta_j=1\}\). The exact R19 mass identity gives \(J(h-2)=z+r+2\ge8\), \(S=J(h^2-h-1)\), \(J\) a positive integer. For \(J=1\) one has \(h\ge10,\ S\ge89\), and otherwise \(h\ge8,\ S\ge110\). These are necessary conditions under the signed-row hypotheses. The condition \(r=2\) is already excluded by the local argument. The independent flip argument rules out realization by actual polynomial factors for any \(r\) in this quadratic family. [Coefficient-field obstruction](totally-real.md)

The paper bounds, wing argument and short prefix obstruction were supplied by the review side. The finite argument via a compulsory fourth predecessor and the transport back to the original polynomial coordinates are used in the research-side formalization. The earlier inverse-series prefix proof is unnecessary for the quantitative conclusions.
