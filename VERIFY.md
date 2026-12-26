# Reproduce the public results

Run the commands from a clone of this public repository. Use Python 3.12 for the recorded run and Lean 4.12.0 for the pinned Lean project. New outputs can be written in a separate scratch directory.

## R104–R112 cubic ratio and first-die span bounds

[Results by topic](RESULTS.md) · [Theorem statements](notes/span/) · [Independent kernel build](notes/span/VERIFY.md) · [Earlier stages](RESULTS.md#rounds)

For a single lightweight check covering the reflection and span results, use Python 3.11 or later. The default command validates the archive and runs the arithmetic checks. It calls the reflection checker below automatically.

```sh
python -I -S -B -X utf8 notes/span/replay.py
```

Use `--records-only` to limit the run to the new archive and the parent record, or `--full` to add the historical finite searches. Use one option at a time. None of these commands compiles Lean. The proof of the ten-label bound is independent of those searches.

| Input | Theorem | Full types and axiom dependencies |
|---|---|---|
| Cubic ratio, arbitrary partner | [Necessary conditions](notes/span/lean/Actual106R.lean#L38) | [R106](notes/span/logs/highlights-106.txt) |
| Two intervals for the count ratio | [Interval bounds](notes/span/lean/Dice109R.lean#L16) | [R109](notes/span/logs/highlights-109.txt) |
| Up to ten labels or four lighter labels | [Ten labels](notes/span/lean/SpanTen112R.lean#L7) · [Four lighter](notes/span/lean/Counts112R.lean#L9) | [R112](notes/span/logs/highlights-112.txt) |

The new record contains 378 Lean modules and 1,217 transitive axiom queries on 1,124 distinct declarations, including repeated checks. The earlier 69 modules are counted separately. For the two-by-four theorem see [R42](R42/REPRODUCE.md). The support-count checks at [19](R33/REPRODUCE.md) and [25](R37/REPRODUCE.md) differ in their dependence on external enumeration.

## R101–R103 reflection theorem

Run this lightweight check at the repository root with Python 3.10+ and assertions enabled.

```sh
python -I -S -B notes/reflection/verify.py
```

This checks the [manifest](notes/reflection/SHA256SUMS) and the recorded inputs, imports, types and axiom output for 69 Lean modules. It matches all 405 coefficient triples, then executes both exact arithmetic replays. It needs no packages or network and does not rebuild Lean. See the [independent build instructions](notes/reflection/README.md#verification) for the pinned compiler, dependencies and order.

The [formal theorem](notes/reflection/lean/Dice103.lean) assumes the specified cubic root and reflection symmetry of the heavy labels. The [earlier classification](notes/cubic-ratio/proofs/guide.md) used to deduce the three-light-label corollary is a written argument. The [paper](papers/two-four/) includes both the proof and a guide in Chinese.

## Historical spacing notes through R100

[Replay the R55–R100 integer checks](notes/type-i/REPRODUCE.md) and read the [proof index](notes/type-i/INDEX.md). These arguments include written reductions. The [paper source](papers/two-four/src/README.md) describes separate algebra and example checks.

## R07

[Regenerate the archived degree-24 sources and check the evidence](R07/). The default replay does not start Lean. Instructions for a separate clean build are given with the generator.

## R05 and R06

[Rebuild the finite result through 21 and the third-layer criterion from a clean Windows x64 checkout](REPRODUCE_R06.md).

## R04

[Rebuild all four rounds and replay the overlap and gap comparisons](R04/REPRODUCE.md).

## R03

[Rebuild the three rounds, check the overlapping windows, and verify the unequal-degree witness](R03/REPRODUCE.md).

## The finite certificate

```sh
python -S R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 26
python -S R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 32
python -S R02/repro/test_certificates.py R02/evidence/finite32-certificates.zip checked-corruptions.json
python -S R02/repro/check_geometry.py checked-geometry.json
```

The first two checks use only integer, rational and Boolean arithmetic from Python's standard library. They cover arbitrary real nonnegative coefficients via necessary support constraints and polynomial identities that exclude every remaining open cube. On degree 32 the counts are 256 degree splits, 2,762 type pairs, 1,381 exact algebraic templates and 122,325 reverse-unit-propagation steps. The supplied certificate has SHA-256 `26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4`. The small truth-table tests compare 1,008 input assignments and reject three deliberately corrupted proofs. [Mathematical justification](R02/proofs/finite-certification.md) · [Recorded output](R02/evidence/finite32-audit.json)

To regenerate the certificates instead of verifying them, install the packages pinned in `R02/requirements-generator.txt` and use CaDiCaL 1.9.5. Run `python R02/repro/make_finite.py 32 generated.zip --cadical <path-to-cadical>` and verify `generated.zip` with the checker above. A solver can find a different valid identity. The checker establishes its exact validity.

## R01 data and formal proofs

```sh
python -m pip install -r requirements.txt
python experiments/reproduce.py
python R02/repro/check_baseline_data.py results checked-baseline.json
```

The first experiment re-creates five files and checks the recorded results. The second rechecks 4,097 support witnesses and 46 negative algebraic coefficients using exact root isolation.

From `lean/`, use the Lean toolchain named in `lean-toolchain`. Lake pins Mathlib and its dependencies in `lake-manifest.json`. An initial build needs those public dependencies or a previously verified local cache.

```sh
cd lean
lake exe cache get
lake build
lake env lean Audit.lean
cd ..
python R02/repro/check_lean.py lean checked-r02-axioms.txt
```

The last command builds the R02 module in a temporary directory and imports it in a second Lean process. It audits seven declarations, including the closed finite-to-gap transfer and the reversal equivalence. The structural results depend only on `propext`, `Classical.choice` and `Quot.sound`. The finite support computation used for the Lean proof through degree 10 has no axiom dependency. The degree-32 Python certificate is a separate proof. [R01 audit](R02/evidence/baseline-axioms.txt) · [R02 audit](R02/evidence/review-axioms.txt) · [Precise formal scope](R02/LEAN_VERIFICATION.md)

The English paper can be rebuilt with `tectonic R02/paper/green28-r02.tex`. Data, proofs and literature notes are included in this checkout. Historical ZIP packaging and internal version references in the reports describe earlier private reviews. The instructions above operate directly on this public tree.
