# R29 verification record

The [recorded compiler output](logs/audit.txt) prints the definitions, types and all 51 transitive axiom queries. The [module manifest](logs/verification.json) binds the compiler, packages, source and object digests, dependency keys, result logs and job limits.

## Real interface

```lean
Green28R29.strict_support_bound {A B : Green28.Poly} {p : ℕ}
  (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (sole : Green28R29.strictPositions A = {p}) :
  (Green28R29.strictValues B).card + 16 ≤ (Polynomial.support (A * B)).card ∧
    max 26 (3 * (minpoly ℚ (Polynomial.coeff A p)).natDegree + 11) ≤
      (Green28R29.strictValues B).card + 16
```

* `Poly` is `Polynomial ℝ`. Monicity and coefficientwise nonnegativity apply to both real factors. No constant term, degree, orientation or spacing is an input.
* `strictPositions P` filters the support by both strict inequalities. `strictValues P` is its finite image under the coefficient function. Thus equal weights at different indices are counted once in q. The left-hand hypothesis is about one position, even if a coefficient value could otherwise repeat.
* The prior coefficient bound gives the equivalence with R17's `fracs`. After the lowest monomials are extracted the proof works with R17's normalized `Single`. The original coefficient at p and the distinct weight set are retained in R26's degree theorem. R21 supplies integrality, hence the rational minimal polynomial degree agrees with the field degree.
* `strict_support_bound_right` swaps the roles. `no_single_through_25` rules out exactly one fractional position on either side. It leaves open the case of multiple fractional positions on each side.

## New modules

| Module | Content |
| --- | --- |
| [Length29](lean/Length29.lean) | Integer norm degree comparison, quartic unit count and the two diameter bounds |
| [Fresh29](lean/Fresh29.lean) | Extra product positions, reflection and cardinality of a coefficient image |
| [Ends29](lean/Ends29.lean) | Disjoint half-intervals, the joint inequality and four or more units |
| [Middle29](lean/Middle29.lean) | Complete row at p+d and the alternative for a centred unit |
| [Three29](lean/Three29.lean) | Five entries per side, all three-unit cases |
| [Ternary29](lean/Ternary29.lean) | Zero propagation and two coefficient columns with arbitrary internal units of B |
| [Starts29](lean/Starts29.lean) | Extra starts outside the translate by d, exclusions of resonances and the half bound |
| [Doubles29](lean/Doubles29.lean) | Ordered label differences and the repeated-value count |
| [PairedRows29](lean/PairedRows29.lean) | Reflected indices and cross comparisons, five and seven distinct repeats |
| [Support29](lean/Support29.lean) | Case assembly, shifts and the degree consequence |
| [Strict29](lean/Strict29.lean) | Explicit strict inequalities, both orientations, support through 25 |
| [AuditR29](lean/AuditR29.lean) | Definitions, theorem types and transitive queries |

## Boundary and resource accounting

All 44 named new theorems and seven historical interfaces returned exactly `[propext, Classical.choice, Quot.sound]`. There is no added assumption for a numerical procedure, a paid model or an external trinomial theorem. The independent paper variant at the end of [the proof](proofs/single-plus16.md) was not separately formalized.

The only Git parent is the R28 candidate `785b5799163651bb6348f06ff269d82d19a8f996`. We reused 449 historical project objects with matching source and object digests, compiling zero old modules. Of these, 448 are in the R28 dependency record. The R27 module `Contacts27` is bound separately to the inherited R27 manifest, whose digest is also recorded by R28. R28's large eighteen-term traces are not imports of the present proof. The stronger R27 module `Twenty27` was unnecessary.

Lean 4.12.0 ran under the shared adaptive Windows guard with one job and one worker. Recorded limits ranged from 5,832,052,736 to 8,589,934,592 bytes. Each slot reserved 8 GiB of headroom. Peak job-tree commitment was 291,352,576 bytes (about 278 MiB). Successful calls took 251.828 seconds in total. With the one failed input the total was 273.531 seconds, excluding archive operations.

The first version of [Middle29](lean/Middle29.lean) tried to use an unavailable name `insert_comm`. The replacement proves the pair equality by membership and commutativity of disjunction. The failure digest, limit, peak and sanitized output are preserved in [the diagnostic index](logs/diagnostics-index.json) and [failure directory](logs/failures). The failed source is recoverable by replacing the two lines beginning with `rw [hw] at e` and `rw [←e];ext i` in `middle_form` with `rw [hw,insert_comm] at e` and `exact e.symm`, retaining indentation and LF endings. No identical successful input was recompiled.
