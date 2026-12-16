# Rigidity of three binary polynomials

**Lemma.** Let \(p>0\) be an integer and \(z=X^p\). Suppose \(f,g,h\) are binary real polynomials, \(f_0=g_0=1\), and \(h,zg,z^2f\) have pairwise disjoint supports. If
\[
 g^2-fh=-\epsilon zfg+\rho z^2 f^2
\]
for real \(\epsilon,\rho\), then \(g=f-\epsilon zf+\lambda z^2f\) for a real \(\lambda\). Negative subscripts below mean zero. The displayed relation already implies \(h_0=1\).

**Row comparison.** If \(L,M,N\) are binary, \(L_0=M_0=1\), and \(M^2-LN\) vanishes below \(k\), all three masks agree below \(k\). For the proof, suppose they agree below \(i\). Write \(M^2-LN=M(M-L)+L(M-N)\). The coefficient at \(i\) is \(2M_i-L_i-N_i\). For \(i<k\) this vanishes, so binarity forces equality of all three. This proves the induction and the same coefficient formula at \(i=k\). See [Rows32](../lean/Rows32.lean).

**Two comparisons.** Disjointness gives \(g_p=h_p=h_{2p}=0\). At row \(p\) the comparison gives \(-f_p=-\epsilon\), hence \(\epsilon\in\{0,1\}\). Put \(m=2p,\ t=X^m\) and define
\[
 P=g+\epsilon zf,\qquad Q=h+\epsilon zg+f_m t f .
\]
Both are binary by disjointness, including the alignment of \(zg,z^2 f\). We have \(P_0=1,\ Q_m=f_m\), and
\[
 P^2-fQ=(\rho+\epsilon^2-f_m)t f^2 .
\]
Compare again at \(m\). Below \(m\), \(P=f=Q\) coefficientwise. At \(m\), \(\rho+\epsilon^2-f_m=2(P_m-f_m)\). Take \(\lambda=P_m-f_m\in\{-1,0,1\}\). See [Rigidity32](../lean/Rigidity32.lean).

**Delayed discrepancy.** Set \(W=P-f-\lambda t f\), zero through \(m\). Then
\[
 W^2=f[Q-f-\lambda^2 t^2 f-2W-2\lambda tW].
\]
If \(W\ne0\), take its first nonzero exponent \(d>m\). The left side vanishes strictly below \(2d\). Since \(f_0=1\), coefficient induction shows the bracket vanishes below \(2d\) as well. At \(d\),
\[
 2W_d=Q_d-f_d-\lambda^2 f_{d-2m}\in[-2,1].
\]
It is a nonzero even integer, forcing \(W_d=-1,\ f_d=1,\ \lambda^2=1\). The second comparison lies strictly below \(2d\) even when \(d=m+1\). At \(d+m\), using \(W_{d+m}=P_{d+m}-f_{d+m}-\lambda\), one obtains
\[
 4\lambda=2P_{d+m}+f_{d-m}-f_{d+m}-Q_{d+m}\in[-2,3].
\]
This excludes either sign. Thus \(W=0\), as claimed. All the comparisons use finite polynomial convolution. [Square32](../lean/Square32.lean) checks the discrepancy argument.

## A sharp hypothesis check

If the third binary requirement is relaxed to allow the coefficient 2, take \(f=1,\ g=1+z^3,\ h=1+2z^3+z^6\). All three constant terms are 1. The support sets in units of \(p\) are \(\{0,3,6\},\{1,4\},\{2\}\). They are disjoint and \(g^2=fh\), but the coefficient at \(3p\) rules out the conclusion for **every** choice of \(\epsilon,\lambda\). [Boundary32](../lean/Boundary32.lean) checks this for every positive \(p\). It disproves only the relaxed local assertion. It supplies no factorization contradicting Green–28.
