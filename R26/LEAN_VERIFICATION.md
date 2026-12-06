# Lean verification of the R26 candidate

The research-side compiler checked 22 mathematics modules and one audit module with Lean 4.12.0 (Windows, commit dc2533473114). The R25 public commit is `35d7fbce23c28cb15bcd6e0222672bee26c4a5ee`. The new audit reaches 426 historical project modules. Their committed source hashes and cached object hashes matched the parent manifest; the research job compiled zero historical modules. The pinned Mathlib revision is `809c3fb3b5c8f5d7dace56e200b426187516535a`. All direct nonlocal imports of the new mathematics modules go through project modules. [Manifest and module closure](logs/verification.json) · [Pinned imports](evidence/mathlib-imports.json)

## Types emitted by the compiler

The original real-polynomial entry points for the distinct-value bound in both directions and for the oriented quartic restrictions are reproduced below. The geometry definition includes strict \(3a<t\), failure of the geometric prefix through position \(t\), the simultaneous-unit implication, and the open and contact shift conclusions. [Definition](lean/OriginalBand26.lean) · [All 122 full types and transitive axiom outputs](logs/audit.txt)

~~~text
Green28R26.single_fraction_ten {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs A = {t}) :
  max 10 (3 * (minpoly ℚ (Polynomial.coeff A t)).natDegree - 5) ≤ (Green28R17.weightValues B).card

Green28R26.single_fraction_ten_right {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs B = {t}) :
  max 10 (3 * (minpoly ℚ (Polynomial.coeff B t)).natDegree - 5) ≤ (Green28R17.weightValues A).card

Green28R26.single_fraction_quartic_geometry {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A)
  (mb : Polynomial.Monic B) (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (sole : Green28R17.fracs A = {t}) (deg : (minpoly ℚ (Polynomial.coeff A t)).natDegree = 4) :
  ∃ l r U V j,
    Polynomial.X ^ l * U = A ∧
      Polynomial.X ^ r * V = B ∧
        l + j = t ∧
          Green28R17.Single U V j ∧
            Polynomial.coeff U j = Polynomial.coeff A t ∧
              Green28R17.weightValues V = Green28R17.weightValues B ∧
                (Green28R26.QuarticGeometry U V j ∨
                  Green28R26.QuarticGeometry (Polynomial.reverse U) (Polynomial.reverse V) (Polynomial.natDegree U - j))
~~~

## Transitive axioms and build conditions

~~~text
'Green28R26.single_fraction_ten' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R26.single_fraction_ten_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R26.single_fraction_quartic_geometry' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

The generated audit issued 122 type/axiom pairs. It covers 85 explicitly declared new definitions or theorems, five projections and 32 prior declarations. Each dependency list consists of the same three standard axioms shown above. The source verifier screened every new Lean input for placeholders, additional axioms, unsafe computation shortcuts and native decision oracles. The finite catalogue comparisons use kernel-reduced `decide`. Python participates in packaging and in separate symbolic controls. [Generated audit input](lean/AuditR26.lean) · [Reproduction procedure](REPRODUCE.md)

All compiler attempts used one job and one thread under the shared adaptive Windows guard, SHA-256 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`. The smallest and largest applied process-tree limits were 6,104,137,728 and 6,641,885,184 bytes. The guard reserved 8 GiB. The maximum recorded process-tree commit was 300,802,048 bytes among successful inputs and 332,705,792 bytes across all attempts. Successful inputs were reused by their dependency keys. A syntax error, several proof elaboration failures, an unused-variable warning and a deterministic heartbeat timeout are retained in seven diagnostic records. The fourth inverse proof checked after its symbolic remainder was factored. [Diagnostics](logs/diagnostics-index.json)

## Quantifiers and dependency boundary

- `Green28.Poly` is the real polynomial type. Under monicity, nonnegativity and a binary product, each coefficient is at most one by its convolution with the leading unit of the other factor. Thus `fracs A={t}` captures a single strictly fractional **position**, and `weightValues B` takes the image of those positions in the reals, counting distinct values.
- The normalization and simultaneous reversal in the geometry theorem are explicit existential witnesses. The spectrum formula is in the original coordinates using the rational minimal polynomial; the proof obtains integrality and algebraic degree bounds from the actual coefficients.
- The no-prefix contradiction uses one and the same integer norm quotient for both words. The first-loss cubic uses the true coefficient of the opposite factor even beyond the first shifted position. Both facts are inside the kernel proof. [Norm rows](lean/ReflectedRows26.lean) · [Crossing bound](lean/MissingCube26.lean)
- The R25 independent review and the R26 research-side run are recorded separately. The packaging replay verifies bytes and arithmetic without starting Lean. The artifacts supply inputs and checksums for an independent researcher with matching historical objects, compiler and package cache. Installation of all dependencies from an empty networked machine was outside this run.
