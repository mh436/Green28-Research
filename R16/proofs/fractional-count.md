# A lower bound on the number of fractional weights

**Statement.** Suppose $A,B$ are monic nonnegative real polynomials with $A(0)=B(0)=1$ and binary product, and each factor has at least one coefficient strictly between zero and one. Then at least one factor has at least three such coefficients. For a factorization whose product has zero constant term, translate the occupied exponents of each factor so that its smallest occupied exponent is zero.

This lemma and its proof idea come from the reviewer's R16 handoff. We checked the following argument on paper. The formal sixteen-term proof has no dependency on it.

Let $t$ be the first fractional exponent in either factor. Suppose it occurs in $A$, with coefficient $x$. At the occupied sum $t$, any positive contribution using two positive exponents less than $t$ would have weight one, which is impossible in the presence of $x$. All contributions therefore come from the two axes. Consequently $B$ has a fractional coefficient $y$ at the same $t$, with $x+y=1$. The conclusion also holds after reversing each factor about its own degree. Thus the last fractional coefficients of the factors occur at equal distances from their respective leading indices and sum to one.

At $2t$ there is a positive contribution $xy$. Any other positive contribution uses exactly one exponent greater than $t$. Its companion, at an exponent less than $t$, is a unit. The later coefficient must be fractional, since a unit would saturate the class containing $xy$. A given later coefficient of a given factor can occur only once at this sum. Hence the class consists of $xy$ and a subset of the later fractional weights, with total one.

* If both factors have precisely one fractional coefficient, there are no later weights, and $xy<1$.
* If $A$ has precisely one and $B$ precisely two, reversal gives the last weight of $B$ as $1-x=y$. At $2t$ the coefficient is at most $xy+y=1-x^2<1$. Swapping the factors treats the other ordering.
* If both have precisely two, call the two later weights $v,w$. Reversal gives $v+w=1$. The class at $2t$ uses exactly one of them, since $0<xy<1$. The one used is $1-xy$ and the other is $xy$. Since $xy\le1/4$, this gives $\min(v,w)=xy<\min(x,y)$. Applying the same argument to the reversed pair gives $\min(x,y)=vw<\min(v,w)$, a contradiction.

All three exclusions concern the normalized factors. Translation by a power of $X$ preserves each positive coefficient and its multiplicity. There is no restriction on degree or the number of unit coefficients.
