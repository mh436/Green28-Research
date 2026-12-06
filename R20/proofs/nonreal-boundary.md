# What fails at a complex embedding

For a real coefficient \(g\) in a totally real field the norm test uses the **ordinary** squares of all conjugates of \(2g-1\). With nonreal embeddings the trace of \(g^2-g\) can have the opposite sign. For instance \(g=i\) gives trace \(-2\) over \(\mathbb Q(i)\). Replacing each ordinary square with an absolute square destroys the trace identity obtained by applying embeddings to the polynomial convolution. The rational control \(g_1=3/5,\ g_2=6/5\) illustrates the other boundary: their total defect is zero although neither entry is binary. Its coordinates fail the integrality premise.

There also exist *real* monic factors of binary integer polynomials whose coefficients generate a non-totally-real number field. Let \(a\) be the real root of \(a^3+a=1\); it lies strictly between 0 and 1. The cubic is irreducible by the rational root test and is strictly increasing on the real line. The polynomial identity
\[
 X^3+X+1=(X+a)(X^2-aX+1+a^2)
\]
then gives a concrete degree-three field with a pair of nonreal embeddings. The middle coefficient \(-a\) of the second factor violates nonnegativity. Thus this example distinguishes the field condition from integrality while locating precisely where it leaves the conjecture's hypotheses.

For a putative factorization having one fractional coefficient and four distinct opposite fractional values, the argument in the [totally real proof](totally-real.md) forces this *signature*, without specifying a particular cubic or exhibiting any nonnegative example. No search over a finite list of cubics follows from the discriminant sign alone.
