# R27 verification record

The Lean work and the external checker have different scopes. The [full audit output](logs/audit.txt) contains the actual declaration types, both residual definitions and all transitive axiom reports. [Verification metadata](logs/verification.json) binds sources, outputs and objects. The external result is proved in [eighteen.md](proofs/eighteen.md).

## Interfaces and boundaries

| Declaration in Green28R27 | Hypotheses and conclusion | Status |
| --- | --- | --- |
| `single_at_least_twenty` | Monic nonnegative real factors, binary product, exactly one fractional position in A. If B has q distinct fractional values then at least max(20,q+10) product positions occur. | Kernel |
| `combined_deficit` | Normalized product, at least two fractional positions on each side. The combined evaluation at 1 is at most r+c−2. | Kernel |
| `eleven_inputs` | Same hypotheses. Necessarily 11≤r+c. | Kernel using R16 |
| `grid_mass` | A normalized pair of nonbinary factors satisfies every real pair and strict third-cell read used here. | Kernel |
| `four_rows` | A mass-equipped four-row grid with at least seven columns and cap 18 is impossible. | Kernel |
| `binary_pair_of_four` | Original monic nonnegative factors, binary product of support at most 18, either support at most four. Both factors binary. | Kernel, no finite hypothesis |
| `ordered_tail` | A normalized nonbinary pair of cap 18 ordered by support must have one of the eight listed sizes. | Kernel |
| `fair_of_eight_sectors` | Assumes `TailClosed` and implies fairness for every binary F of support at most 18. | Kernel reduction, explicit premise |
| `TailClosed` | Every R16 grid of the eight specified sizes and cap 18 gives False. | External exact proof, no Lean inhabitant supplied |

The public interfaces allow arbitrary real coefficients under the sign and monicity assumptions. They require no prescribed degree or constant term. The internal normalized statements have both constant terms 1. Lowest powers are explicitly removed and restored. In the one-fraction bound the cardinality of the set of positions is distinct from the cardinality of the image of the opposing coefficients.

The actual residual requirement is

```lean
def TailSize (r c : Nat) : Prop :=
  (r=5 ∧ 6≤c ∧ c≤10) ∨ (r=6 ∧ 6≤c ∧ c≤8)

def TailClosed : Prop :=
  ∀ {r c s}, TailSize r c → Green28R16.Grid r c s → s≤18 → False
```

A proof of this proposition was not postulated. [Reduce18.lean](lean/Reduce18.lean) accepts it as a parameter. The 15 sizes excluded by analytic arguments and the six full four-row sectors are the 21 kernel cases. The reduction works at cap 18, with no assumption of exactly 18 distinct ranks. It does not assume the previous theorem through 17.

## Scope of actual compilation

* Lean 4.12.0 on Windows, one shared guarded job at a time, one worker. The successful closure has 26 R27 modules, including 14 generated modules totaling 58,598,826 bytes. Their hashes and exact generator inputs are recorded in [generated.json](logs/generated.json). The package omits the expanded text of these 14 modules. The six files of compressed proof data and the generator reproduce it.
* Six full RUP traces entered the kernel, for (4,7) to (4,12) inclusive, with 15,038 roots, 70,326 additions and 2,700,294 hint references. The R16 proof builder constructs ordinary checked theorem terms. For (4,9), the two new clauses and every derived clause are weakened by the negative literal for `Mass G`. Thus the final contradiction accepts that premise. The real grid satisfies it by `grid_mass`. All 11 nonlinear roots from all traces, including the ones for the external tail, have separate checked statements in [Parallel27.lean](lean/Parallel27.lean).
* The final record reuses 447 historical source/object pairs from the parent and its R17 manifest supplement. No historical object was recompiled in place. R17's private finite-group module conflicted with the canonical Mathlib declaration already in the R26 imports. [FoldCompat27.lean](lean/FoldCompat27.lean) recompiles the R17 diameter argument with its canonical import and a distinct namespace. This counts as a new build input, not a new mathematical result. The historical source SHA-256 was `d1ab362d627bb9a7512f5022b73a22e5d00c42ac75a2a4a36b5d5067604ba15f`. The new module digest is `d67a035dc6a8fccec141004d5a17e754a70fe304b0b4fb020dd3fa8a8bd54e0f`.
* The 65 checked queries include 11 historical declarations, six sector conclusions and 48 declarations in the R27 namespace, including definitions and adapted and auxiliary statements. Of these, 63 used exactly `propext`, `Classical.choice`, `Quot.sound`, one used the first and last, and one used no axioms. The query count is not a count of new mathematical results. No unproved declaration, native decision oracle or skipped kernel check was added.
* Successful compiler times total 1,159.528 seconds. The eight rejected source states add 197.937 seconds. These include warnings treated as failures, the import collision and an unsupported pretty-print option in the first audit, all retained in [the diagnostic index](logs/diagnostics-index.json). Only changed or pending modules were subsequently processed. The actual maximum job-tree commit was 2,314,665,984 bytes, about 2.16 GiB. The adaptive job limits varied between 2,601,938,944 bytes and 12 GiB, with system reserves of 8 or 16 GiB. No rebuild from empty historical dependencies was attempted.

The Python certificates were separately checked for all 28 computational sizes, including those with independent analytic closures. This second check is not included in the kernel totals.
