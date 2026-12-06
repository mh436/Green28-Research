# Reproducing R20

## Inspect the candidate on any platform

Extract the review ZIP, enter its Green28-R20 directory, and run the following with standard-library Python 3.10 or later. The same commands work from R20 in a restored Git checkout.

~~~sh
python -X utf8 -S -B scripts/archive.py --regenerate
python -X utf8 -S -B scripts/controls.py
~~~

The first command checks SHA256SUMS, matches each Lean source to its recorded compile, regenerates the declaration queries, checks their exact printed types and axiom inventory against the archived transcript and digests, and replays the arithmetic controls. This is a lightweight archival replay. To reconstruct the deterministic ZIP, append `--pack` to the first command. Compare the bytes on the matching Python/zlib stack. The independent mathematical tests exercise finite instances and constraint deletions. The infinite-degree theorems are established by Lean proofs.

## Restore the incremental Git bundle

Use an ordinary Git checkout with the public r19 parent present and put the bundle and both artifacts' hash sidecars in the current directory. Verify their SHA-256 first, with `sha256sum -c` or PowerShell's `Get-FileHash -Algorithm SHA256`. Then run

~~~sh
git cat-file -e "5cc6107410236c6dfe2e3ea89e1c9ce832125d40^{commit}"
git bundle verify Green28-R20.bundle
git fetch ./Green28-R20.bundle refs/heads/codex/r20:refs/heads/codex/r20
git switch --detach refs/heads/codex/r20
python -X utf8 -S -B R20/scripts/archive.py --regenerate
~~~

ARCHIVE.json beside the two artifacts lists the commit, parent, hashes and clean restoration results. The restoration test checks the complete increment in a disposable checkout with Windows line-ending conversion enabled and compares the regenerated ZIP byte for byte.

## Check an individual formal proof

The compiler is Lean 4.12.0. The exact compiler digest, package revisions and historical object bindings are in logs/verification.json. For the guarded Windows replay, supply the matching executable, built Mathlib and packages, a Git repository containing r19, and the historical project objects at their module paths under one or more object roots. The archive omits compiler and object caches. A first-time installation over the public network has not been exercised in this round.

Create a private JSON file using absolute local paths. An example layout follows.

~~~json
{
  "history": "D:/green28/public",
  "guard": "D:/green28/shared/r17-adaptive/lean_guard.py",
  "lean": "D:/green28/lean-4.12.0-windows/bin/lean.exe",
  "packages": "D:/green28/dependencies/.lake/packages",
  "object_roots": ["D:/green28/cache/r19", "D:/green28/cache/earlier"]
}
~~~

The byte-identical guard is distributed in scripts/lean_guard.py. All rounds on a Windows host must use its shared lock. From the extracted round directory, the smallest entry for the two primary theorems is

~~~sh
python -X utf8 -S -B scripts/check.py --config site.json QuadraticExclusion20
~~~

Choose QuadraticFactors20 for the general quadratic-order result. To check the entire new import closure, request AuditR20. The driver reuses identical successful inputs after checking their source, dependencies and object digests. It checks one new module at a time, with one worker and the adaptive job-tree limit. The transcript and resource records of a new run can be frozen in a separate checkout by running `python -X utf8 -S -B scripts/freeze.py site.json`. Keep the original timing and memory records for a byte-identical historical archive. The guarded rebuild requires Windows and pre-provisioned, hash-matching historical objects.
