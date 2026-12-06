# R20 formal verification

Lean 4.12.0 accepted all 36 R20 modules, including the audit module. The project driver reused 324 historical project objects after verifying the selected source bytes in the r19 parent and matching the object hashes. The 157 declaration queries comprise 145 explicit public R20 declarations and 12 preceding interfaces. Auxiliary lemmas and definitions are included in that count.

The follow-up on the exact same input reported `Existing records agree; no compiler started.` This candidate records research-side builds and a history-and-hash replay. A reviewer can separately rebuild any new module via the guarded entry. [Compiler and inputs](logs/verification.json) · [All 157 types and transitive axiom outputs](logs/audit.txt) · [Audit source](lean/AuditR20.lean)

## Primary public types

The following are the actual pretty-printed types. The integer coordinates of the quadratic order are inferred from its integral-pair representation. Green28.Poly is the polynomial ring over ℝ. Green28R17.fracs selects positions with coefficient strictly between 0 and 1, and weightValues is their image under the actual coefficient map.

~~~text
Green28R20.binary_factors_of_integral_orbits.{u_1, u_2} {σ : Type u_1} {K : Type u_2} [Fintype σ] [Field K] (v : σ)
  (ι : K →+* ℝ) (S : Subring ℝ) (sub : ∀ x ∈ S, ∃ y, ι y = x) (φ : σ → K →+* ℝ)
  (integral : ∀ (x : K), ι x ∈ S → Green28R20.IntegralOrbit fun j => (φ j) x) {A B : Green28.Poly}
  (ma : Polynomial.Monic A) (mb : Polynomial.Monic B) (ha : Green28.Nonneg A) (hb : Green28.Nonneg B)
  (bits : Green28.Binary (A * B)) (inside : ∀ (i : ℕ), Polynomial.coeff A i ∈ S) : Green28.Binary A ∧ Green28.Binary B

Green28R20.single_fraction_not_quadratic {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A)
  (mb : Polynomial.Monic B) (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (sole : Green28R17.fracs A = {t}) (T N : ℤ) : Polynomial.coeff A t ^ 2 ≠ ↑T * Polynomial.coeff A t - ↑N

Green28R20.four_fractional_values {A B : Green28.Poly} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (one : (Green28R17.fracs A).card = 1) : 4 ≤ (Green28R17.weightValues B).card

Green28R20.four_fractional_values_right {A B : Green28.Poly} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (one : (Green28R17.fracs B).card = 1) : 4 ≤ (Green28R17.weightValues A).card

Green28R20.binary_factors_of_quadratic_order {A B : Green28.Poly} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) {u : ℝ} (irr : Green28R18.NoRat u)
  {T N : ℤ} (q : u ^ 2 = ↑T * u - ↑N) (inside : ∀ (i : ℕ), ∃ a b, Polynomial.coeff A i = ↑a + ↑b * u) :
  Green28.Binary A ∧ Green28.Binary B
~~~

~~~text
'Green28R20.binary_factors_of_integral_orbits' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R20.single_fraction_not_quadratic' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R20.four_fractional_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R20.four_fractional_values_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R20.binary_factors_of_quadratic_order' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

## Mapping assumptions to the proof

| Paper input | Kernel interface |
|---|---|
| Monicity and coefficientwise nonnegativity of each real factor | Separate ma, mb, ha and hb hypotheses |
| Binary product on all coefficient indices | Green28.Binary (A * B) |
| Initial zero coefficients, arbitrary support | No lower-degree or support restriction in the public entries. split_lowest transports all positive coefficients to a normalized factorization. |
| A single strict fraction or its particular position | (fracs A).card = 1 or fracs A = {t} |
| At least four values | Lower bound on the cardinality of a finite set of real values. Repetition of any one value adds no new element. |
| Arbitrary real quadratic integer | NoRat together with the monic integral equation for the order theorem. For a sole positional fraction, irrationality follows inside the proof and the conclusion quantifies over **all** integer T, N. |
| Arbitrary finite family of real embeddings and integral orbits | IntegralOrbit is existence of an integer polynomial whose real image equals the full reverse orbit product, with repetitions. integral_orbit_odd and integral_orbit_bound prove the norm lower bound in Lean. The polynomial theorem only needs the coefficients of A in the indicated subring. |

QuadraticExclusion20 proves the two priority conclusions without the independently compiled local graphs. QuadraticFactors20 establishes fairness of both factors in the common quadratic-order setting. OrbitFactors20 handles arbitrary field degree with explicit embedding and orbit data. For a classical totally real number field the number-field argument that supplies this data for its full integer ring and places monic factor coefficients there is written out separately. The cache-backed build does not identify these canonical Mathlib number-field constructions with the explicit data. [Embedding interface](proofs/embedding-interface.md) · [Number-field specialization](proofs/totally-real.md)

## Resource record and unsuccessful attempts

All new compiles used the shared Windows machine lock, one worker and the guard with SHA-256 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`. Observed job-tree limit and system reserve were each 8 GiB. The maximum recorded job-tree commit high-water mark across accepted and rejected checks was 269,815,808 bytes. This is the Windows job's high-water mark during the acquisition, which can cover several consecutive module invocations.

Twenty-one rejected proof inputs have retained diagnostics, including integer cast, reversal, Finset lemma and dependent rewrite errors. Each corrected module has a successful record. The data bind the original compiler-output hash to a portable diagnostic with machine paths replaced. The driver scans source for prohibited trust mechanisms and verifies every printed transitive axiom report. The new mathematical proofs use no external solver certificate or native Boolean oracle. [Diagnostic inventory](logs/diagnostics-index.json) · [Reproduction commands](REPRODUCE.md)
