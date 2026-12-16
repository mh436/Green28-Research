# R28 verification record

The [raw audit](logs/audit.txt) contains definitions, full types and transitive axiom reports. The [machine record](logs/verification.json) lists per-module source digests, compiler input keys, project imports, objects and outputs, the historical project closure, the toolchain, package revisions and measured memory. All 79 new modules compiled with Lean 4.12.0. Their only nonempty successful compiler output is the audit.

## Public interfaces

```lean
Green28R28.fair_of_support_card_le_eighteen (F : Green28.Poly) (bits : Green28.Binary F)
  (size : (Polynomial.support F).card ≤ 18) : Green28.Fair F

Green28R28.binary_factors (A B : Green28.Poly) (ma : Polynomial.Monic A) (mb : Polynomial.Monic B)
  (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A * B))
  (size : (Polynomial.support (A * B)).card ≤ 18) : Green28.Binary A ∧ Green28.Binary B
```

`Poly` unfolds to `Polynomial ℝ`. `Binary` requires every coefficient at a natural index to be zero or one, and `Nonneg` requires every coefficient to be nonnegative. `Fair F` quantifies over all monic coefficientwise nonnegative real polynomial factorizations of F. The bound counts occupied powers. There is no bound on the highest exponent, no assumption at exponent zero and no additional assumption on the geometry of the support. The real factor interface also applies to a product denoted by a separate F by rewriting the equality.

| Declaration | Role |
| --- | --- |
| `Green28R27.fair_of_eight_sectors` | Historical implication requiring the proposition `TailClosed` |
| Eight `Green28R16.Case…K18.closed` declarations | New grid contradictions for every s ≤ 18 at the specified sizes |
| `Green28R28.tail_closed` | Supplies that proposition without any premise |
| `Green28R28.fair_of_support_card_le_eighteen` | Direct binary polynomial theorem |
| `Green28R28.binary_factors` | Direct real product theorem |
| `Green28R28.unique_sums` | Injectivity of addition on the two supports under the product hypotheses |
| `Green28R28.exact_eighteen_sizes` | Necessary size pairs for exactly 18 terms, with the smaller support first |

The sector namespace follows R16's transcription convention. Those eight declarations were proved in this run. The [assembly](lean/Eighteen28.lean) uses [three auxiliary results](lean/SupportPairs28.lean) for the two consequences. Their transitive dependencies were also queried.

## Kernel boundary

Each of 17 queries returned `[propext, Classical.choice, Quot.sound]`. The main output reads

```text
'Green28R28.fair_of_support_card_le_eighteen' depends on axioms: [propext, Classical.choice, Quot.sound]
```

These queries comprise one historical interface, eight grid results and eight R28 theorems. They are transitive. There is no extra axiom for a solver, external check or native execution. The generated definitions interpret atoms in the actual grid. Each derived result is a Lean theorem with a proof term submitted through `addDecl`. The compiler command rejects disabled kernel checking. All eight inputs, including the first sector using the earlier term builder, were compiled. The [negative control](evidence/negative/Rejected28.lean.txt) has no import path to the final theorem.

The full R28 project closure contains 470 previously compiled objects including 23 R27 objects. Their original source and object bytes were compared to the pinned records. None was rebuilt. This is an incremental verification in a pinned environment. It does not claim a fresh rebuild of the toolchain or of the project history.

## Execution

* The 75 generated modules took 4,357.141 seconds in aggregate. The other modules took 17.454 seconds for the term generator, 22.328 for the size helpers, 16.156 for the assembly and 293.984 for the audit. Successful compiler invocations totalled 4,707.063 seconds. Including both diagnostics the cumulative compiler wall time was 4,852.345 seconds. These timings exclude orchestration and packaging.
* One shared adaptive Windows job slot, one worker thread. Actual job limits ranged from 1,301,331,968 to 8,589,934,592 bytes. Each slot reserved 8 GiB of system headroom. Peak recorded job-tree commit was 2,100,396,032 bytes (about 1.96 GiB). The counter is cumulative within a slot, so its repeated value across successive modules is not a separate peak measurement for each file.
* The first unsplit (5,9) root input failed with a memory allocation error after 127.782 seconds. Its measured high-water mark was 1,308,643,328 bytes against a 1,301,331,968-byte dynamic cap. The original input digest is in [the layout study](logs/r27-layout.json). The replacement root fragments contained 1,900, 1,382 and 362 clauses. The failed input was never retried unchanged.
* The deliberate in-range slot swap took 17.500 seconds. The compiler rejected the application of clause 7. See [diagnostics](logs/failures) and [the index binding local and sanitized outputs](logs/diagnostics-index.json).
* R28 object files totalled 4,325,225,224 bytes on this installation. The review package omits those caches and uses deterministic generators for the proof text. The eight original compressed inputs occupy 24,172,418 bytes.

See [REPRODUCE.md](REPRODUCE.md) for the separation between inspecting the recorded audit, replaying the exact instructions and running a new kernel check.
