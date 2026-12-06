# Kernel verification and scope

The 16 new project modules were accepted by Lean 4.12.0 on Windows. The last guarded call with target AuditR19 reused every successful input. The 309 transitive project dependencies were matched to the public R18 source and object digests. Zero historical modules were recompiled. The actual compiler was dc2533473114, and mathlib was pinned at 809c3fb3b5c8f5d7dace56e200b426187516535a. The remaining package revisions and the compiler executable digest are in the verification manifest. [Verification manifest](logs/verification.json)

## Original polynomial interfaces

All entries below are in Green28R19. The common assumptions are monicity, real coefficientwise nonnegativity and a binary product. Strict fractions are counted using R17's fracs and weightValues. Its nonzero, nonunit positions coincide with \(0<x<1\) under these assumptions. The original coefficient functions and positions are used even when either factor begins with zeros.

| Entry | Extra hypotheses | Conclusion |
|---|---|---|
| three_spectrum_and_sides | \(\operatorname{fracs}(A)=\{t\}\). The cardinality of weightValues \(B\) is 3. | A third \(w\) occurs, the alphabet is \(u,1-u,w\), one of the three Family.Matches relations holds, and each strict side has at least Family.width units. |
| four_values_five_units | Exactly one fractional position and at most five unit positions in \(A\). | At least four distinct fractional values in \(B\). |
| three_value_support | One fractional position in \(A\) and exactly three fractional values in \(B\). | Both \(h(h+2)\le2(S+1)\) and \(46\le S\). |
| four_values_through_45 / four_values_right_through_45 | One fractional position in the indicated factor, \(S\le45\). | At least four distinct fractional values in the other factor. |
| two_third_positions | The three-value hypotheses, \(w\ne u,1-u\) is an actual fractional value, \(l<h\) are its only two occurrences. | \(u^2+u=1,\ w=u(1-u)\), and \(l+p\ne h+r\) for every pair of unit indices \(p,r\) in \(A\). |

All full types, including the definitions on which this table depends, precede their corresponding transitive axiom reports in the transcript. There are 56 R19 queries and 17 historical interface queries. Of the 73 declarations, 71 depend on propext, Classical.choice and Quot.sound, and two have no axiom dependencies. Every one of the six original interfaces above uses the listed standard three. The driver scans all new Lean inputs before compilation and accepts no additional axiom dependency. The arithmetic is internal to Lean. The Python systems or model responses do not occur among theorem premises. [Transcript](logs/audit.txt) · [Audit queries](lean/AuditR19.lean)

## Modules and evidence

| Modules | What is checked |
|---|---|
| SignedRows19, CompleteRows19 | Signed zero extension of real multiplication, counting by value, weight at the earliest occurrence. |
| Coordinates19, Spectrum19, RealFamilies19 | Integral coordinates, conjugate sign, the two integer parameter modes and the three spectra. |
| FamilyRows19, SlotGeometry19, OuterFamilies19 | True row types, distinct-slot counting, saturation and the lower bound for families I and III. |
| SecondGrid19, SecondSide19, Sides19 | Symmetry of actual shared positions, high-slot uniqueness, the family II bound, reversal and shifts to original factors. |
| NormMass19, ProductSupport19 | Multiplicities, evaluation at 1, integer norm identity, product cardinality and the at-most-45 corollaries. |
| TwoSites19, OriginalTwo19 | Exclusion in the two-site branch, disjoint unit translates and transfer to original exponents. |
| AuditR19 | Import of all the above, declaration types and transitive axioms. |

The adaptive shared guard ran one Lean job with one worker. All recorded invocations had an 8 GiB job-tree limit and an 8 GiB system reserve. The maximum observed job-tree committed memory was 306,561,024 bytes across both successful and rejected iterations. Each of the 14 earlier rejected inputs has a distinct diagnostic record. These include an unused-binder warning, arithmetic elaboration and recursion-depth failures, and an unqualified historical lemma name. The driver rejected the warning-only build. The corrected modules passed with clean output. Compiler recovery diagnostics from obsolete failed inputs are retained with portable paths and raw-output digests. No unsuccessful input was reused as a proof. [Diagnostics index](logs/diagnostics-index.json) · [Resource rules and replay](REPRODUCE.md)
