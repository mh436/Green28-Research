# Three fractional values and the first two quadratic positions

Let $A,B$ be monic, coefficientwise nonnegative real polynomials with $AB$ binary. Suppose $A$ has its coefficients in $\{0,1,a\}$ with $0<a<1$. Write $\mathcal V(B)$ for the set of distinct coefficients of $B$ strictly between zero and one. Every coefficient of either factor is at most one by multiplying it by the leading unit of the other factor.

## Statements

1. If $|\mathcal V(B)|\le3$ and both factors are not already binary, then $a$ has degree three and a nonreal conjugate. After removing the lowest powers of $X$, let $p$ be the first position of $a$ in $A$. The three strict weights of $B$ are precisely
   $$
   1-a,\qquad w-qa+a^2,\qquad e-fa+ra^2,
   $$
   where $w,q,e,f,r$ are integers. They first occur at $p,2p,s$ with $s>2p$. Moreover $r\notin\{0,1\}$, and at least one of $q,f$ is outside $\{0,1\}$. In particular, if every coefficient of $B$ has some representation $w-qa+ra^2$ with $r\in\{0,1\}$ and $w,q$ arbitrary integers, the factorization is binary. [Lean](../lean/Shape40.lean)
2. Let $a$ satisfy any monic cubic relation with integer coefficients. If $B$ takes at most one distinct value outside $\mathbb Q+\mathbb Qa$, then both factors are binary. There is no limit on the number of different rational affine values, and no input of coordinates of $B$ is required. [Lean](../lean/SingleOutside40.lean)

Both statements permit arbitrary repetition, arbitrary exponents and initial zeros. The hypotheses put no upper bound on the number of summands in a convolution row.

## Reduction from real coefficients

Suppose the conclusion of binarity fails. If $A$ is binary then its monic cofactor in a binary polynomial is integral and the coefficient bound makes it binary. Thus $a$ occurs. The coefficient field of $A$ is $\mathbb Q(a)$ and its rational coefficient span has dimension at most two. R32's degree bound, including its treatment of the case of a smaller span, gives
$$
3\le [\mathbb Q(a):\mathbb Q]\le|\mathcal V(B)|
$$
under the first statement's assumptions. This proves equality at both ends. Since the coefficient $a$ is integral over $\mathbb Z$, the minimal polynomial is monic integral of degree three. For the second statement the cubic is already supplied.

Write the cubic as $Y^3+kY^2+mY+l$. Apply R39's nonreal conjugate argument to the counterexample. In either case $1,a,a^2$ are rationally independent, and the quotient of the cubic by $Y-a$ is strictly positive on the real line. Consequently $m\ge0$, $k+m\ge1$ and $l<0$. [Reduction](../lean/CubicReduction40.lean) · [Real source and parameters](../lean/Prepare40.lean)

Strip the initial powers from both factors and continue writing $A,B$ for them. Both constants equal one because their product is one and neither exceeds one. Each coefficient of $B$ belongs to the integer module spanned by $1,a,a^2$. Indeed, subtract from the binary coefficient at $n$ all pairs except the pair $(0,n)$. Induction gives the assertion since multiplication by $a$ sends the coordinate triple $(w,q,r)$ for $w-aq+a^2r$ to $(-lr,mr-w,-q-kr)$. This argument also proves the representation theorem for an arbitrary integral monic cubic without a hypothesis on the number of weights. [Automatic extraction](../lean/Project40.lean)

Choose integer polynomials $M,Q,R$ for these three coordinates and bit masks $U,V$ for the unit and $a$ terms of $A$. Choose zero coordinates beyond the actual degrees. We have
$$
 A=U+aV,\quad B=M-aQ+a^2R,\quad D=M-mR,\quad T=Q+kR.
$$
The letter $L_i$ records $(U_i,V_i,M_i,Q_i,R_i)$. The symbol $D$ here denotes the first corrected coordinate in the R34 equations. R39 used an additional subtraction of $kQ$ for its square identity. Rational independence gives $UQ=VD$ and $UR=VT$. By first occupied positions, $Q$ starts at $p$ with a unit and $R$ at $2p$ with a unit. At $p$, $B_p=1-a$ by integrality and the coefficient bound. [Book of actual letters](../lean/Book40.lean)

The pair $(Q_i,R_i)$ uniquely determines any strict weight because two representations with those coordinates differ by an integer. Conversely equal weights have equal integer triples by rational independence. A nonzero pair must correspond to a strict weight, so at most three nonzero pairs occur under the first statement. R39 ensures that at least one $Q_i$ is not a bit. See [compression](../lean/Palette40.lean).

## New argument when every quadratic coordinate is binary

Assume $R_i\in\{0,1\}$ throughout. The [prefix proof](prefix.md) forces
$$
 (Q_{2p},R_{2p})=(1,1),\qquad
 (Q_{3p},R_{3p})\in\{(0,1),(-1,1)\}.
$$
In the second case $R_{4p}=0$ and $Q_{4p}\le-1$. The prefix statement itself has no limit on the number of weights.

For the first statement, the pair at $p$ is $(1,0)$. If the pair at $3p$ is $(0,1)$, the three nonzero pairs are exhausted, and every $Q_i$ is a bit, contrary to R39. If the pair is $(-1,1)$, the fourth pair at $4p$ already gives four distinct strict values. This proves that $R$ is not binary. Its first exceptional index $s$ is greater than $2p$. Together the three nonzero pairs at $p,2p,s$ exhaust the palette. The exceptional linear coordinate must occur at $2p$ or $s$. This proves the first statement. [Narrow case](../lean/Narrow40.lean) · [Remaining shape](../lean/Shape40.lean)

For the second statement, a weight belongs to $\mathbb Q+\mathbb Qa$ precisely when its quadratic coordinate vanishes, by clearing denominators and using independence. Since $R_{2p}=1$, the unique possible value outside the affine line is $B_{2p}$ and every other nonzero quadratic coordinate must also equal one. Hence the prefix argument applies. But $B_{3p}$ has nonzero quadratic coordinate and a different linear coordinate from $B_{2p}$, a contradiction.

## Limits

The cases where a third nonzero pair has quadratic coordinate in $\mathbb Z\setminus\{0,1\}$ are not excluded here. The [initial observation](../evidence/first-read.md) used a temporary assumption on early affine weights to write the row $2p$ explicitly. The proof above obtains its quadratic coordinate from $UR=VT$ without that assumption.
