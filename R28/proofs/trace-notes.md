# What was replayed

The [R27 inputs](../evidence/inputs.json) pin the parent commit, prior audit and eight compressed JSON digests. The R28 archive generator reads those exact bytes. `combine.py`, `emit.py`, `sector_lean.py`, `rup_check.py` and the reference copy of `lean_guard.py` are identical to R27. The local bundle builder compares all five and all eight traces with Git blobs.

## Transcription

The R27 layout measurement in [r27-layout.json](../logs/r27-layout.json) generated 44 modules totaling 288,096,435 bytes. The largest sector, (6,6), accounted for 103,877,698 bytes across 12 modules. Those numbers describe a generation experiment. Only the pilot, (5,10), kept that layout for the finished build.

The pilot uses the inherited R16 `grid_rup` command. For the other seven sectors, [generate.py](../scripts/generate.py) takes the R27 root texts and proof programs in order. It groups at most 1,900 root declarations and at most 440 occurrences of a standalone indented omega line in a fragment. The latter is a cost heuristic. Trace commands are grouped by their text size, about 8.2 MB per fragment at most. The final grouping produced 75 fragments totaling 288,114,590 bytes. Each imports its predecessor, with the first trace fragment also importing [DirectTrace28](../lean/DirectTrace28.lean). The final declaration uses the last clause to produce False. The imported guard check in the command explicitly rejects disabled kernel checking.

For example, the first implication in the (5,9) trace is

```text
7533 -7 -15;1 1 0;0 7 3 1 2
```

The two initial slots assume atoms 7 and 15. The first hint derives atom 1 from clause 1 by refuting the open opposite at slot zero. Now slots 3, 1, 2 give clause 7 a left unit, a right unit and a crossing equality. The corresponding unit pair is isolated, a contradiction. Exchanging slots 3 and 1 leaves all indices in range but passes atom 7 in place of atom 1. The deliberately changed input failed at the application of clause 7.

## Evidence boundaries

The standalone literal replay checks signs, premise membership, unit propagation, final conflicts and an empty final conclusion. A reverse traversal finds 36,939 distinct roots and 309,588 derived clauses on the paths to the eight contradictions. Counts sum across the eight disjoint namespaces. Each sector includes five independent tests for malformed inputs. They exercise a forward reference, an empty hint list, literal zero, a duplicate root ID and truncation before the empty clause.

The mathematical meaning of every retained root is proved in the generated Lean text. The Python replayer by itself checks propositional consequences of the stated roots. It is insufficient to prove that the roots hold for real polynomials. The old proof objects supply the real-to-grid reduction and root lemmas. The new kernel checks connect those statements to all eight empty clauses. [closure.md](closure.md) gives the mathematical argument.
