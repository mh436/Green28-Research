# Uniform sums of independent dice

*At most two distinct probabilities on one die and at most four on the other*

Green28 Research · 20 December 2026 · Research draft 4

If the sum of two independent, finitely supported integer-valued dice is uniform, both dice are fair under the probability bounds above. There is no prior bound on the number of pairs of labels that give a sum. The general conjecture lies beyond this result.

两枚独立骰子只取有限个整数点数。如果一枚骰子各点数的正概率至多有两种，另一枚至多有四种，且点数和在所有可能的和上均匀分布，那么两枚骰子各自公平。每个和都只有一种表示，这是定理推出的结论。

## 中文说明

这是以 R42 多项式定理为核心的独立论文草稿。英文正文按证明逻辑组织，中文摘要与导读在文末。首页的“中文导读”可直接跳转。在交付的 PDF 中，主定理在第 1 页，和前作的对照表在第 2 页，核心证明在第 5 至 7 页，附录 A 在第 17 至 18 页，附录 B 在第 19 至 21 页，中文导读在第 22 至 24 页。

- 修改正文请从 `paper.tex` 进入，分节文件按主文件的顺序载入。附录 A 在 `beyond.tex`，新增的附录 B 在 `spacing.tex`，中文部分在 `chinese.tex`。附录 B 给出局部补量引理并引用已归档的纸面归约与整数核验。
- 已附矢量插图 `shift.pdf`。编排论文无需重新绘图，无需启动 Lean 或调用付费 API。
- 已安装 Python 3.10 以上版本和 Tectonic 时，可在本目录运行 `python build.py`。生成的 `paper.pdf` 会替换本目录同名文件。首次使用可能需要下载 TeX 宏包。已有完整缓存时可运行 `python build.py --offline`。
- 也可使用 `python build.py --engine xelatex`。Windows 下脚本会在临时排版目录读取本机等线字体。其他系统应安装 Noto Sans CJK SC 或 TeX Live 的 Fandol 字体。字体变化可能影响分页。压缩包不分发系统字体文件。
- `checks.py` 提供原有七组代数检查、附录 A 的 192 组范数展开检查以及附录 B 的算例和 528 个门槛代入，需 SymPy。脚本不执行任何 Lean 编译。可选的插图生成器 `figure.py` 需 ReportLab 4。

## Reading and rebuilding

This is an AI-assisted review draft. It is organized around one theorem. The probability argument, general projection lemma and additional corollaries are written mathematics. Section 9 links each main formal claim to the corresponding public Lean declaration. The R42 run is archival. Appendix A in `beyond.tex` is a written supplement. Appendix B in `spacing.tex` cites the [fixed spacing notes](https://github.com/mh436/Green28-Research/tree/5ec3f7e5fa25c7fb6926a49cacb514ed91117359/notes/type-i) for the underlying reductions and symbolic checks. This revision did not rebuild Lean. The draft number tracks the exposition. All formal statements still refer to Git tag `r42`.

The manuscript is split into editable UTF-8 LaTeX files. Use Python 3.10 or newer with either Tectonic or XeLaTeX. Run one of the commands below in this directory. The helper writes `paper.pdf` here and uses an isolated directory for auxiliary files.

```text
python build.py
python build.py --offline
python build.py --engine xelatex
```

The default Tectonic command may fetch missing TeX packages. The offline switch requires a populated cache. On Windows the helper stages the locally installed DengXian fonts when available. The other font choices are Noto Sans CJK SC and FandolHei. With those fonts, a direct build of `paper.tex` is also possible. A change in fonts or TeX packages can alter page breaks.

The prebuilt diagram is included. Optionally regenerate it with `python figure.py` using ReportLab 4. To check selected identities, run `python checks.py` with SymPy 1.14. The seven original groups cover the cubic identity and sign estimate, boundary examples, the five surviving cases, the simplified correlation proof, the delayed readings, the two exceptional branches and the parity calculation. Appendix A adds 192 checks of truncated norm expansions. Appendix B adds two examples and 528 numerical checks. These checks complement the proof and do not establish the general result by themselves.

## Source and attribution

Adapted and reorganized from the [Green28-Research contributors' public revision](https://github.com/mh436/Green28-Research/tree/4ace019b75ff6ce06cdffac30e1b3c347ebf8947). Changes include restructured proofs, a shorter correlation argument, a vector illustration and a Chinese guide. Draft 3 added the R43 cubic-ratio argument. Draft 4 adds a discussion of the R44–R100 restrictions on three lighter labels, a worked deduction and a third page of the Chinese guide. The underlying project exposition is available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See the [project license and attribution](https://github.com/mh436/Green28-Research/blob/4ace019b75ff6ce06cdffac30e1b3c347ebf8947/LICENSE.md). No claim of priority or independent peer review is made.

The archived [type and axiom output](https://github.com/mh436/Green28-Research/blob/4ace019b75ff6ce06cdffac30e1b3c347ebf8947/R42/logs/audit.txt) has SHA-256 `4578e0d4a77c8e04b28b76c57df1c86eb0bddee2cce4a3645aa02bb4e01326f5`.
The [historical verification log](https://github.com/mh436/Green28-Research/blob/4ace019b75ff6ce06cdffac30e1b3c347ebf8947/R42/logs/verification.json) has SHA-256 `dcdfc3090c6d5664c1e4472f31ded2068895bf13c1cd5c8530111ad9ec11b45d`.

`SHA256SUMS` covers the files shipped in this source directory, excluding the checksum list itself.
