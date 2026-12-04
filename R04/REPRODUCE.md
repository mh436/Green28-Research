# Reproduce R04

Run these commands from the repository root in the public checkout or extracted R04 package. They use Python 3.12 and the standard library. The paper sources and all project-owned mathematical components are included. [Theorems and scope](NEW_THEOREMS.md)

## Clean Lean replay

Install the toolchain specified in lean/lean-toolchain. Populate the Lake dependencies at the revisions in lean/lake-manifest.json. With an existing installation:

```sh
cd lean
lake exe cache get
cd ..
python -B -S R04/repro/check_lean.py --output checked-r04-axioms.txt
```

Alternatively append `--bin path/to/lean/bin`. With the pinned dependency cache present, the kernel replay works offline. The R04 runner uses the R03 checker, verifies each dependency revision, excludes the project build cache, compiles the four rounds into an empty temporary directory, then imports the results into fresh Lean processes. Compare the declaration types and axiom output to the recorded log. The first compiler-version line identifies the operating system. [Full log](evidence/all-axioms.txt) · [What each statement verifies](LEAN_VERIFICATION.md)

## Independent exact checks

```sh
python -B -S R04/experiments/gap_comparison.py --check R04/evidence/gap-comparison.json
python -B -S R04/experiments/overlap_geometry.py --check R04/evidence/overlap-geometry.json
python -B -S R04/experiments/referee_geometry.py
python -B -S R02/repro/check_finite.py R02/evidence/finite32-certificates.zip --max-degree 32
```

The first command compares all adjacent cuts in both directions on 42 unequal examples and checks the optimized transfer ranges. The second checks occupied supports, forced unit products, and the correspondence of ordered convolution indices. The JSON contains the strata and counts for exact replay. The referee script independently checks dense and sparse examples, width-two endpoint pairs and the central-row ordering. These support calculations have no floating-point tolerances. They test or certify the stated discrete conditions. The structural theorems have separate universal proofs. The last command reads the historical exact certificate. It verifies 256 possible degree splits, 2,762 candidate coefficient-type pairs, 1,381 algebraic identity templates and 122,325 propositional proof steps. No degree-66 certificate is required for the other results. [Historical finite proof](../R02/proofs/finite-certification.md)

## English manuscript

```sh
tectonic R04/paper/green28-r04.tex
```

A first TeX run may fetch standard fonts. Both versions remain independently accessible. [R04 PDF](paper/green28-r04.pdf) · [R04 LaTeX](paper/green28-r04.tex) · [R03 PDF](../R03/paper/green28-r03.pdf)
