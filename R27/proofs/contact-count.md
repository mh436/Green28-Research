# Counting actual entries in a one-fraction product

This is a short alternative to the component argument suggested in the R27 handoff. The proposed target \(s\ge q+10\) came from the review side. The argument here uses direct off-axis entries.

Normalize at zero. Write \(p\) for the sole fractional exponent of \(A\), \(d=\deg A\), \(u=a_p\), \(b=\deg B\), \(Y=\operatorname{supp} B\), \(c=|Y|\), and \(U,V\) for the two unit sets, of sizes \(K,m\). Put \(q=|\{b_i:0<b_i<1\}|\).

The \(Km\) unit pairs are distinct and isolated. All \(c\) entries \(p+Y\) occur, and none is among those isolated pairs. The first and last fractions of \(B\), at \(p\) and \(z=b-(d-p)\), both equal \(1-u\). They are distinct by R17. Thus \(c\ge q+m+1\). If \(K=2\), the actual reads at \(2p,d+p\) are \(1-u(1-u),u\) with \(u<1/2\) by R17 and R22. Both values differ from \(1-u\). Unless an additional repeat occurs, these two entries must agree in position with the corresponding reverse reads. The first equality gives \(b=2d\), the second \(b=3d\), impossible. Hence \(c\ge q+m+2\) in that case.

For **every positive unit exponent** \(a\in U\), \(p+a\) occurs via \((a,p)\). It is not a unit sum because \(b_p\) is fractional. It is outside \(p+Y\) since \(a\notin Y\) by saturation at \(a\) via \((a,0)\). This alone gives \(s\ge Km+c+K-1\), and for \(K\ge3\) even the single extra sum \(p+d\) gives \(s\ge q+10\).

For \(K=2\) use one further sum, \(z\), via \((0,z)\). It cannot equal a unit sum. If \(z=p+y\) for \(y\in Y\), then \(d+y=b\), colliding with the unit pair \((0,b)\). Finally \(z\ne p+d\) since \(b_z=1-u\ne u=b_{p+d}\). Therefore
\[
s\ge 2m+c+2\ge q+3m+4\ge q+10.
\]
R26 gives \(q\ge10\). Lowest powers can be removed without changing any of the counts. No bound on the labels, nor any rationality restriction, is used.
