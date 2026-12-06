# When the third weight occurs at exactly two positions

Under the hypotheses of the three-value theorem let \(l<h\) be the only two positions of the third value \(w\). Then
\[
 u^2+u=1,\qquad w=u(1-u),\qquad (l+U)\cap(h+U)=\varnothing
\]
in the original unshifted factors, where \(U=\{i:A_i=1\}\). Both the spectrum and the disjointness are necessary conditions.

Work first with normalized factors, \(v=1-u\), and the signed coefficient function of the main proof. At a \(w\) center there is at most one ordinary \(w\). The unit rows have distinct indices, hence read distinct coefficients, and none can read the center itself because \(t\notin U\). Use \(i,j,k\) for the counts of ordinary \(u,v,w\).

* In family I, at center \(w\) the second coordinate is \(i+(1-K)k=-K(K-1)\). For \(k\le1,\ K\ge2\) its left side is at least \(-(K-1)\), a contradiction.
* In family II, at center \(w\) the first coordinate is \(j+(1-K)k=1+K(1-K)\). If \(K\ge3\) and \(k\le1\), this forces \(j\le1-(K-1)^2<0\). The remaining value \(K=2\) gives \(u^2=v,\ w=uv\).
* In family III the coordinates are \(T=N=-1,\ a=2,\ c=-3\). A row containing an ordinary \(w\) and centered away from \(w\) must be centered at \(v\) and contain no ordinary \(v\). In fact \(j+2k=1-Y,\ k\ge1\). For centers \(0,1,u,v\) the only permitted last coefficient \(Y\) is \(-1\), giving \(j=0,k=1\).

To exclude III write \(\Delta=h-l\). At center \(l\), the second coordinate is \(i-k=-1\), so some unit row \(g\) reads \(w\). It must read \(h\), hence \(g=t-\Delta\). Choose \(p\in U\) below \(t\) different from \(g\). At least two options \(0,\alpha\) exist, where \(\alpha\) is the first positive unit. The ordinary \(p\)-slots in the rows with centers \(Z=l+p-t,\ Z'=h+p-t\) read \(w\). Neither center is \(l\) or \(h\). Both must therefore have value \(v\), while neither can contain an ordinary \(v\). In the first row the ordinary \(g\)-slot reads \(t+Z-g=Z'\), a contradiction.

In the surviving family II with \(K=2\), the second coordinate gives \(i+k=1-X\) at center \(X+Yu\). For centers \(0,1,u,v\) one has \(X\ge0\), hence \(k\le1\). At each of the two exceptional centers the bound \(k\le1\) was proved directly. Thus no output has two ordinary \(w\)'s. An equality \(l+p=h+r\) for \(p,r\in U\) would give two distinct ordinary \(w\)'s in that output. Removing the lowest powers and then translating back shifts both translated unit sets equally. The displayed conclusion holds for arbitrary initial zeros. [Original theorem](../lean/OriginalTwo19.lean) · [Row and translation proofs](../lean/TwoSites19.lean)

## A test of the remaining case

The review-side two-occurrence response supplied a sparse local model for the surviving golden values. The independent implementation multiplies the full polynomials as integer pairs in the basis \(1,u\), using \(u^2=1-u\). It tests all 12 complete coefficients containing an ordinary or central contribution from the two \(w\) positions, including the two outer rows. All 12 equal 1. Elsewhere the degree-100 coefficient equals \(u\). Thus the displayed local equations admit an assignment while full binary convolution fails. The model tests only those equations. In particular its chosen unit set does not meet the three-per-side requirement in the main theorem. [Exact construction](../scripts/controls.py) · [Full list of the tested exponents](../evidence/controls.json)

We also constructed a balanced control with \(t=100,\ U=\{0,40,99,101,1000,10000\}\), the same two consecutive \(w\) positions, and \(\deg B=500000\). Both strict sides of \(t\) have three units. The two early bands of the normalized forward and reversed factors satisfy the early-lift rule, with the first \(u\) contacts at 140 and 18900 in the respective orientations. All 12 third-weight rows and the four complete forward/reverse first-contact outputs are 1. But \(F_{180}=u\). This version shows that adding these geometric and endpoint tests still leaves constraints elsewhere. The script multiplies the two full finite factors in the quadratic ring and records the outcome as an external exact control.

This argument sharpens R18's two-site midpoint condition and confirms the review-side shift argument. Global compatibility of the remaining \(u\)- and \(v\)-centered rows is open.
