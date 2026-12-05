# One fractional row in a real factorization

Let \(F=AB\) be binary. The real factors are monic and coefficientwise nonnegative. Remove the lowest power from each factor. Their first and last coefficients are now one. Indeed each coefficient is at most one by pairing with the other leading coefficient, and the product of the lowest nonzero coefficients is one. Removing a power translates every occupied exponent, preserving all support and weight counts. These statements also cover a zero constant term of the original product.

Write \(A=\sum_{a\in U}X^a+uX^t\), \(0<u<1\), \(0<t<d=\deg A\), with \(0,d\in U\). Write \(V,J\) for the unit and fractional exponents of \(B\), respectively, \(b_j=[X^j]B\), \(h=|U|\), \(\ell=|V|\), \(m=|J|\), \(s=|\operatorname{supp} F|\). Every exponent of a positive pair has output weight one. A unit–unit pair occupies its entire exponent on its own.

## Complete equations and the budget

For every occupied \(z\) of \(B\), put \(J_z=\{j\in J:t+z-j\in U,\ j\le t+z\}\). The unique fractional row contributes \(u b_z\) at \(t+z\). Every remaining pair uses a unit row, and a unit column there would saturate the class despite the positive contribution \(u b_z\). Consequently
\[
                 \sum_{j\in J_z} b_j=1-u b_z.                    \tag{1}
\]
In particular \(z\notin J_z\), since \(t\notin U\). For \(z,w\in V\), if \(j\in J_z\cap J_w\), choose \(a,a'\in U\) with \(a+j=t+z,\ a'+j=t+w\). Then \(a+w=a'+z\) is a collision between two unit pairs unless \(z=w\). The sets for unit columns are therefore pairwise disjoint, each with mass \(1-u>0\). Their union uses at least \(\ell\) columns, so \(\ell\le m\) and
\[
 B(1)\le \ell+\ell(1-u)+(m-\ell)=m+\ell(1-u)\le m(2-u).
\]
Using \(s=F(1)\), \(A(1)=h+u\), \(m>0\), and \(h\ge2\) gives
\[
 s\le 2hm-mu(h-2+u)<2hm.
\]
For \(h=2,m\le4\) even R16's support bound suffices. The argument of the next sections includes this case directly. The disjoint-group budget is credited to the reviewing side's R17 addendum.

## The first positive unit row

Let \(y=\min J\). At \(t\), equation (1) with \(z=0\) gives \(y\le t\). If \(i+j=y\), \(i,j>0\), then \(i<t,\ j<y\). An occupied such pair would have weight one and would collide with the positive pair \((0,y)\). Only the axis terms survive, so \(a_y+b_y=1\). It follows that \(a_y\) is fractional, hence \(y=t\), \(b_t=v:=1-u\). Polynomial reversal, separately at each factor's true degree, gives \(b_l=v\) at \(l=\max J\).

Take \(a=\min(U\setminus\{0\})\), which exists because \(d\in U\). The unit pair \((a,0)\) forces \(b_a=0\). At \(a+t\), the cell \((a,t)\) has positive weight \(v\); the \(t\) row contributes zero. Every other occupied pair uses a unit row and a fractional column, hence a column \(j\ge t\). Its row \(i\le a\) is either 0 or \(a\). This accounts for the whole coefficient, and gives
\[
              b_{a+t}+v=1,\qquad b_{a+t}=u.                  \tag{2}
\]
This uses the first positive unit, including the leading unit if there is no interior unit. The reviewer suggested the contact at \(a+t\) with an interior unit; the least-unit argument covers its position on either side of \(t\).

If all fractional weights were equal to \(v\), (2) would imply \(u=v=1/2\). At \(2t\), (1) would give \(1=1/4+n/2\) for an integer \(n\). Thus two different fractional values occur, and the two endpoint positions of weight \(v\) are distinct.

## Four available slots give a contradiction

Suppose \(m\le4\). Keep both endpoints of weight \(v\). Select a third position of weight \(p=u\) if \(u\ne1/2\), using (2). For \(u=1/2\) select a third value different from the endpoint. Write \(q\) for the possible fourth weight. If there is no fourth position, add one zero coefficient beyond the degree. For an occupied fractional column the sum in (1) is a subset sum of the three other slots. Adding the zero slot preserves that assertion, and a row equation for \(q\) is used only when \(q>0\).

* \(u=1/2\). At the \(p\) row the required mass \(1-p/2\) is strictly between \(1/2\) and 1. From \((1/2,1/2,q)\) it equals \(q\) or \(1/2+q\), forcing \(q>0\). Interchanging \(p,q\) gives the other equation. The two mixed choices have a weight outside \((0,1)\). Equal choices give \(p=q=2/3\) or \(p=q=1/3\). In neither case can a subset of \((1/2,p,q)\) contribute \(3/4\) at an endpoint.
* \(u\ne1/2\). At an endpoint, \(1-uv\) is larger than either \(u\) or \(v\), and smaller than \(u+v=1\). The equation on \((v,u,q)\) gives \(q\in\{1-uv,u^2,v^2\}\). At the \(u\) row, \(1-u^2=(1+u)v\) lies strictly between \(v\) and \(2v\). The equation on \((v,v,q)\) gives \(q\in\{1-u^2,uv\}\). Comparing the two lists: \(u^2=uv\) or \(v^2=uv\) would force \(u=v\), \(uv=1/2\) is impossible, and \(v^2=1-u^2\) would force \(uv=0\). The remaining intersection is \(q=u^2=1/2\). Then \(u>2/3\). The \(q\) row needs \(1-u/2\), strictly between \(2v\) and \(u\). No subset of \((v,v,u)\) gives this value.

Thus \(m\ge5\). Interchanging factors gives the corresponding statement on the other side. No integrality or rational approximation of the weights is used. The kernel statements are in SingleFive, SingleNormalize, EqualWeights and SingleMass.

## Two matrix filters

Index (1) by fractional columns. Let \(C_{ij}=1\) if \(j\in J_i\), otherwise zero. Its diagonal vanishes and \((uI+C)b=\mathbf1,\ b_1=1-u\). Put \(D(T)=TI+C\). Multiplying by the adjugate and taking coordinate 1 shows that \(u\) is a root of the monic integer polynomial
\[
           (T-1)\det D(T)+e_1^\mathsf{T}\operatorname{adj}(D(T))\mathbf1.
\]
The degree is \(m+1\). No inversion is needed. For a negative control take \(u^2+u=1,\ 0<u<1\), \(C\) the adjacency matrix of a ten-cycle. The constant vector \(b_i=1-u\) satisfies every matrix row. The vector \((0,1,-u,-u,1,0,-1,u,u,-1)\) lies in the kernel of \(uI+C\). Uniform weights contradict the actual convolution theorem above. The exact control uses integer-pair arithmetic modulo \(u^2+u-1\).

There is a smaller integral system for actual factorizations. Let \(T\) now denote the set of distinct fractional weights of \(B\), of size \(q\). Both \(u\) and \(v\) belong to \(T\), even when equal. Choose one column of each weight \(w\) and let \(N(w,x)\) count columns of weight \(x\) in (1) for that row. Then
\[
       u w=\sum_{x\in T}\bigl( [x=u]+[x=v]-N(w,x)\bigr)x.
\]
The two indicators add with multiplicity when \(u=v\). The vector \((x)_{x\in T}\) is nonzero. Thus the integer matrix on the right has eigenvalue \(u\), whose algebraic degree is at most \(q\le m-1\). The last inequality uses the two distinct endpoint positions with equal weights. Lean checks the integer row equations and \(2\le q<m\) in DistinctWeights. The passage to the monic characteristic polynomial and the adjugate filter above are written linear algebra. They are independent of the proof of \(m\ge5\).

The matrix tests constrain a hypothetical real factorization. The endpoint and incidence arguments subsequently exclude five fractional columns and exclude exactly two distinct fractional values in arbitrary numbers of columns. [Five columns](five-columns.md) · [Two values](double-contacts.md)
