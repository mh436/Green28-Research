# Reproduce R05 and R06 from a clean checkout

The byte-for-byte historical audit targets **Windows x64**. Install Git for Windows, Python 3.11 or newer (the recorded build used Python 3.12), and the official Lean 4.12.0 Windows x64 toolchain, build `dc2533473114`. Extract the Windows zip and add its `bin` directory to `PATH` in PowerShell. An elan installation with the toolchain `leanprover/lean4:v4.12.0` also works. [Official Lean release and Windows archive](https://github.com/leanprover/lean4/releases/tag/v4.12.0)

Use a full Git clone. The release revision contains this file and both `R05` and `R06`. After publication, check out the release tag or its recorded commit. To review the local candidate, use its Git directory as the clone source. Run from the root of the resulting checkout.

```powershell
git clone https://github.com/mh436/Green28-Research.git Green28
Set-Location Green28
# For a named release, select its release tag or commit here.
python -B replay_r06.py
```

The script makes a separate local checkout of R04 at `de51ed1e6f27ccba2ecca66b8fd4416e82176f73` from the clone's history. It runs `lake exe cache get` for the five imported Mathlib modules and their transitive dependencies in that checkout's `lean` directory. Lake uses the committed manifest, including Mathlib `809c3fb3b5c8f5d7dace56e200b426187516535a`. On first use, GitHub and the Mathlib cache must be reachable. The fixed R02 certificate is already in Git at `R02/evidence/finite32-certificates.zip`, SHA-256 `26cb1e329c15771a84f6f80a8003b973c3f445afa7eb80ef1c4231b35d000ad4`. [Pinned Lake manifest](lean/lake-manifest.json)

For offline replay, supply the installed toolchain executable and a portable directory of the locked Lake packages. Each package keeps its own Git checkout and cached objects in `.lake/build/lib`. These two inputs can live anywhere. For example, given a prepared `toolkit` beside the clean checkout:

```powershell
python -B replay_r06.py --lean ../toolkit/lean/bin/lean.exe --packages ../toolkit/packages
```

Both modes validate all 22 archived R05 hashes, including the build log's 44 original CRLF endings. The script builds the project in a newly allocated empty object directory. It compares 112 regenerated Lean files and four audit outputs byte-for-byte, then compares the 161-module inventory independently of parallel completion order. The historical logs include the full Windows compiler identification. Other platforms can check the mathematics but would need a separately documented comparison for that line. The console and `.replay/verified.json` give the replay result. The exact statements and their transitive axioms are in the release. [Theorems and axioms](R06/logs/final-theorems.txt) · [110 degree pairs](R06/logs/coverage.json)
