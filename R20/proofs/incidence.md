# Finite translates and the exclusion of three coefficient spectra

Write \(D=U-t\), where \(U\) consists of unit positions of the factor having its sole fractional coefficient at \(t\). At center \(y\in\mathbb Z\), the factor contributes \(uB_y\) and the ordinary coefficients are \(B_{y-d}\) for \(d\in D\). Thus an arrow from a source \(x\) to a target \(y\) means \(y-x\in D\). Extend the common coefficient function by zero on both sides. In particular ordinary columns outside the physical degree range cause no boundary correction.

## A finite-set lemma in the integers

Let \(D,E\) be finite subsets of \(\mathbb Z\) and \(P(y)=\{x\in E:y-x\in D\}\). Assume \(|P(y)|\le L\) for every integer \(y\), and that \(|P(y)|\ge2\) implies \(y\in E\). For \(a\in E\) put \(H_a=\{d\in D:a+d\in E\}\). Then

1. \(|H_a|\le L\).
2. On the set of \(a\) with \(|H_a|=L\), the map \(a\mapsto b=a+\sum_{d\in H_a}d\) is injective. At this center \(P(b)=\{b-d:d\in H_a\}\).
3. Each of these \(L\) predecessors has at least \(L-1\) predecessors of its own.

Indeed, \(a+\sum_{d\in I}d\) belongs to \(E\) for every \(I\subseteq H_a\). This holds for the empty set by \(a\in E\) and for singletons by definition. For \(|I|\ge2\), the induction hypothesis places every delete-one corner in \(E\). All provide arrows to the \(I\)-corner with distinct displacements. The closure assumption puts this corner in \(E\) too. This argument permits two distinct subsets to have the same sum. Injectivity is needed only among the predecessors of a fixed corner. Apply the global cap to \(I=H_a\) to obtain (1). In case of equality the predecessors exhaust the full fiber, and \(b\) recovers first \(H_a=b-P(b)\), then \(a=b-\sum_{d\in H_a}d\). Apply the same delete-one argument to each \(I=H_a\setminus\{d\}\) to obtain (3). [Kernel source](../lean/Cube20.lean)

## Reading the row bounds

Set \(R=\{B_i=u\}, V=\{B_i=1-u\}, W=\{B_i=w\}\). All three values occur and are distinct. Write \(i,j,k\) for ordinary counts from \(R,V,W\). A row containing any ordinary fractional position has positive output, so it is saturated at one and admits no ordinary unit. For rows without such positions all three counts vanish. These observations account for all empty and single-unit rows even when the center is zero. In all other live rows the integer-coordinate formula from R19 applies. The following calculations use the entire ordinary row.

* In family I take \(E=V\cup W\). In the basis \(1,u\), the first coordinate gives \(j+k=1-Y\) for center \(X+Yu\). At a \(V\) center \(j+k=2\), and the second coordinate gives \(i=(K-1)(k-1)\), so \(k\ge1\). At a \(W\) center \(j+k=K+1\), and \(i=(K-1)(k-K)\) forces \(k\ge K\). Every other center admits at most one ordinary \(E\).
* In family II take \(E=R\cup W\). For center \(X+Yu\), \(i+k=1-X\) and \(j=1+(K-1)(k-Y)\). At a \(W\) center, \(i+k=K\), and \(K\ge3\) forces \(k=K\). At an \(R\) center, \(i+k=1\) and \(j=1+(K-1)(k-1)\), so \(k\ge1\) when \(K\ge3\). All other centers with two ordinary \(E\) would have to be in \(W\) by the first equality.
* In family III take \(E=V\cup W\). The first coordinate is \(j+2k=1-Y\). Thus an ordinary \(w\) forces the center into \(V\cup W\). At most four ordinary \(E\) positions can be read by any center, and any with at least two has its center in \(E\).

## Summing edges

In II with \(K\ge3\), the cube lemma gives every source at most \(K\) targets in \(E\). The \(W\)-to-\(W\) arrows already number \(K|W|\), exhausting the aggregate capacity of all \(W\) sources. But every \(R\) center needs one \(W\), a contradiction.

In I with \(K=2\), the \(E\)-indegrees are exactly 2 on \(V\) and 3 on \(W\). An \(E\)-source with three targets maps injectively to a \(W\)-center by the cube lemma. Summing outdegrees therefore gives at most \(2|E|+|W|\). This inequality is strict if there is any source of outdegree zero. Either inactive fractional endpoint supplied by R17 is such a \(V\) source. The sum of indegrees equals \(2|E|+|W|\), a contradiction.

In I with \(K\ge3\), let \(T\) consist of the \(W\) centers reading \(K+1\) ordinary \(W\) columns. Any \(W\) source with full outdegree \(K+1\) maps to a terminal center \(b\). Every predecessor of \(b\) has indegree at least \(K\) by part 3 of the lemma. Since \(K\ge3\) each predecessor is itself in \(W\). Also \(b\) has indegree \(K+1\), so it lies in \(W\), in fact in \(T\). The full-outdegree \(W\) sources therefore inject into \(T\), giving a total of at most \(K|W|+|T|\) outedges from \(W\) to \(E\). The number entering \(W\) already reaches this total. A \(V\) center needs an additional \(W\), a contradiction.

In III, each \(W\) source has all \(h=|U|\) of its distinct translates in \(E\) because every ordinary \(w\) has an \(E\) center. Applying part 1 with \(L=4\) yields \(h\le4\), while the R19 side bounds give \(h\ge6\).

The cube argument leaves family II at \(K=2\), with \(u^2=1-u,\ w=u(1-u)\). The cube and edge-count arguments were proposed in the R20 review handoff. [Finite-set counts](../lean/Incidence20.lean)

## Square saturation in the golden case

In \(E=R\cup W\) the indegrees of the two vertex types are 1 and 2. Low-capacity vertices can have at most one successor and full vertices have two. Part 2 of the lemma injects full sources into \(W\). The sum of indegrees is \(|E|+|W|\). Equality of in- and outdegrees forces every source to have at least one successor and forces the injection from full sources onto all of \(W\).

There is a **dual closure condition at every signed index**. Let \(x\), possibly outside \(E\), have two distinct \(E\)-successors \(p,q\). Then \(b=p+q-x\) has predecessors \(p,q\), so \(b\in W\). By the preceding saturation, an actual full source \(y\in E\) maps to \(b\). Its square has the same two predecessors at \(b\), since the global indegree bound is two. Those predecessors uniquely determine the source, hence \(y=p+q-b=x\). Thus even an exterior index cannot have two \(E\)-successors. Every signed index has at most two successors, because two already force it inside where the cap holds. The property follows from the original finite sets of positions of actual polynomials with unrestricted initial shifts. The transfer keeps the difference set \(U-t\) exactly fixed. [Arbitrary-index dual closure](../lean/SquareCover20.lean) · [Original polynomial statement](../lean/ActualSquare20.lean)
