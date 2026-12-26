# Uniform sums of independent dice

*Two probability bounds and a reflection theorem* · Green28 Research · 26 December 2026 · Research draft 5

[PDF](../paper.pdf) · [Reading guide](../README.md) · [LaTeX entry](paper.tex) · [Reflection theorem and audit](../../../notes/reflection/)

## 中文说明

正文研究两种对四种的公平性定理。附录 A 给出三次比值的必要条件。第 5 稿把附录 B 改为反射定理及证明，第二枚不受概率种数限制。原间距附录保存在[第四稿](https://github.com/mh436/Green28-Research/blob/128ab73d781c569d868cc95de81dabe83ef5a672/papers/two-four/paper.pdf#page=19)。新稿第 19–24 页可单独阅读，中文导读在第 25–28 页。

编辑时从 `paper.tex` 进入。`beyond.tex` 是附录 A，`spacing.tex` 沿用文件名，现为附录 B 的统一证明，`chinese.tex` 是中文导读。已附矢量图 `shift.pdf`。运行 `python build.py` 会在当前源码目录写出 `paper.pdf`，不会改写上层归档的 PDF。首次排版可能要下载 TeX 宏包。缓存完整时可用 `python build.py --offline`。也可直接选 XeLaTeX。重排版不调用 Lean。

`python checks.py` 需要 SymPy，复核选定代数式、表格、算例和区间变换。完整的反射证据另见[两套精确验算与构建记录](../../../notes/reflection/README.md#verification)。本稿使用既有 Lean 记录，不要求重新编译。

## Reading and rebuilding

The [two-by-four theorem](https://github.com/mh436/Green28-Research/blob/4ace019b75ff6ce06cdffac30e1b3c347ebf8947/R42/lean/Uniform42.lean#L70) has a Lean proof for polynomials. Appendix B gives a separate theorem with a proof for finite convolution on integer labels at [revision `5b9ff7ea6bbb`](https://github.com/mh436/Green28-Research/tree/5b9ff7ea6bbbbef642c63feff96d1cae0292a1ab/notes/reflection). The written classification used by Corollary B.2 lies outside that formal proof. The appendix file keeps its historical name, `spacing.tex`.

The manuscript is split into editable UTF-8 LaTeX files. Use Python 3.10 or newer with either Tectonic or XeLaTeX. Run one of the commands below in this directory. The helper writes `paper.pdf` here and uses an isolated directory for auxiliary files.

```text
python build.py
python build.py --offline
python build.py --engine xelatex
```

The default Tectonic command may fetch missing TeX packages. The offline switch requires a populated cache. On Windows the helper stages the locally installed DengXian fonts when available. The other font choices are Noto Sans CJK SC and FandolHei. With those fonts, a direct build of `paper.tex` is also possible. A change in fonts or TeX packages can alter page breaks.

The prebuilt diagram is included. Optionally regenerate it with `python figure.py` using ReportLab 4. To check selected identities, run `python checks.py` with SymPy 1.14. The seven original groups cover the cubic identity and sign estimate, boundary examples, the five surviving cases, the simplified correlation proof, the delayed readings, the two exceptional branches and the parity calculation. Appendix A adds 192 checks of truncated norm expansions. Appendix B adds norm and empty-row identities, a check on the common readings, the linear score at an endpoint, and a symbolic verification of the interval basis. These are checks on the exposition. The full verification of all nine score matrices is in the [proof archive](../../../notes/reflection/).

## Source and attribution

Adapted from the Green28-Research contributors' public work under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See the [license and attribution](../../../LICENSE.md). Draft 3 introduced the cubic-ratio argument. Draft 4 gave the case I spacing bounds. Draft 5 replaces that appendix with a uniform exclusion, its hypotheses, and an expanded Chinese guide. The preceding notes remain available in the [spacing archive](../../../notes/type-i/). No claim of priority or independent peer review is made.

The archived [type and axiom output](https://github.com/mh436/Green28-Research/blob/4ace019b75ff6ce06cdffac30e1b3c347ebf8947/R42/logs/audit.txt) has SHA-256 `4578e0d4a77c8e04b28b76c57df1c86eb0bddee2cce4a3645aa02bb4e01326f5`.
The [historical verification log](https://github.com/mh436/Green28-Research/blob/4ace019b75ff6ce06cdffac30e1b3c347ebf8947/R42/logs/verification.json) has SHA-256 `dcdfc3090c6d5664c1e4472f31ded2068895bf13c1cd5c8530111ad9ec11b45d`.

`SHA256SUMS` covers the files shipped in this source directory, excluding the checksum list itself.
