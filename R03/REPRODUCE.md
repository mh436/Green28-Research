# Reproduce R03

Run from the repository root. The public checkout and the full R03 source package use the same layout. The recorded proof run used Python 3.12 and Lean 4.12.0 (commit prefix dc2533473114). All finite verification commands below use the Python standard library.

## Kernel replay

Install the toolchain named in the project's lean/lean-toolchain. Obtain the dependencies and their compiled library files from the pinned Lake manifest. With an ordinary Lean installation the following commands prepare a new checkout.

```sh
cd lean
lake exe cache get
cd ..
python -B -S R03/repro/check_lean.py --output checked-r03-axioms.txt
```

If Lean is installed outside PATH, append the option `--bin path/to/lean/bin` to the Python command. With a previously populated pinned dependency cache, the replay works offline. It rebuilds the project's own R01, R02 and R03 modules into a new empty directory, excludes the normal project build directory from the import path and asks a new Lean process to print the declarations and their transitive axioms. A successful run exits with status zero. On the same compiler and platform, the text should match the supplied complete log. The first version line may describe a different platform in another environment. [Recorded output](evidence/all-axioms.txt) · [Formal scope](LEAN_VERIFICATION.md)

## Exact certificates and adversarial checks

```sh
python -B -S R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 26
python -B -S R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 32
python -B -S R03/experiments/overlap_search.py --check R03/evidence/overlap-search.json
python -B -S R03/experiments/unequal_witness.py --check R03/evidence/unequal-witness.json
python -B -S R03/experiments/unequal_closed.py --check R03/evidence/unequal-closed.json
python -B -S R03/experiments/compare_supports.py --check R03/evidence/comparison-examples.json
```

The degree-32 checker should return 256 degree splits, 2,762 type pairs, 1,381 identity templates and 122,325 propositional proof steps. It checks the supplied rational identities and the entire propositional coverage proof. The first R03 script replays integer support tests in the one-layer geometry, including enumeration through $k=9$. The second verifies the unequal-degree geometry, actual polynomial products, the cut comparisons and concrete boundary failures. Neither finite support experiment is the proof of the universal structural theorems. [Finite proof method](../R02/proofs/finite-certification.md) · [Adversarial review](proofs/adversarial.md) · [Unequal-degree checks](proofs/unequal-witness.md)

The third R03 script checks the weak inequalities and the exceptional endpoint pairs, including both possible equalities in degree orientation. The fourth compares exact supports with the earlier gap and double-pair tests, including the dense degree-$141r$ family for $1\le r\le16$. [Closed-boundary proof](proofs/unequal-closed.md) · [Recorded integer checks](evidence/unequal-closed.json) · [Support comparisons](evidence/comparison-examples.json)

## Manuscript

```sh
tectonic R03/paper/green28-r03.tex
```

A first TeX build may need the standard TeX packages. The supplied PDF can also be read directly. [Manuscript PDF](paper/green28-r03.pdf) · [LaTeX source](paper/green28-r03.tex) · [Mathematical results](NEW_THEOREMS.md) · [Prior work](NOVELTY_REVIEW.md)
