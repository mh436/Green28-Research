# R25 Lean verification

The new source builds used the Windows Lean 4.12.0 executable at commit `dc2533473114`, locked Mathlib commit `809c3fb3b5c8f5d7dace56e200b426187516535a`, and 411 digest-matched historical project objects from the published R24 parent. All 16 R25 modules have successful input, output and object records. The 16 include 15 proof or support modules and one query module. The guarded entry point admitted one job at a time with one worker thread. Parent project compilations during R25 numbered zero. The project and compiler bindings are in [verification.json](logs/verification.json).

## Statement comparison

The type `Green28.Poly` is the real polynomial ring. `Nonneg` and `Binary` quantify over all coefficient indices. Both factors are monic. In this setting every coefficient lies in the closed unit interval by pairing with the monic term of the other factor. Thus membership in `fracs` is strict fractionality. The singleton hypothesis counts positions. The cardinality of `weightValues` counts distinct coefficient values. The outer `minpoly ℚ` is over the rationals, and algebraic integrality and equality of rational/integer minimal-polynomial degrees are supplied from the actual factorization. The raw types have no constant-term, separation, enumeration, or finite-degree inputs.

~~~lean
Green28R25.single_fraction_three_columns {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A)
  (mb : Polynomial.Monic B) (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (sole : Green28R17.fracs A = {t}) :
  max 9 (3 * (minpoly ℚ (Polynomial.coeff A t)).natDegree - 5) ≤ (Green28R17.weightValues B).card
~~~

~~~lean
Green28R25.single_fraction_three_columns_right {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A)
  (mb : Polynomial.Monic B) (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (sole : Green28R17.fracs B = {t}) :
  max 9 (3 * (minpoly ℚ (Polynomial.coeff B t)).natDegree - 5) ≤ (Green28R17.weightValues A).card
~~~

~~~lean
Green28R25.single_fraction_quartic_hole {A B : Green28.Poly} {t : ℕ} (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B)) (sole : Green28R17.fracs A = {t})
  (deg : (minpoly ℚ (Polynomial.coeff A t)).natDegree = 4) :
  ∃ l r U V j,
    Polynomial.X ^ l * U = A ∧
      Polynomial.X ^ r * V = B ∧
        l + j = t ∧
          Green28R17.Single U V j ∧
            Polynomial.coeff U j = Polynomial.coeff A t ∧
              Green28R17.weightValues V = Green28R17.weightValues B ∧
                (Green28R25.QuarticHoleData U j (Green28R17.weightValues B).card ∨
                  Green28R25.QuarticHoleData (Polynomial.reverse U) (Polynomial.natDegree U - j)
                    (Green28R17.weightValues B).card)
~~~

The quartic interface returns the exact shifts, the orientation, and preservation of the weight set. Its `QuarticHoleData` conclusion gives the least positive unit on the selected side, the short-side hole, the ten-value implication from a hole at twice that unit, and the endpoint corollary. [Definition and proof](lean/OriginalQuartic25.lean)

## Transitive axioms

~~~text
'Green28R25.single_fraction_three_columns' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R25.single_fraction_three_columns_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'Green28R25.single_fraction_quartic_hole' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

The 124 paired type and transitive-axiom queries cover 73 new explicit declarations, 19 new structure projections and 32 named historical interfaces. All printed the same three standard Lean/Mathlib axioms. The corresponding .olean hashes, direct dependency keys and complete raw transcript are bound in the archive. The proof inputs pass the source trust-primitive scan. The quartic four-triple count uses `by decide` and kernel reduction. Finite Python checks enter only in the review scripts. [Audit source](lean/AuditR25.lean) · [Full output](logs/audit.txt)

## Resource and diagnostic record

The approved adaptive guard has SHA-256 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`. Peak committed memory reported for the guarded process tree across retained attempts was 284,020,736 bytes. Assigned limits ranged from 6,420,197,376 to 8,589,934,592 bytes, with an 8 GiB reserve. All 14 intermediate elaboration or warning diagnostics were kept with raw and portable hashes. A reciprocal-mask simplification reached Lean's tactic recursion limit and was replaced by four explicit Boolean cases. The final proof inputs and the final audit completed successfully. [Diagnostic index](logs/diagnostics-index.json)

The SHA-256 of the type and axiom transcript is `13380302e03bbbcee263591b335e2a76f9a42f1a2481e5687d42c691942a7eec`. For normal review run the archive verifier. A kernel reproduction uses the matching baseline objects and site-specific guarded entry point described in [REPRODUCE.md](REPRODUCE.md). This round records checks against the locked local installation.
