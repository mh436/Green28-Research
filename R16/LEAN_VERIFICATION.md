# R16 formal verification

The following declarations were queried from the compiled modules. The final implication has no finite fairness premise or bound on degree.

~~~lean
Green28R16.fair_of_support_card_le_sixteen (F : Green28.Poly) (bits : Green28.Binary F)
  (cap : (Polynomial.support F).card ≤ 16) : Green28.Fair F

Green28R16.Grid.three_extra {r c s : ℕ} (G : Green28R16.Grid r c s) : r + c + 2 ≤ s
~~~

~~~text
'Green28R16.fair_of_support_card_le_sixteen' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

The audit records 89 type and transitive dependency queries, including 7 historical interfaces. There are 230 distinct successfully checked current modules and 43 reused historical project objects. The maximum recorded Windows job-tree commit for successful slots was 1,826,480,128 bytes (1.701 GiB). The guard enforces an 8 GiB whole-job ceiling, a single Lean worker and 8 GiB reserves. Development runs that failed elaboration or allocation are distinct from the successful records. The complete audit and per-module source, object, transcript and cache-key hashes are archived. [Raw type and dependency output](logs/audit.txt) · [Verification manifest](logs/verification.json) · [Failure record](logs/development-notes.json)

The real reduction, saturation, additive order, local weight obstruction, support translation and assembly are proved on `Polynomial ℝ`. A failure of either factor's binarity produces a fractional interior weight on both sides, including after translating away trailing powers. The rank cuts only bound the number of occupied powers. In the 5 by 6 sector both weight clauses cover every possible contributing cell at the two selected sums. No classification by numerical root approximation is used.

Five small sectors transcribe the logical implications as ordinary Lean text. The other 24 use a compact command that constructs lambda terms, applications, and local definitions for the same reverse-unit rule. It calls Lean's checked theorem-declaration interface with kernel type checking enabled. The checker validates the resulting proof against its stated mathematical type. The fractional-case evaluator, Z3, SAT search and original Python frontier enumeration supply no assumptions to the main theorem. No new mathematical postulates, placeholders or native-computation proof shortcuts enter the proof. [Compact proof emitter](lean/SectorResolution.lean) · [Sector certificates](logs/size-pairs.json)

The stronger corner inequality is formalized for the actual counterexample grid with $r,c\ge3$. The paper gives the same argument from the two corner uniqueness assumptions alone; the Lean theorem's type displays the full grid input. The set example verifies the sharpness of the purely geometric claim. The probability reformulation uses the preceding project's equivalence and is not an additional Lean probability theorem in R16.

A full cold build of Lean, Mathlib and the historical rounds was outside this verification. Their pinned inputs and accepted compiled objects were reused. Independent human review of the R16 candidate is pending. [Reproduction commands](REPRODUCE.md)
