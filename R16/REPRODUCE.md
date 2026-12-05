# Reproducing R16

The public parent is `bcfbc1ee47f2d5f9e29d8fcbafc068e788bd68ce`. A checkout containing that commit can restore the one-commit incremental bundle. For example, run the following from a disposable checkout of the parent, with the verified bundle in its parent directory.

~~~sh
git bundle verify ../Green28-R16.bundle
git fetch ../Green28-R16.bundle refs/heads/codex/r16:refs/heads/codex/r16
git switch --detach codex/r16
cd R16
~~~

The review ZIP can also be extracted on its own. Run the following commands from the directory containing this file. Python 3.12 was used. These checks need only the standard library.

~~~sh
python -B scripts/archive.py --regenerate
python -I -S -B review/Green28-R16-support-check.py review/Green28-R16-support-evidence.zip
~~~

The first command verifies the frozen inventory, sources, logs, sector totals, audit names and dependencies and regenerates every finite Lean input in a temporary directory. The second replays the separately supplied frontier enumeration, its 1,094 terminal systems, both real-weight obstructions and its controls. To rebuild a byte-comparable review ZIP on the recorded Python/zlib stack, use `python -B scripts/archive.py --pack --regenerate`. The distribution sidecars contain the SHA-256 values of the ZIP and incremental bundle. The inner `SHA256SUMS` covers the payload. The package omits project object files, private site configuration, credentials and installed tools.

## Optional local kernel check

The Windows build driver uses the shared R10 guard. It verifies the exact compiler executable, guard, dependency commits, historic source and object hashes against the pinned records. It needs an existing cache with the historical modules listed in `logs/verification.json`. In an installed project these may be spread over several round-specific object directories, in which case list all of them. The standard-library checks above work without that cache.

Copy `scripts/site.example.json` to `site.json`. Set `history` to the checkout or bare Git database containing the fixed parent, `packages` to the locked Lake package directory, `lean` to the pinned 4.12.0 executable, `guard` to the shared verified guard and `object_roots` to the audited object directories. Relative paths are resolved from the directory where the command runs. Package commits and hashes are in the verification manifest. Fresh toolchain provisioning and download of historical caches are outside the tested replay.

~~~sh
python -B scripts/check.py --config site.json AuditR16
~~~

This checks the transitive imports of the audit and reuses matching successful local R16 records. Each new object is built under the same machine-wide slot, one worker, one Lean thread and an 8 GiB Windows job limit; the guard preserves 8 GiB physical and committed-memory headroom. A busy slot or unavailable memory stops the invocation. For ordinary review of previously accepted inputs use the hash and regeneration command above.

## Optional proof discovery

`evidence/` contains 29 trimmed certificates. The 3 by 3 sector is a direct proof. The occupied-grid and real-weight proofs are in `lean/`, ordinary generated proofs in `generated/` and compact kernel proof expressions in `compact/`. A new certificate for one sector can be searched with Z3, PySAT and a CaDiCaL executable supporting textual LRAT. This route is independent of both basic replays.

~~~sh
python -B scripts/discover.py 3 4 --cadical /path/to/cadical --out fresh-03-04.json.gz
~~~

Use `--library-root` if the Z3 and PySAT modules live in an existing private installation. The research machine used Python 3.12.14, z3-solver 5.4.2, python-sat 1.9.dev25 and CaDiCaL 1.9.5. The CaDiCaL binary had SHA-256 `3ad59fa9ba5ab44f0235410e6fcc90b9322121811662e79773624197a2205c83`. A different solver build may discover a different set of sufficient clauses or a different resolution order. The stored witnesses determine the exact source files used for this candidate.

For the independent path and boundary experiments run `python -B scripts/chain_counts.py` and `python -B scripts/corner_controls.py`. Their JSON summaries are in `logs/`. No API access is needed for any verification step.
