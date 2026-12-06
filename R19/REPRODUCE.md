# Reproducing R19

The required Git parent is 1b10de6fe500e67f3ee63350cc3e4ee78dc499cd. The review ZIP contains everything used by the lightweight verification. Use Python 3.10 or later with its standard library. No user-specific directory is assumed. From the extracted Green28-R19 directory, or R19 in the restored Git tree, run

~~~sh
python -X utf8 -S -B scripts/archive.py --regenerate
~~~

This command checks the complete file manifest, all new source and audit bindings, the 73 type and axiom reports, resource and diagnostic records, replays three exact handoff programs plus the support and two-site controls, and regenerates the audit source for comparison. An available review ZIP and its adjacent SHA-256 file are also verified. To reproduce the ZIP bytes on the matching Python/zlib stack, append --pack. To see each finite test, run python -X utf8 -S -B scripts/controls.py. All six five-unit contradictions and their 37 single-row deletions are recomputed. The original evidence and the two scripts use the supplied byte sequences, preserved by .gitattributes.

## Restoring the increment

In a disposable clone of the public project, with the r18 parent already present, place the two hash sidecars beside their artifacts and verify them. On Windows use Get-FileHash -Algorithm SHA256. With sha256sum available, the following commands verify both downloads and restore just the R19 addition.

~~~sh
sha256sum -c Green28-R19-review.zip.sha256
sha256sum -c Green28-R19.bundle.sha256
git cat-file -e 1b10de6fe500e67f3ee63350cc3e4ee78dc499cd^{commit}
git bundle verify Green28-R19.bundle
git fetch ./Green28-R19.bundle refs/heads/codex/r19:refs/heads/codex/r19
git switch --detach refs/heads/codex/r19
python -X utf8 -S -B R19/scripts/archive.py --regenerate
~~~

The archive receipt alongside the bundle gives its candidate commit and tree, complete list of added paths, both outer hashes and the result of restoring into a checkout initially lacking the candidate. Its Windows checkout enables core.autocrlf and checks every restored payload byte. The public parent and the R19 increment are the only project Git inputs to this test.

## Kernel replay with the pinned objects

The full source/axiom records can be inspected and checked for consistency on any platform with the first command. To invoke Lean on the project's Windows verification machine, supply the locked 4.12.0 compiler, the pinned built libraries and the 309 successful historical object files whose source/object hashes are in logs/verification.json. Each object must have its recorded module path below an object root. Byte-identical objects in any layout meeting this condition are usable. The archive omits these historical binaries and the toolchain. For a new machine with none of these caches, they have to be provisioned or reconstructed from preceding rounds. A completely online bootstrap from an empty machine was not tested in R19.

Create a private site.json using the actual locations, for example

~~~json
{
  "history": "D:/green28/public-checkout",
  "guard": "D:/green28/shared/r17-adaptive/lean_guard.py",
  "lean": "D:/green28/lean-4.12.0-windows/bin/lean.exe",
  "packages": "D:/green28/dependencies/.lake/packages",
  "object_roots": ["D:/green28/cache/r18", "D:/green28/cache/older"]
}
~~~

From the R19 directory run

~~~sh
python -X utf8 -S -B scripts/check.py --config site.json AuditR19
~~~

An empty R19 .build directory starts with no R19 objects. The driver checks the Git parent, historical source and object bytes, compiler, dependency revisions and guard digest before using the shared gate. It visits only the requested import closure. For a disputed individual result choose ProductSupport19, Sides19 or OriginalTwo19 as the target. Identical successful inputs are reused. An occupied system slot, a failed input with no correction, or a violation of the system reserve stops the relevant invocation. The adaptive guard, also distributed as scripts/lean_guard.py, must share the machine-wide verification lock.

After an intentional new kernel audit, scripts/freeze.py site.json records that run's times, outputs and memory measurements in the working copy. For a faithful reconstruction of the archived ZIP, retain the archived measurements. An authorized maintainer with the R18 Git objects can run scripts/candidate.py --parent-repo PATH after scripts/archive.py --pack to create and test a local increment. The candidate commit and receipt from this round are provided alongside the ZIP.
