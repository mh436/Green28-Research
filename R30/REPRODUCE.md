# Reproducing R30

All commands in the first two sections run from the folder containing this document. The recorded environment used CPython 3.12.14. Verification scripts use the standard library, with no Python packages, solver or network operation.

## Review without Lean

Check the supplied SHA-256 sidecars against the two files before extraction. For example, in their containing directory use PowerShell.

```powershell
foreach ($name in 'Green28-R30-review.zip','Green28-R30.bundle') {
    $expected = ((Get-Content -LiteralPath "$name.sha256" -Raw).Trim() -split '\s+')[0]
    if ((Get-FileHash -LiteralPath $name -Algorithm SHA256).Hash -ne $expected) { throw "Hash mismatch in $name" }
}
```

After extracting the ZIP, change to the inner `Green28-R30` directory. From a Git checkout, change to `R30`. The complete read-only control command is

```powershell
python -X utf8 -S -B scripts/archive.py --full
```

This recomputes the exact controls, checks all new source digests, dependency input keys, the generated audit text, stored compiler and axiom outputs, diagnostic digests, and resource totals. It also compares ZIP entries and the sidecar if the ZIP is present. Omit `--full` for a shorter archival check. Run `python -X utf8 -S -B scripts/tamper.py` for the six in-memory rejection tests. These checks launch no Lean process. Without the original Git history and caches the archival check can verify the recorded bindings but cannot independently authenticate old object bytes or recheck proofs.

The evidence consists of [exact controls](evidence/controls.json), [definitions, types and axioms](logs/audit.txt), [input and resource records](logs/verification.json) and [failure diagnostics](logs/diagnostics-index.json). On a copy, `scripts/controls.py` and `scripts/audit.py` can regenerate the control JSON and audit source, respectively.

## Guarded compiler verification

This review increment omits toolchains, compiled objects and the private machine configuration. Use Lean 4.12.0 and the revisions in [verification.json](logs/verification.json). The only parent is `874d9a6262c4831f9a874342a9105187edcb2180`. Both the R29 and R28 verification records are read at that commit. Supply the matching 461 project objects and the pinned Mathlib dependency cache. The old generated R27 source option in the configuration is unused by this closure.

Create a private `.build/site.json` based on [site.example.json](scripts/site.example.json). Set `history` to a repository containing the parent, `lean` to the actual compiler, `packages` to the pinned dependency checkouts, `library_overlay` to any additional library roots, and `object_roots` to the ordered old project caches. Use the machine-wide adaptive guard at the location specified by the project's AGENTS.md. The [archived source](scripts/lean_guard.py) records the exact guard input. All compiler work must enter through the shared slot.

Use prior records for identical accepted inputs. For a justified change, select the smallest affected target, for example `Coefficient30`. When a fresh build of the **new** project modules is required in a separate directory with empty R30 objects, the explicit command is

```powershell
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR30
```

The flag permits an empty build and does not force recompilation of matching successes. Compare `.build/run/AuditR30.txt` to [audit.txt](logs/audit.txt). The guard selects its memory limit, enforces one job with one worker and stops for contention or insufficient reserves. A failure requires inspection before any changed proof is tried. No fresh download or rebuild of the historical toolchain was tested.

## Applying the local increment

In a Git repository that already has the R29 parent, set `$bundle` to the absolute path of the supplied bundle. These commands check and inspect the increment without advancing any branch.

```powershell
git bundle verify "$bundle"
git bundle list-heads "$bundle"
git bundle unbundle "$bundle"
```

Use the commit listed for `refs/heads/codex/r30`. Check its single parent and that its entire diff is under `R30/`. The review archive and the Git increment contain the same R30 files. The Git bundle requires its parent. The review ZIP suffices for the read-only Python checks.

The maintainer step `scripts/freeze.py` binds actual compiled objects and raw diagnostics to the portable records. It is separate from routine review. `scripts/archive.py --pack` produces the ZIP and checksum. `scripts/candidate.py --parent-repo <parent-repository>` prepares the isolated local commit, verifies the bundle in a separate temporary repository, compares the restored files, and runs a fresh repack and full controls there. The delivery manifest `ARCHIVE.json`, the ZIP, the bundle and the two SHA-256 files are external to the commit to avoid self-reference.
