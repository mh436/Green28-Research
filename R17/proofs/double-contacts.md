# Why exactly two fractional values are impossible

**Theorem.** In a monic nonnegative real factorization of a binary polynomial, if \(A\) has a single fractional coefficient, then \(B\) has **at least three distinct fractional values**, in arbitrary degrees and with arbitrary unit terms. The result is symmetric after exchanging the factors. The proof uses actual positions as well as the row weights.

## A finite-set lemma

Let \(U,S\) be finite sets of nonnegative integers, let \(t\ge0\), and write \(N(n)=|\{(a,j)\in U\times S:a+j=n\}|\). Suppose \(N\le2\), with \(N(n)=2\) precisely for \(n\in t+S\). Form a directed edge \(j\to s\) between members of \(S\) when some \(a\in U\) satisfies \(a+j=t+s\). Every vertex has indegree two. We claim every vertex has outdegree two.

If \(j\) had three distinct successors \(s_i\), write \(a_i+j=t+s_i\). For \(i\ne k\), the sum \(a_i+s_k=a_k+s_i\) has two representations and therefore equals \(t+w_{ik}\) for some \(w_{ik}\in S\). Then
\[
                a_1+w_{23}=a_2+w_{13}=a_3+w_{12}.
\]
The \(a_i\) are distinct, so the left hand integer has three representations. This violates the cap. Every outdegree is thus at most two. The total number of edges is \(2|S|\) by indegrees, hence every outdegree equals two. All arguments apply if the offsets \(a_i-t\) have either sign. DoubleContacts works with the original natural exponents throughout.

The graph assumptions have nonempty examples. With \(U=\{2,7,9,14\}, S=\{0,1,6,7\}\) and \(t=8\), exactly the four exponents \(8,9,14,15\) have two representations and each column supplies two contacts. Thus a contradiction for the polynomial problem also needs its inactive first column. A separate standard-library test checks 24,640 small configurations and includes explicit failures after individual graph hypotheses are removed. [Boundary checks](../logs/contact-controls.json)

## Integer masks from real coefficients

Normalize the real factors. Suppose exactly two fractional values occur in \(B\). Write \(u\) for the unique fractional value of \(A\), \(v=1-u\). The integral-span argument yields \(u^2+u=1\), and \(u,v\) are linearly independent over \(\mathbb Q\). Write \(P,Q,R,S\) for the integer zero–one polynomials marking, respectively, the units of \(A\), the units of \(B\), the \(u\)-columns of \(B\) and its \(v\)-columns. Let \(Z=X^t\); identify \(F\) with its integer coefficient mask. Thus \(A=P+uZ\) and \(B=Q+uR+vS\). Using \(u^2=v,\ uv=u-v,\ u+v=1\), multiplication gives \(F=uL+vH\) where
\[
 L=P(Q+R)+Z(Q+S), \qquad H=P(Q+S)+Z(R-S).
\]
Since also \(F=(u+v)F\), rational independence gives \(L=F=H\) coefficient by coefficient. This derivation and its integer identities are in IntegerMasks. Conversely these two identities, with the displayed disjoint masks and the golden weights, give the real product by direct expansion.

As an additional algebraic identity,
\[
         ZF=(P^2-PZ-Z^2)(S-R).
\]
Indeed subtraction of the two equalities gives \((P-Z)(S-R)=Z(Q+S)\); substitution into \(ZF=ZH\) yields the identity. Evaluation at one would require \(h^2-h-1\) to divide the product support size, \(h=P(1)\). GoldenNorm verifies these intermediate necessary conditions.

## Return to the actual exponents

Apply the finite-set lemma with \(U=\operatorname{supp}P\), \(S_0=\operatorname{supp}S\). The coefficient of \(PS\) at \(n\) is exactly \(N(n)\). From \(H=F\) we have
\[
       N(n)=[X^n]F-[X^n](PQ)-[X^n](ZR)+[X^n](ZS)
                 \le 1+[n\in t+S_0].
\]
For \(s\in S_0\), the first mask equation \(L=F\) at \(t+s\) forces \([X^{t+s}]F=1\) and \([X^{t+s}](PQ)=0\), since \(ZS\) already contributes one and all terms in \(L\) are nonnegative. Also \(s\notin\operatorname{supp}R\). Thus \(N(t+s)=2\), and all other \(N(n)\le1\). The degree of every column in the directed graph must be two in each direction.

But the earliest fractional column is at \(t\), has value \(v\), and belongs to \(S_0\). It cannot supply even one edge. If \(a+t=t+s\) with \(a\in U\) and \(s\in S_0\), then \(a=s>0\). The two cells \((a,0)\) and \((0,s)\) share a sum and carry mass \(1\) and \(v>0\). Contradiction. One distinct value was already excluded. Together with the five-column exclusion, any remaining single-fraction case has at least six fractional columns and at least three distinct fractional values. No finite product-support cutoff is used in the two-value argument.
