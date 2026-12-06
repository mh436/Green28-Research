# R24 kernel verification

The audit records 35 compiled R24 modules, including the audit module, and 377 reused project objects from the R23 parent. Lean printed 217 complete declaration types followed by 217 transitive axiom reports. The R24 portion comprises 182 explicit declarations and 10 selected structure projections. The remaining 25 queries cover historical interfaces used for normalization, degree, reflection, coordinates, and counting. [Full type and axiom transcript](logs/audit.txt) · [Machine-readable build records](logs/verification.json) · [Audit input](lean/AuditR24.lean)

| Input or check | Recorded result |
|---|---|
| Public parent | 0a06b0a5ad1ae50c6451a6512242a8f9ee2b2a69 |
| Compiler | Lean 4.12.0, Windows x86_64, commit dc2533473114, executable SHA-256 6c452451091de622ead57bcb9e8677dcd20170716c58bee54092d268ee8bc945 |
| Mathlib | 809c3fb3b5c8f5d7dace56e200b426187516535a. New direct imports are Roots and Pochhammer. [Source/object pairs](evidence/mathlib-imports.json) |
| Shared guard | SHA-256 6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e. One machine-wide Lean slot and one worker thread |
| Job-tree memory | Actual caps 7,467,425,792, 8,585,506,816 or 8,589,934,592 bytes according to available memory. The guard reserved 8 GiB. Maximum recorded committed job memory was 307,441,664 bytes (293.20 MiB) |
| Historical objects | All 377 source paths, source hashes and object hashes matched the R23 commit and local objects. Zero historical Lean modules recompiled |
| New proof diagnostics | 34 retained development inputs, of which 27 returned a compiler error and 7 returned a linter warning. The accepted proof modules produced empty transcripts. The audit produced the declaration and axiom transcript. [Original and portable digest index](logs/diagnostics-index.json) |
| Axiom lists across all queries | 208 use propext, Classical.choice, Quot.sound. Three use propext and Quot.sound. One uses propext alone. Five use no axioms |
| External exact checks | The two supplied checks and the research-side prefix, series and signed-row checks replay with Python integers. Their output plays no role in the kernel proof. [Recorded control output](evidence/controls.json) |

## Correspondence to the mathematical statements

Green28.Poly is the ordinary real polynomial type. Green28.Nonneg and Green28.Binary quantify over all coefficient positions. Monicity is specified for both factors. Green28R17.fracs records the occupied indices with coefficients different from zero and one. A leading unit in the opposite factor bounds every nonnegative coefficient by one, so this is exactly the set of strictly fractional positions here. Green28R17.weightValues takes their image under the coefficient map, which counts repetitions once.

The main statements quantify over raw factors. They have no condition on constant coefficients, support intervals, factor degrees, or a chosen side of the product. The normalized predicates used by the geometric refinements return the removed powers of \(X\), the correspondence of \(u\), and preservation of the value set. The two directions in DirectionalColumns can have different first positive unit indices. StrongQuartic selects the short direction and adds \(3a\le t\) to the R23 restrictions. The singleton hypothesis in the degree-sensitive interface identifies the coefficient whose rational minimal polynomial is measured. [Original columns](lean/OriginalColumns24.lean) · [Quartic interface](lean/QuarticBand24.lean) · [Degree-sensitive interface](lean/StrongSpectrum24.lean)

The small quartic table is proved by kernel reduction using ordinary decide. The remaining deductions use real polynomials and exact integer/rational equations. The trust audit scans every new Lean source and checks the actual transitive axiom outputs against the three declarations listed above. The build records bind the source, dependencies, compiler transcript and object. Archive replay checks those records with standard Python. Running the new kernel audit requires the pinned toolchain, libraries and historical objects. [Reproduction instructions](REPRODUCE.md)

## Exact original-factor interfaces and the top-degree witness

~~~lean
Green28R24.nine_fractional_values {A B : Green28.Poly} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (one : (Green28R17.fracs A).card = 1) : 9 ≤ (Green28R17.weightValues B).card

Green28R24.nine_fractional_values_right {A B : Green28.Poly} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (one : (Green28R17.fracs B).card = 1) : 9 ≤ (Green28R17.weightValues A).card

Green28R24.single_fraction_spectrum_bound {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A)
  (mb : Polynomial.Monic B) (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (sole : Green28R17.fracs A = {t}) :
  max 9 (2 * (minpoly ℚ (Polynomial.coeff A t)).natDegree - 1) ≤ (Green28R17.weightValues B).card

Green28R24.single_quartic_band {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs A = {t})
  (deg : (minpoly ℚ (Polynomial.coeff A t)).natDegree = 4) :
  ∃ l r U V j,
    Polynomial.X ^ l * U = A ∧
      Polynomial.X ^ r * V = B ∧
        l + j = t ∧
          Green28R17.Single U V j ∧
            Polynomial.coeff U j = Polynomial.coeff A t ∧
              Green28R17.weightValues V = Green28R17.weightValues B ∧
                (Green28R24.StrongQuartic U j ∨
                  Green28R24.StrongQuartic (Polynomial.reverse U) (Polynomial.natDegree U - j))

Green28R24.single_fraction_columns {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs A = {t}) :
  let n := (minpoly ℚ (Polynomial.coeff A t)).natDegree;
  let q := (Green28R17.weightValues B).card;
  ∃ l r U V j,
    Polynomial.X ^ l * U = A ∧
      Polynomial.X ^ r * V = B ∧
        l + j = t ∧
          Green28R17.Single U V j ∧
            Polynomial.coeff U j = Polynomial.coeff A t ∧
              Green28R17.weightValues V = Green28R17.weightValues B ∧
                Green28R24.DirectionalColumns U j n q ∧
                  Green28R24.DirectionalColumns (Polynomial.reverse U) (Polynomial.natDegree U - j) n q

Green28R24.single_fraction_fifth {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs A = {t})
  (deg : (minpoly ℚ (Polynomial.coeff A t)).natDegree = 5) : 9 ≤ (Green28R17.weightValues B).card

Green28R24.highest_extra {A B : Green28.Poly} {r a k : ℕ} (S : Green28R17.Single A B r) (au : a ∈ Green28R17.units A)
  (ap : a ≠ 0) (least : ∀ i ∈ Green28R17.units A, i ≠ 0 → a ≤ i) (early : a < r)
  (deg : (minpoly ℤ (Polynomial.coeff A r)).natDegree = k + 1) :
  ∃ c, ↑(k.choose 2) ≤ c ∧ Green28R22.Rep (Polynomial.coeff A r) k ((-1) ^ k * c) (Polynomial.coeff B (k * r + 2 * a))
~~~

## Axiom output for the same declarations

~~~text
'Green28R24.nine_fractional_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R24.nine_fractional_values_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R24.single_fraction_spectrum_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R24.single_quartic_band' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R24.single_fraction_columns' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R24.single_fraction_fifth' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R24.highest_extra' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~
