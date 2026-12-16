# Reproduce the R28 increment

All commands below start in the directory with this document. The original runs used CPython 3.12 with assertions enabled. No third-party Python package, SAT solver, account or network service is needed for the archive checks.

## Review ZIP and source checkout

Check the SHA-256 sidecar before extraction. In PowerShell the first command below runs a lightweight archive audit. The second additionally regenerates the 75 proof fragments one sector at a time, compares their source digests, replays all 309,588 implications and checks the 40 deliberate data mutations. Neither command starts Lean. The audit reads preserved kernel outputs.

```powershell
python -X utf8 -S -B scripts/archive.py
python -X utf8 -S -B scripts/archive.py --regenerate --full
```

The review ZIP contains byte-identical copies of the eight traces in `inputs/R27/evidence/`. An incremental Git checkout instead inherits them from `../R27/evidence/`. The local research layout can use `../Green28-R27/evidence/`. A different parent directory can be supplied with `--previous PATH_TO_R27`. For portable re-packing add `--pack`. The runtime uses fixed ZIP metadata and DEFLATE for text. Byte-identical re-packing was tested on the recorded environment.

To inspect an individual positive case, run the following from the same directory.

```powershell
python -X utf8 -S -B scripts/generate.py 05-09
```

The resulting `generated/Case05x09K18Set0.lean` through `Set2` contain all its roots, and `generated/Case05x09K18.lean` contains the trace and the grid theorem. The full command without a size writes all generated sources. The script compares the full inventory with [the recorded manifest](logs/generated.json). Allow about 290 MB for the generated text and several GB for the optional Lean object cache.

## Kernel route with the historical cache

This route needs the audited object set. The review ZIP does not supply a compiler, library objects or a clean-room build of earlier rounds. Use Windows, Lean 4.12.0, the exact package revisions and the local R27 history at `7bf42489cc702c4dea65299e03852b3a15518f88`. Configure a private `.build/site.json` according to [the example](scripts/site.example.json). Set `history` to a Git repository containing the parent, `r27_generated` to R27's generated-source directory, and the object roots and library paths to the corresponding local caches. Keep `.build` private. The 14 R27 generated sources can be recreated from the parent with this command in the R27 directory if absent.

```powershell
python -X utf8 -S -B scripts/combine.py 04-07 04-08 04-09 04-10 04-11 04-12
```

Use the shared machine-wide adaptive guard. Its digest is `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`. The copy in this directory records that input. The configuration must point at the approved shared entry. A job uses one slot and one thread. It stops when another Lean process appears, the guard refuses the slot or a compiler invocation fails. Preserve diagnostics and change the failed input before proceeding. A missing historical object requires restoration from its accepted cache. This workflow never recompiles it.

For an already verified checkout use the archive checks above. For a justified fresh verification of the increment only, the following two commands materialize the inputs and give the top-level target. The wrapper visits imports in order. It reuses matching successes even with `--rebuild`. Do not run the compiler directly.

```powershell
python -X utf8 -S -B scripts/generate.py
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR28
```

A minimal first target from an empty R28 project cache is `Case05x10K18`. For a specific changed module use its name instead of `AuditR28`. The result of the public checks is in `.build/run/AuditR28.txt`. Compare it to [the original output](logs/audit.txt). The intentionally ill-typed negative control is separate from the import graph. Its source is under [evidence/negative](evidence/negative/Rejected28.lean.txt). It is expected to fail, was run once, and is unnecessary for ordinary reproduction. Only on a separate justified diagnostic run target `Rejected28` after its imports are ready.

## Local archive provenance

`freeze.py` is a maintainer tool to capture a completed research run, including the original failure outputs. It is not part of read-only reproduction. `candidate.py` creates a local, single-parent Git increment, verifies it against the parent, restores it into an empty temporary repository, checks the exact sparse checkout and repacks the review ZIP. A reviewer with the parent can use `git bundle verify` and `git bundle list-heads` without updating any refs. The SHA-256 sidecars and `ARCHIVE.json` are outside the payload to avoid circular references.
