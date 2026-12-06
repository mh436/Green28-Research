# Reproduce the R24 review candidate

## Check the archive and the finite arithmetic

Unpack Green28-R24-review.zip and enter Green28-R24, or enter R24 in the Git checkout described below. Use Python 3.10 or newer, with the standard library and assertions enabled.

~~~sh
python -X utf8 -S -B scripts/archive.py --regenerate
~~~

This checks every manifest entry, regenerates the audit source, compares all recorded Lean types and axiom outputs, validates their object/source dependency keys, and reruns the finite controls. To print the control results on their own, run the following command.

~~~sh
python -X utf8 -S -B scripts/controls.py
~~~

Appending --pack to the first command recreates the review ZIP. Its times, ordering and modes are fixed. Byte-identical compression is checked on Windows with Python 3.12.14 and zlib 1.3.2. The local row and column checks and the two supplied exact control programs run with the Python standard library. The raw-factor result is Green28R24.single_fraction_spectrum_bound in lean/StrongSpectrum24.lean. Its complete type and transitive axioms appear in logs/audit.txt. Lean uses none of their numeric outputs.

## Restore from the published parent

In a clean checkout containing R23, place Green28-R24.bundle in the parent directory and run these commands from the repository root.

~~~sh
git cat-file -e "0a06b0a5ad1ae50c6451a6512242a8f9ee2b2a69^{commit}"
git bundle verify ../Green28-R24.bundle
git fetch ../Green28-R24.bundle refs/heads/codex/r24:refs/heads/codex/r24
git switch --detach codex/r24
python -X utf8 -S -B R24/scripts/archive.py --regenerate
~~~

The increment contains one R24 commit with the published R23 commit as its parent. The review handoff contains a SHA-256 file beside each artifact and an ARCHIVE.json with their joint restoration record. The restore checks Git's Windows line-ending conversion, the byte contents of every R24 file, the exact finite controls, and a byte-identical freshly reconstructed ZIP. Source files from the reviewer have an explicit line-ending exception. [R23 public release](https://github.com/mh436/Green28-Research/releases/tag/r23)

## Check new kernel inputs

Use the exact Lean 4.12.0 Windows binary, pinned Mathlib packages and matching historical project objects from the verified project installation. The current machine uses the shared R17 adaptive guard. A single worker and the single machine-wide admission slot cover every compiler call. The guard compares available physical and commit headroom with the project limits. A guard stop requires checking the recorded reason before proceeding. The matching successful audit on the research machine reused 377 project objects and compiled only new R24 inputs.

Supply a private site.json with the paths for the installation. The history path is any Git repository that can read the specified R23 commit, including a bare repository. Object roots contain Lean module paths relative to the specified root. The library overlay is optional when all pinned Mathlib objects are available in the package build directories.

~~~json
{
  "history": "D:/Green28/public-repository",
  "lean": "D:/Green28/lean-4.12.0/bin/lean.exe",
  "guard": "D:/Green28/shared/r17-adaptive/lean_guard.py",
  "packages": "D:/Green28/public-repository/lean/.lake/packages",
  "object_roots": ["D:/Green28/verified-project-objects"],
  "library_overlay": ["D:/Green28/verified-mathlib/.lake/build/lib"]
}
~~~

From the round directory run the appropriate command for the input requiring verification. The default review for matching successful inputs is the archive check above.

~~~sh
python -X utf8 -S -B scripts/mathlib_inputs.py site.json
python -X utf8 -S -B scripts/check.py --config site.json AuditR24
~~~

The guard reuses exact successful source/dependency records. For a changed or doubtful individual proof replace AuditR24 with its module, such as StrongSpectrum24 or OriginalColumns24. No original project tree or R23 file needs to be edited. Lean objects, toolchains, private configuration and compiler caches are excluded from the artifacts. A new machine must supply the historical objects using the relevant earlier pinned workflows before undertaking an independent source rebuild. The archive verification works without those objects.
