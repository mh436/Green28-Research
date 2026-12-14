# Reproduce R27

Run the following commands from the review directory containing this file. The ZIP includes the complete exact certificates, the human-readable Lean files and deterministic generators. No account, network, Lean installation or third-party Python package is needed for certificate verification. Use normal CPython 3.12 with assertions enabled.

```powershell
python -X utf8 -S -B scripts/archive.py --regenerate --full
```

This verifies all retained root clauses, the integer eliminations and all RUP steps. It checks the eight geometric witnesses against the real roots, repeats the separate reviewer enumeration, rejects damaged test inputs and regenerates the compactly stored Lean inputs for digest comparison. It checks the historical axiom report as recorded data. It starts no compiler. For quick inspection drop both options. With a separate source checkout the ZIP is optional. To build the same review archive use `--pack` on the recorded Python environment.

For individual checks use

```powershell
python -X utf8 -S -B scripts/replay.py --verbose
python -X utf8 -S -B scripts/controls.py --cone
```

The first command checks the 28 cap-18 certificates. The one analytic case is in the R16 source. The second uses only integer operations on exponents. The retained reviewer script is invoked with `18 --no-diameter` and a temporary output path. It enumerates exactly 18 ranks for 36 sizes. It is an independent cross-check. See [proofs/certificate.md](proofs/certificate.md) for the math behind every certificate rule.

## Historical cache and kernel verification

The build used the Windows Lean 4.12.0 executable and the package commits recorded in [logs/verification.json](logs/verification.json). Prepare a local Git database containing R26 commit `51c634d264b8337af2914ee9cb5fcb51847a01aa`, matching Mathlib and package libraries, and the archived project objects. The example [site.example.json](scripts/site.example.json) gives the actual directory roles with placeholder roots. Supply the real shared adaptive guard path in a private configuration. It must match the recorded digest. The copy of the guard included here documents that input. Keep configuration, paths and caches out of the archive.

Build input checks match 447 historical object/source pairs against the R26 manifest and the R17 supplement at that same commit. The latter supplies CornerEquality and CyclicUnique. R17 originally imported a private copy of the finite-group file. Use the canonical Mathlib module with FoldCompat27. The old alias must not also be imported by the same combined target. No previous round was rebuilt. This is a cache-based recipe. A fresh networking/bootstrap test was not performed.

Only for a new object directory or a specific unresolved discrepancy, materialize the six large sectors and run the shared driver. The generated source directory is ignored by Git. Do not use an unguarded Lean invocation or start a second job.

```powershell
python -X utf8 -S -B scripts/combine.py 04-07 04-08 04-09 04-10 04-11 04-12
python -X utf8 -S -B scripts/check.py --config site.json --rebuild AuditR27
```

The driver checks source and dependency hashes, reuses successful matching inputs and stops on the first failure or resource guard event. For a single changed input substitute its module name, without `--rebuild`. Inspect the local `.build/run` folder for new records. The staged audit must match the query list and contain only the permitted standard axioms. The archived failures have diagnostic paths redacted. The historical build counters and timings are observations of this run and need not be identical on another machine. The record-freezing and candidate scripts are maintainer tools and are not required for replay.

## Discovery is optional

The [search driver](scripts/search.py) defaults to the original sibling project layout. It can be run in a separate scratch copy with an empty output directory and explicit `--previous`, `--cadical` and `--library` paths. It uses a PySAT CaDiCaL backend, Z3 and the CaDiCaL executable distributed with the historical Lean toolchain. It reuses only support-equality clauses of matching R17 sizes. The cap is set anew at 18. A solver run can choose different conflicts and identifiers. Its output should be checked independently. The archived bytes are the reproducibility target. The old discovery and transcription helpers retain their historical standalone defaults, so use the R27 entry points above.

To inspect the Git increment, verify the SHA-256 sidecar, then use `git bundle verify` in a repository containing the parent. The bundle carries one local branch `refs/heads/codex/r27` on the specified R26 commit. Only files under `R27/` are added. No fetch, push, remote branch or release is required.
