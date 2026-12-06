# Reproducing R17

The self-contained review ZIP and the Git bundle provide two entry points. The published bundle includes the research candidate and a release correction for clean, optional Lean builds. The latter requires the R16 parent `23e09ec84e5d408fcccb34a28262c1966d99e6f0`. Each file has a SHA-256 sidecar. Extract the ZIP and open its Green28-R17 directory, or start in a disposable clone containing that parent and run:

~~~sh
git bundle verify ../Green28-R17.bundle
git fetch ../Green28-R17.bundle refs/heads/codex/r17:refs/heads/codex/r17
git switch --detach codex/r17
cd R17
~~~

## Standard-library review

From the directory containing this file, run:

~~~sh
python -B scripts/archive.py --regenerate
python -B scripts/replay_frontier.py
~~~

To check the separate six-column exclusion on its own, run `python -B scripts/four_interiors.py`. This reads the archived Bézout data and checks all 36,015 systems by integer determinant evaluations. Use `--generate` only to regenerate the data by the independent symbolic-minor route.

The first command checks the inner manifest, the whole audit, each sector's mathematical and resolution counts, and the literal-level RUP proofs. It also replays the reviewing side's original tests, the two shapes, exact rational ranks and negative controls. It regenerates every finite Lean input into temporary storage and compares the bytes. The second command exhausts exactly seventeen occupied positions from the independently archived 30-size frontier. Neither command invokes Lean or a solver. Run Python with assertions enabled. The original review script can also be run directly with `python -I -S -B review/Green28-R17-structure-check.py`. To recreate the review ZIP on a matching Python/zlib stack, run `python -B scripts/archive.py --pack --regenerate`.

The main mathematical entry points are in lean/SparseFractions.lean, lean/DoubleContacts.lean, lean/DiameterFold.lean, lean/SupportSeventeen.lean and lean/PrimeSeventeen.lean. The archive check also regenerates the ten small real-algebra source files for five fractional columns and runs the double-contact tests. The complete transitive axiom output is logs/audit.txt. For its relation to the paper definitions see LEAN_VERIFICATION.md.

## Targeted independent kernel work

R17 uses the fixed Windows Lean 4.12.0 compiler, pinned dependencies and the R16 project objects listed in logs/verification.json. In a clean checkout, copy scripts/site.example.json to site.json and set the compiler, Lake package directory, R16 Git history and verified object directories. Paths in the site file are resolved from the directory in which the command runs. The driver identifies a previous failed build by both its module name and its input digest. This lets a clean checkout load the pinned Fin source under its successful project module name. The included guard has the same SHA-256 and Windows global lock name as the shared research installation. A complete first-time network installation of all previous rounds is outside the tested replay.

~~~sh
python -B scripts/check.py --config site.json AuditR17
~~~

The driver verifies compiler and guard bytes, pinned package commits and the historical project source/object bindings. It reconstructs FinGroupR17 under a private module name from the pinned Mathlib file Mathlib/Algebra/Group/Fin/Basic.lean. The project cache lacked this object. The canonical Git blob is checked against the working copy, then rendered with the CRLF bytes used by the recorded Windows compiler input. Both SHA-256 values are recorded. Its original copyright and Apache licence stay with Mathlib. R17 caches new objects under .build. Existing successful entries are compared by digest on later calls. With an empty new-object directory this command will check all R17 dependencies sequentially. For a changed structural proof, pass just its module name, such as SparseFractions or WeightRelation. The full build uses one Lean worker in a single Windows job tree. A busy machine, memory reserve stop or allocation failure requires inspection before further action.

## Search and restoration

The recorded Windows interpreter is Python 3.12.14 with zlib 1.3.2. The project discovery tools available in this installation are python-sat 1.9.dev25, z3-solver 5.4.2.0 and CaDiCaL 1.9.5. The CaDiCaL executable has SHA-256 `3ad59fa9ba5ab44f0235410e6fcc90b9322121811662e79773624197a2205c83`. Certificate replay was also tested with Python site packages disabled.

The plain Python transcripts reproduce the proof from stored certificates. New discovery can use Z3 and PySAT plus a CaDiCaL executable with textual LRAT output. scripts/sectors.py accepts the public R16 directory (including its seed certificates), the local third-party Python library directory, the CaDiCaL executable and optional pairs such as 4,8. It skips already stored certificates. To experiment, use a separate checkout. A fresh solver may find different witnesses. scripts/frontier.py can likewise generate new integer gaps or dual witnesses with its explicit --generate-with-z3 option.

For assembling a new local research candidate after freeze and packaging, scripts/candidate.py --parent-repo PATH creates the single incremental commit in an isolated local object directory, verifies the bundle, restores it into another temporary checkout, byte-compares its files, reruns the complete seventeen-position frontier, and repacks the review ZIP. Both restored checks disable site packages. The Git bundle contains R17 source, certificates, and records. The optional private site settings, dependency caches, raw local-path diagnostics and compiled objects remain on the research machine. All ordinary review commands operate offline.
