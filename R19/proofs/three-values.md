# Three fractional values in an actual cofactor

Let \(A,B\in\mathbb R[X]\) be monic with nonnegative coefficients and binary product \(F\). A unit position has coefficient 1. A fractional position has coefficient strictly between 0 and 1. Let \(A\) have exactly one fractional position \(t\) with value \(u\), and let \(B\) have exactly three distinct fractional values. Monicity bounds all coefficients by 1, by pairing with the leading coefficient of the other factor. Removing the lowest powers of \(X\) from the factors makes both constant terms 1 by the normalized-factor lemma of R17. It translates each unit and fractional position in a given factor by the same amount and preserves product support size. Until the last paragraph all positions refer to these normalized factors.

Write \(U=\{i:A_i=1\}\), \(v=1-u\), and write \(w\) for the third value in \(B\). R17 gives both \(u,v\) in \(B\). R18 gives \(u\) irrational and integers \(T,N,a,c\) satisfying \(u^2=Tu-N,\ w=a+cu\). Distinctness and \(0<w<1\) imply \(|c|\ge2\). Extend \(\beta_j=B_j\) by zero for signed indices outside the support. The complete convolution at \(t+z\) is
\[
 u\beta_z+\sum_{i\in U}\beta_{t+z-i}\in\{0,1\}\qquad(z\in\mathbb Z).
\]
If the center is positive, or any ordinary summand is fractional, the output is 1 and no ordinary unit can occur. Let \(i,j,k\) count ordinary positions of values \(u,v,w\) respectively. For center \(x=X+Yu\), comparing the independent rational coordinates of 1 and \(u\) gives
\[
 j+ak=1+YN,\qquad i+(a+c)k=1-X+Y(N-T). \tag{1}
\]
All counts refer to actual distinct unit rows. R18 supplies \(k\ge1\) in a \(w\)-centered row. The earliest occurrence \(\ell\) of \(w\) supplies a different equation. At output \(\ell\) the unit at 0 reads \(w\), every other ordinary slot reads an earlier index, and the center \(\ell-t\) is earlier as well. Thus \(k=1\) and the center belongs to \(\{0,1,u,v\}\). The center may be zero.

## Classifying the coefficients

Put \(M=1-T+N\), \(\lambda=T-u\). Then \(N=u\lambda\ne0\) and \(M=v(1-\lambda)\). For \(c<0\) one has \(a\ge1,\ a+c\le0\). Apply the first coordinate of (1) with \(X=a,Y=c,k\ge1\). It gives \(N<0\), hence \(M>0\). For \(c>0\) one has \(a\le0,\ a+c\ge1\). The second coordinate gives \(cM\ge2(a+c)-1>0\). Thus \(\lambda<1,\ N<1\) and \(N\) is a nonzero integer. Again \(N<0<M\).

For \(c<0\), the \(u\)-centered first coordinate forces \(N=-1,\ j=k=0\). Set \(K=-T\ge1\). The row consists of \(K\) ordinary copies of \(u\). Write \(w=s-Lu\) with \(L=-c\ge2,\ 1\le s=a\le L\). In the earliest equation the first coordinate gives \(s\le2\), since \(Y\ge-1\). In a \(w\)-centered equation,
\[
 i=1-(K-1)L-s+(L-s)k,\qquad j=1+L-sk.
\]
If \(K\ge2\) then \(u<1/2,\ (K+u)u=1\). Positivity of \(w\) gives \(L<s(K+u)<sK+1\). If \(k\le K-1\) the first identity gives \(i\le1-Ks<0\). When \(k=K\), nonnegative \(i\) gives \(1+L-s(K+1)\ge0\). When \(k>K\), nonnegative \(j\) gives the same bound. Combine it with \(L\le sK\) to obtain \(s=1,\ L=K\). This gives family I, \(u^2+Ku=1,\ w=u^2\). If \(K=1\), then \(1/2<u<2/3\), which forces \(s=2,\ L=2\) or 3. The \(w\)-centered row requires \((1+u)w\le1\), so \(w\le u\), excluding \(L=2\). This gives family III, \(u^2+u=1,\ w=v^2\).

For \(c>0\), the \(v\)-centered second coordinate forces \(M=1,\ i=k=0\). Put \(K=1-N\ge2\), so \(u^2=(K-1)v,\ (K+u)v=1\), and exactly \(K\) ordinary \(v\)'s occur. At the earliest \(w\) the second coordinate gives \(a+c=1\), as \(X\ge0,\ N=T\). Write \(w=1-Lv,\ L=c\). Positivity gives \(2\le L\le K\). In the \(w\)-centered row the numbers of \(v,u\) partners are respectively \(1-(K-1)L+(L-1)k,\ L-k\). If \(L<K\) then \(K\ge3,\ k\le K-1\) and the first number is at most \(2-K\). Thus \(L=K\), which is family II, \(w=uv\). These arguments give necessary spectra for every degree and every unit count. Existence of a factorization in any of the three families remains open.

## Counting on each side of the fraction

Use \(e=u\) in I and \(e=v\) in II. At the earliest \(e\), all \(K\) ordinary same-valued partners must have index strictly greater than that center: equality would use unit row \(t\). Hence at least \(K\) unit indices lie below \(t\). Write \(H=\{i\in U:i<t\}, G=\{p\in U:t<p\}\), and \(\alpha\) for the least positive unit index. R18 gives \(0,\alpha\in H\), \(\beta_t=v,\ \beta_{t+\alpha}=u\). Before \(t\) every value is binary. Before \(t+\alpha\) every value is \(0,1,v\), and a \(v\) at \(j\) has \(\beta_{j-t}=1\).

