# Reproducing the R29 review

Run commands from the directory containing this document. The standalone tests use only Python's standard library. CPython 3.12.14 was used for the recorded run.

## Read-only checks

After checking the SHA-256 sidecar and extracting the review ZIP, run

```powershell
python -X utf8 -S -B scripts/archive.py --full
```

The command checks the twelve Lean source digests, rebuilds the expected audit command text in memory, checks recorded input keys and transitive axiom lists, and repeats the exact local controls. It neither invokes Lean nor treats the controls as a proof. Omit `--full` for a quick check. The ZIP and its sidecar are verified if present in this directory. To run the controls separately use `python -X utf8 -S -B scripts/controls.py`.

[controls.json](evidence/controls.json) includes strict order tests for 1,521 rational parameters in the open half interval. The 198 local families use degrees 2 through 12, all interior p and three rational values of u. At every inspected row both possible product bits are tried, retaining nonnegative coefficients at most one. A prefix stops at the smaller of layer seven and the last permitted layer, with all rows through the corresponding second-column entry. Counts of individual row inspections include shared partial prefixes only when they are actually visited. This is a stress test of row identities, with no assertion of global realizability of these rational parameters.

Additional controls compare forward and backward coordinates for 15,695 choices of d,p,D, and check the three-unit alternatives for 6,974 local arrangements. The coordinate tests include hypothetical configurations, independently of whether their values can be realized by a binary product. Negative controls cover the half boundary, a larger value, a coincident reversed index and the duplicate middle index. See [the report](R29_REPORT.md).

## Kernel verification using the accepted cache

The proof sources are all in [lean](lean). There is no generated SAT data. The recorded environment used Windows, Lean 4.12.0, the package revisions in [verification.json](logs/verification.json) and the shared machine-wide adaptive guard with SHA-256 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`. The included guard source records that input. Use the shared guard entry on the research machine.

In a private `.build/site.json`, fill in the roles in [site.example.json](scripts/site.example.json). Set `history` to a Git database containing the local R28 parent `785b5799163651bb6348f06ff269d82d19a8f996`. The cache directories provide the 449 matching historical project objects. Matching source revisions are read through Git. The old R27 generated-source field is inherited from R28 and is unused in this closure. Temporary data, local configuration, compiler and old objects are outside this delivery.

Ordinary review uses the recorded outputs. When a new verification is justified, the minimal first target is `Length29`. To rebuild from an empty R29 object directory with the historical cache, use

```powershell
python -X utf8 -S -B scripts/check.py --config .build/site.json --rebuild AuditR29
```

This checks the dependency closure in order and reuses matching successes. The guard enforces one job and one worker with system reserves. A compiler failure or guard stop ends the run. Inspect the diagnostic before changing a failed input. The recorded audit output is [audit.txt](logs/audit.txt). A new run produces `.build/run/AuditR29.txt`. No clean installation of the historical toolchain is claimed.

## Archive provenance

`scripts/freeze.py` binds local successful objects and retained diagnostics to their source files. This maintainer step is separate from ordinary reproduction. `scripts/archive.py --pack` writes the review ZIP and its SHA-256. `scripts/candidate.py` creates one local Git increment, restores it into a separate temporary checkout, reruns the full Python checks and compares the repacked ZIP. `ARCHIVE.json`, the ZIP, bundle and sidecars are outside the Git payload. The Git bundle requires its stated parent and can be inspected with `git bundle verify` in a repository that already has that commit.
