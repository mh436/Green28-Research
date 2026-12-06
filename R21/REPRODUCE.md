# Reproducing R21

## Archive verification on Windows, Linux or macOS

Extract Green28-R21-review.zip and enter Green28-R21, or enter R21 in a restored checkout. Use standard-library Python 3.10 or later with assertions enabled.

~~~sh
python -X utf8 -S -B scripts/archive.py --regenerate
python -X utf8 -S -B scripts/controls.py
~~~

The first command verifies every manifest entry, the public-parent and source bindings, the generated audit module, the recorded theorem types and axiom lists, and the exact controls. Append `--pack` to recreate the ZIP. Its timestamps and entry modes are fixed. Byte-identical compression was checked on the recorded Windows Python/zlib stack. The second command runs full integer polynomial checks and the two supplied independent control programs in temporary directories. Neither replay command starts Lean.

## Recover the research candidate from its parent

An incremental Git bundle needs the R20 parent. From a fresh checkout of the public project, with Green28-R21.bundle accessible in the parent directory, run

~~~sh
git cat-file -e "20882fc57ed24b17501abbff562ccb7eae50a59a^{commit}"
git bundle verify ../Green28-R21.bundle
git fetch ../Green28-R21.bundle refs/heads/codex/r21:refs/heads/codex/r21
git switch --detach codex/r21
python -X utf8 -S -B R21/scripts/archive.py --regenerate
~~~

The offline restoration test starts from a repository containing the parent and lacking the candidate commit. It reads the increment, verifies every new byte with Windows line-ending conversion enabled, regenerates the query source, replays the controls and repacks the review ZIP. The result and the two artifact hashes are in ARCHIVE.json beside the bundle. The researcher delivers a local candidate. The reviewer controls the public release. [Public R20](https://github.com/mh436/Green28-Research/releases/tag/r20)

## Guarded Lean verification on the project machine

The fixed compiler is Lean 4.12.0. The package revisions and portable historical module paths are in [verification.json](logs/verification.json). This round also uses the pinned Mathlib number-field, integral-closure, power-basis and trace libraries. Built copies at the matching revision are needed for a compiler run. The list of direct additions is in [mathlib-imports.json](evidence/mathlib-imports.json). Historical project objects are selected by source and object SHA-256. The R17 WeightRelation object is bound to the R17 manifest contained in the same public R20 tree.

Place a private site.json at a location of your choice. Supply the actual roots for your installation. Each object root contains Lean module paths relative to itself, for example WeightRing.olean or Green28/RealWindows.olean. The history field points to an ordinary or bare repository that can read the public R20 commit. The guard must be the shared project installation with the recorded hash. These example paths can all be changed.

~~~json
{
  "history": "D:/green28/public-research",
  "lean": "D:/green28/toolchain/bin/lean.exe",
  "guard": "D:/green28/shared/r17-adaptive/lean_guard.py",
  "packages": "D:/green28/public-research/lean/.lake/packages",
  "object_roots": ["D:/green28/verified-project-objects"],
  "library_overlay": ["D:/green28/pinned-mathlib/.lake/build/lib"]
}
~~~

A complete prebuilt Mathlib at the normal packages location does not need the optional overlay. For a detached cache, also list package build/lib directories from that cache. On this machine we reused the existing project objects and compiler and fetched the missing public Mathlib cache archives for the pinned imports. The cache transfer worked with an ASCII relative download directory. We checked the missing InnerProductSpace.Basic archive separately, then verified the direct source/object pairs. No historical project module was recompiled. A fresh online installation from an empty toolchain has not been tested here.

From the round directory, the following checks the selected library objects and then the changed module closure. The second command reuses existing successful records for unchanged inputs.

~~~sh
python -X utf8 -S -B scripts/mathlib_inputs.py site.json
python -X utf8 -S -B scripts/check.py --config site.json AuditR21
~~~

To check just the number-field theorem, replace AuditR21 with StandardReal21. For the single-weight proof use SingleResults21. For the field trace and degree in the simple subfield use FieldTrace21. For the all-degree one-half bound use ZeroTrace21. A machine without public-parent objects can still run the full archive replay immediately. An independent source rebuild must first obtain the corresponding older project objects from their pinned historical workflows. The project machine uses the one shared Windows slot for any such work. Imported libraries and compiled objects are excluded from the delivery.
