# R18 kernel verification

Lean 4.12.0 (Windows x86-64, commit dc2533473114) checked all 32 final R18 modules. Its binary SHA-256 is 6c452451091de622ead57bcb9e8677dcd20170716c58bee54092d268ee8bc945. Fifteen generated modules consist of the common candidate list, five scalar classifications and nine contact contradictions. Seventeen other modules give structural proofs, the connection to actual factorizations and the audit. All final inputs exited successfully without warnings.

The parent commit is 6ef79842075830c5e7b9518ddf90409dc4ddcab5. Its R17 verification manifest has SHA-256 4f39226c6655a44a065c8cf28a70c29dcb998ba44c70765fd78d48049103a2b0. The parent has the mathematical R17 candidate as its sole parent, and its three public adjustments affect the reproduction instructions, manifest and verification driver. The offline public-parent bundle has SHA-256 c05f0809c1068bad1ba1de6110e68296dc43c751761a354c67c6882421bf6dcb. For 296 historical project modules the driver checked source bytes against Git and object bytes against the recorded digests. The package revisions are in logs/verification.json. A final traversal of the successful R18 records started zero compilers. The clean independent checkout replays the archive and math controls using Python. [Complete object bindings and job records](logs/verification.json)

## Interfaces checked against the mathematics

| Declaration in Green28R18 | Interpretation |
|---|---|
| four_values_of_small_unit_count | For monic \(A,B\in\mathbb R[X]\), nonnegative coefficientwise, and binary \(AB\), \(|\mathrm{fracs}(A)|=1\) and \(|\mathrm{units}(A)|\le4\) imply \(4\le |T_B|\). No normalized-constant or finite-degree hypothesis appears. |
| five_units_of_three_values, four_values_when_right_sparse | The contrapositive and the swapped-factor theorem, with original factorizations as inputs. |
| original_three_ends, original_values_repeat | At the unique original fractional exponent two units occur strictly to either side. Every \(w\in T_B\) has two distinct actual exponents if \(|T_B|=3\). The proofs strip any lowest powers, then shift the witnesses back. |
| true_row_counts, no_endpoint_mass | Every actual occupied fractional column supplies a full sum with nonnegative integer counts. At three values \(1-u(1-u)\) is absent. |
| word_from_product, site_row, exclude_contacts | A single signed integer word extracted from the four-unit factorization simultaneously satisfies all queried rows. Integer arithmetic checks both possible binary output values. Each contact contradiction uses this one word. |
| three_value_quadratic, no_two_weight_residual, third_weight_partner | Complete real rows imply the integral quadratic relation. A norm calculation excludes a residual using only \(u,1-u\) at a third-value column. The partner belongs to the actual unit-row fiber at the same output exponent. |
| span_count, partner_span, two_sites_force_midpoint | The degree bounds concern degrees after stripping lowest powers. The midpoint conclusion quantifies the unit positions and the difference of the two third-value exponents. |

The R17 set fracs excludes coefficients equal to zero or one. The real normalization bound \(0\le a_i,b_j\le1\) makes its members exactly the strict fractional positions in these statements. The set units selects coefficient one. The finite set weightValues is an image of fracs, so its cardinality counts distinct values and its membership asserts actual occurrence.

## Trust, resources and unsuccessful inputs

The audit prints 76 full types and 76 transitive axiom lists. Of these pairs 61 are R18 declarations and 15 are inherited interfaces. Seventy-two lists contain propext, Classical.choice and Quot.sound. Four contain propext and Quot.sound. Every final source passed the project's trust-primitive scan. The finite tables and search splits use ordinary decidable computation checked in Lean's kernel. The test assignments and Python scripts are reproducibility evidence outside the proof term. [Actual type and axiom output](logs/audit.txt) · [Audit module](lean/AuditR18.lean)

One machine-wide Lean slot and one worker were used. The adaptive guard has SHA-256 6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e. Each recorded job received an 8 GiB job-tree cap and 8 GiB reserves. The largest observed whole-job commitment was 7,827,881,984 bytes (7.29 GiB). Windows retains the high-water mark over the job lifetime, so multiple records can have the same figure. Separate memory samples, limits, peaks and exit codes are included for successful and unsuccessful verification.

Nineteen development inputs failed the acceptance checks. They exposed type/coercion and signed-arithmetic obligations, a malformed structure literal, unknown tactic or library names in the pinned version, or linter warnings. Fixes included explicit odd-index and polynomial shift reasoning, denominator clearing by identities, typed affine-coordinate comparisons and smaller generated residual proofs. No failed source or diagnostic served as proof. The original machine-specific failure text was hashed locally and the corresponding redacted diagnostic was included in the archive. [Diagnostic index](logs/diagnostics-index.json)

The reviewer supplied the original nine cores and a local exact replay. Their historical R17 review accompanies the archive. The completed R18 audit records this research run. Independent audit and release of R18 remain with the reviewing side.
