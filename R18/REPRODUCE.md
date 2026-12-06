# Reproducing the R18 candidate

## Offline from the review ZIP

Extract Green28-R18-review.zip into an empty directory. Open its Green28-R18 subdirectory, which contains this file. The following command uses Python 3.10+ with the standard library. Run it with assertions enabled.

~~~sh
python -X utf8 -S -B scripts/archive.py --regenerate
~~~

It checks the entire SHA256SUMS inventory, reviews the 76 actual type/axiom records and recorded resource limits, reruns the nine contradictions and 33 single-row deletions, reconstructs the 15 generated Lean inputs byte for byte, and checks the signed-index and quadratic residual controls. A ZIP placed alongside this file is also checked against its sidecar. The original reviewer checker can be run independently from the same working directory.

~~~sh
python -I -S -B review/Green28-R18-three-values-check.py
python -X utf8 -S -B scripts/controls.py
python -X utf8 -S -B scripts/partner_controls.py
~~~

The first program prints the nine core outcomes as JSON to standard output. The second also compares explicit deleted-equation assignments with evidence/deleted-rows.json. The third checks radical signs by exact comparisons and includes a case where allowing a nonintegral slope makes a missing-partner equation possible.

## From the release parent and the incremental bundle

Use a disposable clone containing public R17 at 6ef79842075830c5e7b9518ddf90409dc4ddcab5. The R18 bundle and its SHA-256 sidecar are sibling downloads or handoff files. In the following example the bundle is one directory above the clone. The branch in the bundle is codex/r18.

~~~sh
git cat-file -e 6ef79842075830c5e7b9518ddf90409dc4ddcab5^{commit}
git bundle verify ../Green28-R18.bundle
git fetch ../Green28-R18.bundle refs/heads/codex/r18:refs/heads/codex/r18
git switch --detach codex/r18
git rev-parse HEAD^
cd R18
python -X utf8 -S -B scripts/archive.py --regenerate
~~~

In PowerShell, quote the object argument ending in ^{commit} and the argument "HEAD^" if needed. On Windows, Get-FileHash -Algorithm SHA256 reads the file named in the sidecar. On Unix, run sha256sum -c on the sidecar in its directory. A restored checkout with Windows end-of-line conversion must preserve every byte, including the R17 reviewer JSON and the literal proof inputs.

## Rechecking a new Lean theorem

The verification driver uses the locked Windows compiler, Mathlib packages and previously successful project objects. The ZIP omits these large caches. The public R17 reconstruction steps describe the producer of the parent object inventory. A cold download and rebuild of the entire historical toolchain was outside this run. [R17 reconstruction](https://github.com/mh436/Green28-Research/blob/6ef79842075830c5e7b9518ddf90409dc4ddcab5/R17/REPRODUCE.md)

Create a private site.json in the R18 directory with absolute local locations as below. The history repository must contain the **public** R17 commit named above. Packages points to the directory holding the pinned dependency checkouts, including mathlib, with their built libraries. The compiler digest, revisions, and all 296 old module names/source/object digests are listed in logs/verification.json. For a module named Green28.CoefficientWindows, its object is Green28/CoefficientWindows.olean under one listed object root. Provide a list whose union covers the whole recorded closure. The guard must be the shared adaptive entry installed for this machine. The byte-identical source is distributed in scripts/lean_guard.py.

~~~json
{
  "history": "D:/green28/public-checkout",
  "guard": "D:/green28/shared/r17-adaptive/lean_guard.py",
  "lean": "D:/green28/lean-4.12.0-windows/bin/lean.exe",
  "packages": "D:/green28/dependencies/.lake/packages",
  "object_roots": ["D:/green28/cache/r17", "D:/green28/cache/earlier"]
}
~~~

For example, one targeted verification from the directory containing this file is

~~~sh
python -X utf8 -S -B scripts/check.py --config site.json FourValues
~~~

For the local norm theorem the target is ThirdPartner. For all final types and transitive axioms use AuditR18 as the target. The guard serializes all Green28 work on the machine, sets one worker, and measures the process tree. The driver reuses matching records. A new R18 directory with empty .build starts with the new project objects absent. Historical inputs come from their recorded successful builds. An occupied slot, a reserve violation or a failed input is a stop condition for that invocation. The ordinary offline audit above is sufficient for routine archive checks.

To reproduce the deterministic ZIP after validation, run the following in a disposable review checkout with the same Python/zlib stack.

~~~sh
python -X utf8 -S -B scripts/archive.py --pack --regenerate
~~~

After a new, complete guarded audit, scripts/freeze.py site.json can bind the corresponding local object records. scripts/candidate.py --parent-repo PATH creates and restores the single candidate commit relative to R17. The final external ARCHIVE.json records the commit, both hashes and the outcome of a disposable restoration with core.autocrlf=true. The ordinary review commands require neither account credentials nor an API call.
