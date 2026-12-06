# Lean kernel verification

The 29 R22 modules, including the audit module, have successful compiler records. The generated audit contains 148 complete type and transitive axiom queries, covering 134 explicitly declared R22 definitions, structures and theorems and 14 prior interfaces. The declarations used for the main results all report precisely \(\{\texttt{propext},\texttt{Classical.choice},\texttt{Quot.sound}\}\). Three queries used no axioms, one used only propext, three used propext and Quot.sound, and 141 used the three listed axioms. [Full types and outputs](logs/audit.txt) · [Machine-readable records](logs/verification.json)

| Raw or normalized interface | Meaning of the formal statement |
|---|---|
| Green28R22.single_fraction_spectrum | For real monic, coefficientwise nonnegative \(A,B\), binary \(AB\), and \(\operatorname{fracs}(A)=\{t\}\), \(2(\deg_{\mathbb Q}u-1)\le\#\operatorname{weightValues}(B)\). The degree is the natural degree of the minimum polynomial. [Source](lean/Spectrum22.lean) |
| Green28R22.seven_fractional_values and seven_fractional_values_right | One strictly fractional position on either specified side forces at least seven different strict values opposite. Both statements accept original factors with initial zeros. [Source](lean/SevenResults22.lean) |
| Green28R22.single_third_coefficients | At arbitrary field degree the three unrestricted branches \((T,Q)=(0,0),(0,1),(1,0)\) respectively give \(C\in\{0,1\},\ \lvert C\rvert\le1,\ \lvert C\rvert\le1\). [Source](lean/ZeroQResults22.lean) |
| Green28R22.quartic_trace_and_second | Field degree four over the rationals implies \(-m_3=m_2=1\) for the monic integer minimum polynomial. [Source](lean/ZeroQResults22.lean) |
| Green28R22.short_quartic_shape | For the actual normalized factors in the short orientation, \(2a\le t,\ d-t<2t+a\), and the unit mask is reciprocal. The input \(a\) must be the first positive unit. [Source](lean/QuarticShape22.lean) |
| Green28R22.single_fraction_quartic_geometry | Returns lowest powers, normalized actual factors, transported index, coefficient, opposite value set, and the direct or reflected short orientation satisfying the shape. [Source](lean/SingleResults22.lean) |

The historical definitions use real polynomial coefficients. In a monic nonnegative factorization with binary product, pairing with the opposite leading unit bounds every coefficient by one. The support-filtered set fracs therefore picks out exactly the strict positions. Taking its image under coeff in weightValues counts distinct real numbers. The quartic shape uses the integer polynomial unitMask and polynomial reversal through its true degree. The witnesses returned by the raw theorem include equalities \(X^lU=A,\ X^rV=B\). The seventh-value proof uses no computing certificate or enumeration as a mathematical premise.

## What ran on this machine

The fixed Lean 4.12.0 compiler, pinned package revisions, guard digest, every changed source hash, successful object hash, and captured output hash are recorded. The adaptive Windows guard admitted one job at a time, with a single compiler worker. All observed process-tree limits and reserves were 8 GiB each. The largest reported process-tree peak among successful and failed calls was 315,584,512 bytes (300.96 MiB). This is the guard's commit high-water metric.

The fixed parent is 00afda5ffa3eac73d74620a509e61b565616b416. We matched the parent Git source and verified object digests for all 334 historical project modules in the import closure, including 16 R21 modules. The parent’s independent review and bundle checksum were also matched. This work performed zero historical project recompilations. The new modules introduce no direct Mathlib imports outside their historical project imports. The source regeneration and ZIP replay use standard Python. The proof checks ran through the project guard. [Handoff](logs/handoff.json) · [Pinned direct-import inventory](evidence/mathlib-imports.json)

There were 25 earlier changed inputs with failed diagnostics, including rejected linter warnings. The original diagnostic SHA-256, a portable path-redacted transcript, and the job-tree record are retained for each. Elaborator error recovery in a failed transcript can print placeholder terms. Every accepted proof source passed the forbidden-declaration scan and every audited declaration passed the transitive dependency whitelist. [Diagnostic inventory](logs/diagnostics-index.json)

The independently reproduced finite controls have their own evidence files. A public-parent plus incremental-bundle restore and byte-identical repack can be checked without Lean. A fresh installation of the toolchain and all dependencies from the internet was outside this run. [Reproduction instructions](REPRODUCE.md)