In I assume \(|H|=K\). At \(2t\) the high slots are zero, as the center is \(v\) and the high indices read before \(t\). In (1) this row requires \(v+w\) or \((K-1)u+2w\). The latter needs \(K+1\) slots, so \(\beta_{2t}\) cannot be \(u\). At \(2t+\alpha\) the center \(u\) requires \(K\) ordinary \(u\)'s, none from the high early band. Its \(\alpha\)-slot is precisely \(\beta_{2t}\), giving a contradiction.

In III a \(u\) center requires one ordinary \(u\). A \(v\) center requires \(2v\) or \(u+w\), by (1). Every occurrence of \(w\) is at or beyond \(2t\): an earlier one in the ordinary 0-slot would give a center before \(t\) of value 0 or 1, and (1) would require \(j+2k=1\) with \(k>0\). If \(|H|=2\), the only lower slots are \(0,\alpha\). The \(v\)-centered row at \(2t\) fills both. The \(u\)-centered row at \(2t+\alpha\) reads its positive \(\alpha\)-slot \(\beta_{2t}\), which must be \(u\). Consequently \(\beta_{2t-\alpha}=w\), contradicting the bound on its index.

In II assume \(|H|=K\). The following four consequences of (1) suffice. A \(v\) center needs \(K v\). A \(u\) center having an ordinary \(v\) needs \(v+w\). A \(w\) center having an ordinary \(v\) needs \(v+Kw\). A zero center with an ordinary \(w\) needs \(Kv+w\). Each list contains all nonzero ordinary slots. Define
\[
 X_i=\beta_{2t-i},\quad Y_i=\beta_{2t+\alpha-i},\quad
 X_{ij}=\beta_{3t-i-j},\quad Y_{ij}=\beta_{3t+\alpha-i-j}.
\]
The two arrays with two indices are symmetric because each entry reads a single coefficient.

1. The row at \(2t\) forces \(X_i=v\) for \(i\in H\), \(X_p=0\) for \(p\in G\). Since \(Y_\alpha=X_0=v\), the next contact at \(2t+\alpha\) needs \(v+w\). Its high slots are early, so there is a low \(r\ne\alpha\) with \(Y_r=w\), and every \(Y_p\) for \(p\in G\) is zero.
2. At a low \(X_i=v\), every slot is zero or \(v\). For \(p,q\in G\), \(X_{pq}\) is early binary. At the zero center \(X_p\), the output is an integer. Its low part is an integral multiple of irrational \(v\), so each mixed \(X_{ip}\) vanishes. The row at each \(X_i=v\) now forces all \(K\) low \(X_{ij}\) to equal \(v\).
3. At \(Y_p=0\) for \(p\in G\), the \(\alpha\)-slot is \(Y_{p\alpha}=X_{p0}=0\). At most one high slot \(Y_{pq}\) can be \(v\). Two such slots lift to units \(\beta_{2t+\alpha-p-q}=1\) from the early band, and two distinct unit rows \(q\) would contribute 1 to the same actual output \(2t+\alpha-p\). A low slot of value \(w\) at \(Y_p\) would require \(K\) ordinary \(v\)'s. Its low slots contain both zero and \(w\), so at most \(K-2\) are \(v\), and the high slots add at most one.
4. At \(Y_r=w\), the \(\alpha\)-slot equals \(X_{r0}=v\), so the row needs \(K\) ordinary \(w\)'s. The mixed slots \(Y_{rp}=Y_{pr}\) cannot supply any of them by step 3, and only \(K-1\) other low slots remain.

This proves the strict improvements on the lower side. Reflect \(A\) and \(B\) at their respective true degrees to get the same bounds on the upper side. In the original, possibly shifted factors, the translation of each side set is a bijection. The two sides partition the unit support, so a cofactor with three distinct values requires at least six unit positions in \(A\). R17 already forces at least three distinct values. Together these statements imply at least four when \(A\) has at most five units.

## Counting product terms

Let \(h=|U|,\ S=|\operatorname{supp}F|\). In \(B\), write \(z,r,s,m\) for the actual numbers of positions of values \(1,u,v,w\). Each is at least two, by normalization at the two endpoints and the R18 repetition theorem. Set \(J=s-r-cm,\ D_0=z+s+am\). Binary \(F\) gives \(S=F(1)=(h+u)(D_0-Ju)\). Comparing coordinates yields \(D_0=J(h+T)\) and \(S=J(h^2+hT+N)\).

| Family | Positive mass | Product support |
|---|---|---|
| I | \(J(h-K)=z+s+m\ge6\) | \(J(h(h-K)-1)\) |
| II | \(J(h-K)=z+r+m\ge6\) | \(J((h+1)(h-K)+1)\) |
| III | \(J(h-1)=z+s+2m\ge8\) | \(J(h(h-1)-1)\) |

Write \(D=h-K\) in I and II, and \(D=h-1\) in III. The side bounds give \(h\ge6,\ 2D\ge h+2,\ D\ge4\), and the table gives integer \(J\ge1\). Hence \(2(S+1)\ge h(h+2)\). For \(J\ge2\), \(S\ge2(hD-1)\ge46\). For \(J=1\), the mass column gives \(D\ge6\) and \(h\ge8\), including family III where \(D\ge8\). Then \(S\ge47\). A monomial shift preserves \(S\) and \(h\), proving the stated bounds for the original factors. In the relaxed family I data \(h=6,K=2,J=2,(z,r,s,m)=(2,7,3,3)\) give 46 exactly at \(X=1\). These counts prescribe no exponents. The existence of an actual 46-term product remains open.

The archived handoff includes the reviewer's full alternative finite proof for five units, coordinate tables, and separate case-by-case arithmetic. The signed equations and the above deductions are the route taken by the kernel. [Second-side source](../lean/SecondSide19.lean) · [Original support statements](../lean/ProductSupport19.lean)
