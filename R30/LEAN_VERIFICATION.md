# R30 verification record

## What the kernel checked

R30 compiled 10 new proof files and one query module using Lean 4.12.0 for Windows, release dc2533473114. The [audit source](lean/AuditR30.lean) prints 18 definitions, then the types and transitive axiom lists of all 62 new named theorems and 7 reused declarations. The [captured output](logs/audit.txt) records exactly 69 lists of `[propext, Classical.choice, Quot.sound]`. There is no additional axiom, unchecked computation or proof placeholder. No claim is made about unrelated declarations outside this dependency closure.

| File | New theorems | Accepted compiler time in seconds | Main responsibility |
| --- | ---: | ---: | --- |
| [Coefficient30](lean/Coefficient30.lean) | 7 | 19.203 | Rational coefficient spaces, row isolation and field equality |
| [Prefix30](lean/Prefix30.lean) | 12 | 20.516 | Prefix spaces, finite dimensionality and span bounds |
| [Descent30](lean/Descent30.lean) | 3 | 20.843 | Nested induction and stability |
| [Power30](lean/Power30.lean) | 7 | 21.031 | Integrality, field identification and both powers |
| [Binomial30](lean/Binomial30.lean) | 5 | 21.562 | Symmetric product counting and the general degree bound |
| [Contacts30](lean/Contacts30.lean) | 6 | 20.641 | Original endpoints and shifted rows |
| [Shift30](lean/Shift30.lean) | 4 | 20.281 | Direct translation identities with induction |
| [Products30](lean/Products30.lean) | 7 | 21.875 | Distinct values, erased products and their cardinalities |
| [Reduce30](lean/Reduce30.lean) | 6 | 21.078 | Recover the final square and eliminate one row of products |
| [TwoPositions30](lean/TwoPositions30.lean) | 5 | 21.234 | Polynomial interfaces and degree bounds |
| [AuditR30](lean/AuditR30.lean) | 0 | 38.000 | Definition, type and axiom queries |

The reused interfaces queried explicitly were `mem_fracs`, `fracs_shift`, `split_lowest`, `factor_integral`, `first_deficit`, `last_deficit` and `strict_eq`. The other reused project proofs are covered transitively when used. Historical packages and cached modules were not compiled in this round.

## Correspondence with the statement

* `Green28.Poly` is `Polynomial ℝ`. Both factors are monic. `Nonneg` ranges over all natural indices, and `Binary (A*B)` tests every coefficient. Neither an exponent cutoff nor a condition on constant coefficients occurs.
* The entry point `Green28R30.exactly_two` uses `(Green28R29.strictPositions A).card = 2`. It supplies ordered indices, the field equalities, both conditional dimension bounds and an explicit proof of finite dimensionality. `two_positions` takes the sorted indices directly. The full types, with no ellipses, are at the end of [audit.txt](logs/audit.txt).
* `strictValues B` is a finite image and counts distinct real numbers. The bridge to `fracs` uses nonnegativity, monicity and the binary product bound. Division by 2 is natural division of an even integer.
* `coeffSpan` is the rational span of the range of the coefficient function including its zeros. Powers are Mathlib submodule powers. `asSpace` forgets the additional field structure through the underlying subalgebra. `pairField` adjoins exactly the two real coefficients to ℚ.
* `common_power`, `prefix_power` and `binomial_bound` require only monicity and a binary product. The signed stress tests apply to these theorems. The sharper bound uses the positive-coefficient input at the contact step. `distinct_power` accepts a bound on distinct strict values, without asserting the reduced count for repeated positions.
* The public square equality uses the prefix proof. The separate `shift_elimination` and `shift_equal` queries verify the alternative translation at the level of all coefficient products. Neither Python nor a claim from the literature is a premise.

## Resource and dependency audit

The [machine-readable record](logs/verification.json) pins the R29 parent and its verification file, the R28 supplementary record for TwoEnds27, the compiler, package revisions, 461 imported historical project objects, new input keys, outputs and object hashes. The guard hash is `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`. Historical source bytes were read at the sole parent and matched against the records. The local cache supplied the matching object bytes. The final freeze rechecked the closure and reached all 11 new inputs. This is an incremental local verification with 0 historical module recompilations.

Each compiler invocation held the shared Windows slot with one worker. All observed job limits and reserves were 8 GiB each. The recorded job high-water mark was 274,731,008 bytes, approximately 262 MiB of job commit. This metric does not measure file-backed mappings, process working sets or whole-host usage. Accepted compiler runs took 246.264 seconds. Including seven unsuccessful elaborations, the accumulated compiler time was 390.389 seconds. These totals exclude research, Git and Python time.

## Failed inputs

The [diagnostic index](logs/diagnostics-index.json) binds the original captures to path-redacted copies and the per-attempt [logs](logs/failures). Each failed source has a distinct digest from its accepted successor. No failed result is used as a proof.

| Module | Correction following the diagnostic |
| --- | --- |
| Coefficient30 | Apply the subalgebra order embedding explicitly and generalize the decreasing index before induction. |
| Prefix30 | Expose the zero case of the span-induction predicate before rewriting. |
| Descent30 | Align the successor and addition notation in the dimension inequality for arithmetic automation. |
| Power30 | Supply the explicit submodule to the power-membership lemma. The cascading universe diagnostics then disappeared. |
| Contacts30 | Split the two lag tests explicitly and let the type of the finite sum determine its arguments. |
| Reduce30 | Specify the submodule carrier before taking its rational dimension. |
| Binomial30 | Prove the singleton-union inclusion, disambiguate local hypotheses and use subtype extensionality. |

The unrelated failed cyclotomic test assumption is documented with [the exact controls](proofs/controls-and-failures.md).
