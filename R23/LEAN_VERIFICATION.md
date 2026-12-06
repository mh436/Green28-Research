# Lean verification for R23

The actual Windows compiler was Lean 4.12.0, commit dc2533473114, with the same executable hash and pinned Mathlib package revisions as the published R22 manifest. The shared R17 adaptive guard held the machine-wide admission slot and set one worker for each invocation. We compiled 18 new proof modules and one audit module. All 362 previously successful project dependency objects were reused after source and object hash verification against the Git parent. The audit closure excludes historical audit-only modules with no import edge from the new targets.

| Measurement | Recorded result |
|---|---|
| New declaration types with transitive axiom queries | 56, including definitions and intermediate lemmas |
| Historical public interfaces checked in the same audit | 14 |
| Successful type/axiom outputs | 70 |
| Axiom list on every queried declaration | propext, Classical.choice, Quot.sound |
| System reserve, physical memory and commit | 8 GiB each |
| Observed job-tree limits | 7,786,295,296 to 8,589,934,592 bytes |
| Peak committed memory through all recorded guarded attempts | 334,299,136 bytes, about 319 MiB |
| Unsuccessful changed inputs retained | 12 |

The unsuccessful diagnostics include elaboration failures, a simplifier recursion limit in the reversal proof, and two otherwise successful elaborations with unused-variable warnings. Each changed input was corrected before the affected module was invoked again. Final sources were scanned for prohibited proof escapes and all final compiler transcripts were checked. The actual build used no native-decide axiom, external finite certificate or new axiom declaration. The archive checker verifies the complete printed declaration inventory, their dependency keys and source digests. [Full types and axiom output](logs/audit.txt) · [Guarded run manifest](logs/verification.json) · [Diagnostic digests](logs/diagnostics-index.json)

## Original-factor and localization interfaces

Green28.Poly is a polynomial over the reals. Under the monicity, nonnegativity and binary-product hypotheses, every coefficient is at most one. Green28R17.fracs collects the nonzero, nonunit coefficient positions. Green28R17.weightValues is the image of those positions under the coefficient function. Thus a cardinality bound on weightValues counts distinct real values. The geometry wrapper records both stripped initial powers and the orientation. The auxiliary four-slot interface accepts the normalized long orientation and its least positive unit. The printed types below are copied from this round's actual audit output.

~~~text
Green28R23.eight_fractional_values {A B : Green28.Poly} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (one : (Green28R17.fracs A).card = 1) : 8 ≤ (Green28R17.weightValues B).card
'Green28R23.eight_fractional_values' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

~~~text
Green28R23.opposite_spectrum_bound {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs A = {t}) :
  max 8 (2 * ((minpoly ℚ (Polynomial.coeff A t)).natDegree - 1)) ≤ (Green28R17.weightValues B).card
'Green28R23.opposite_spectrum_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

~~~text
Green28R23.single_quartic_restrictions {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs A = {t})
  (deg : (minpoly ℚ (Polynomial.coeff A t)).natDegree = 4) :
  ∃ l r U V j,
    Polynomial.X ^ l * U = A ∧
      Polynomial.X ^ r * V = B ∧
        l + j = t ∧
          Green28R17.Single U V j ∧
            Polynomial.coeff U j = Polynomial.coeff A t ∧
              Green28R17.weightValues V = Green28R17.weightValues B ∧
                (Green28R23.QuarticRestrictions U j ∨
                  Green28R23.QuarticRestrictions (Polynomial.reverse U) (Polynomial.natDegree U - j))
'Green28R23.single_quartic_restrictions' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

~~~text
Green28R23.four_actual_slots {A B : Green28.Poly} {r a : ℕ} (S : Green28R17.Single A B r)
  (pal : Green28R21.unitMask A = Polynomial.reverse (Green28R21.unitMask A)) (long : 2 * a < r)
  (au : a ∈ Green28R17.units A) (ap : a ≠ 0) (least : ∀ i ∈ Green28R17.units A, i ≠ 0 → a ≤ i)
  (dg : (minpoly ℤ (Polynomial.coeff A r)).natDegree = 4) {K : ℤ} (ge : 3 ≤ K) :
  (∃ L, (L = 3 ∨ L = 4) ∧ Green28R22.Rep (Polynomial.coeff A r) 2 L (Polynomial.coeff B (2 * r + 2 * a))) ∨
    (∃ j ∈ {2 * a, 3 * a},
        ∃ c,
          c ≠ 0 ∧
            c ≠ -1 ∧ c ≠ 3 ∧ c ≠ -K ∧ Green28R22.Rep (Polynomial.coeff A r) 3 c (Polynomial.coeff B (3 * r + j))) ∨
      Green28R22.Rep (Polynomial.coeff A r) 2 3 (Polynomial.coeff B (2 * r + 3 * a))
'Green28R23.four_actual_slots' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

The norm-ratio proof excluding all quartics with 2a ≤ t < 3a and the arbitrary-degree third column have paper derivations in the review package. They are outside the 70 kernel queries. [Proof-status discussion](proofs/other-results.md)
