# Reproducing R15

The parent revision is `68b68a48c70b54d1b1c5a90c988917f8f93bca27` (r13-r14). The increment contains a single commit on `codex/r15`. All commands below run locally. Relative paths in the build configuration resolve from the shell's current directory. The Python tools use the standard library.

## Restore and inspect

Use an existing clone containing the parent, or extract the review ZIP. With the incremental bundle beside the clone, the following commands verify the prerequisite and restore the candidate into a new worktree.

```sh
git bundle verify ../Green28-R15.bundle
git fetch ../Green28-R15.bundle refs/heads/codex/r15:refs/heads/codex/r15
git worktree add --detach ../r15-inspect codex/r15
cd ../r15-inspect
python -X utf8 -B R15/scripts/archive.py --baseline .
```

For the review ZIP, run `python -X utf8 -B Green28-R15/scripts/archive.py` from its extraction directory. The default check compares all archived hashes, the exact degree-pair coverage, types, axiom records and actual compiler output hashes. The optional `--baseline` takes a checkout containing the published R06 Python files. It regenerates all 27 Lean certificate modules in a temporary directory and checks their recorded byte digests. To reproduce the deterministic ZIP, add `--pack`. The sibling SHA-256 files cover the two independent distribution artifacts.

## Certificates

The supplied ZIP contains 27 text LRAT files and an index. To replay the reviewer's two Python checkers against the published R02 encoding, use the following command in the restored checkout.

```sh
python -X utf8 -B R15/review/Green28-R15-gap-check.py R15/review/Green28-R15-gap-certificates.zip --baseline .
```

To inspect just the 97-step pilot as newly generated Lean text, run the command below, choosing a scratch directory. Omitting `--pair` emits all 27 files. The generator verifies the ZIP and checker digests, the three imported R06 script digests, individual trace hashes, the ordered DIMACS hashes and the exact number of RUP additions.

```sh
python -X utf8 -B R15/scripts/generate.py --baseline . --out scratch-r15 --pair 6 19
```

## Recheck Lean with the pinned Windows caches

The guard and cache requirements are inherited from the shared Green28 verification environment. Use Lean 4.12.0 and the package revisions listed in `logs/verification.json`. The published sources at the parent identify every historical module by path. The project cache from the successful R06 replay supplies `Final` and its certificates. The R10–R14 caches supply the remaining structural imports. A single directory assembled from those caches also works when the module names and bytes match. Package libraries come from the pinned Mathlib checkout and its dependencies.

Create a local JSON file with the following fields, substituting paths on the machine performing the check. The history path can be a normal checkout or a bare repository containing the parent. The guard is the published R10 release version of `R10/scripts/lean_guard.py` installed at the machine's shared verification entry point.

```json
{
  "history": "path/to/parent/checkout",
  "guard": "path/to/shared/lean_guard.py",
  "lean": "path/to/lean-4.12.0-windows/bin/lean.exe",
  "packages": "path/to/lean/.lake/packages",
  "object_roots": ["path/to/verified/project/objects"]
}
```

In a restored checkout the full command is

```sh
python -X utf8 -B R15/scripts/check.py --config site.json --build R15/.build AuditR15
```

The first run from an empty **R15** object directory checks the new modules serially while reusing verified historical objects. On subsequent calls, matching source, dependency, object and output fingerprints suppress repeated compilation. A single target such as `FifthGap06x19`, `Degree35Gap`, `FifthPositive` or `FifthThreshold` limits work to its changed dependencies. The shared guard holds one machine-wide slot for the pending inputs, uses one Lean thread, caps the Windows job tree at 8 GiB and reserves at least 8 GiB of system headroom. On a guard stop, read its reason before undertaking further work.

The frozen report lets a reviewer authenticate a single historical cache directly. During the initial freeze, additional historical objects without R14 object hashes were compared to a second successful cache via the optional `corroborating_roots` list. This round reused the installed compiler and dependency caches. Installation of all dependencies over a fresh network connection was outside the recorded run.

## Where to read the evidence

- `lean/FifthPositive.lean` contains the assembled criterion and its small-parameter strengthening.
- `lean/Degree25Gap.lean`, `lean/Degree30Gap.lean` and `lean/Degree35Gap.lean` contain the standalone finite theorems and their reflections.
- `lean/GapSemantics.lean` connects real nonnegative coefficients, the gap clauses and unsatisfiability. `lean/GapRows.lean` reassembles the rowwise formula equalities.
- `lean/FifthThreshold.lean` contains the touching counterexample and the minimum positive-gap example. `lean/GapControl.lean` checks a Boolean relaxation and its rejected witness.
- `logs/audit.txt` contains the full types and transitive axioms. `logs/pairs.json` links each exact degree pair, source, trace and ordered DIMACS formula. `logs/verification.json` records cache hashes, compiler results and observed job-tree peaks.
