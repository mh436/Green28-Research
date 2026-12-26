# 论文与图解 · Papers and reading guides

[成果总览 · Results](../RESULTS.md) · [项目首页 · Home](../README.md) · [复核方法 · Verification](../VERIFY.md)

## 先看一个例子 · Start with an example

**[三次比值下的跨度定理 · A span bound for ten labels](../notes/span/span.pdf)**<br>
R104–R112 · 6 pages · [中文 1–3](../notes/span/span.pdf#page=1) · [English 4–6](../notes/span/span.pdf#page=4)

两种概率，九个点数，跨度 64。为什么无论第二枚骰子怎样选，都无法得到均匀和？第 2 页可以手算。第 3 页说明如何从一个例子走向任意间距，并区分已经证明的限制与十一点时的两个未决组合。

Why can a first die with the illustrated nine labels and span 64 never work? Page 5 gives a short calculation. Page 6 explains how the proof handles arbitrary gaps and identifies two counts still unresolved at eleven labels.

[双语定理 · Statements](../notes/span/) · [推导 · Detailed proofs](../notes/span/proof.md) · [English guide](../notes/span/english.md) · [Lean index](../notes/span/VERIFY.md)

## 读完整论证 · Read the research draft

**[Uniform sums of independent dice](two-four/paper.pdf)**<br>
Research draft 5 · 28 pages · 26 December 2026 · [中文导读](two-four/paper.pdf#page=25) · [LaTeX](two-four/src/) · [第 4 稿 · Draft 4](https://github.com/mh436/Green28-Research/blob/128ab73d781c569d868cc95de81dabe83ef5a672/papers/two-four/paper.pdf)

| 从哪里开始 · Start | 主题 · Topic | 证明 · Evidence |
|---|---|---|
| [p. 1 · Theorem 1.1](two-four/paper.pdf#page=1) | 至多两种对四种正概率，无表示数上限。<br>Two probability levels against four, with unrestricted representation counts. | [R42](../R42/lean/Uniform42.lean#L70) |
| [p. 2](two-four/paper.pdf#page=2) | 与已有结果比较。<br>Scope and related work. | [引用与证据 · Comparison](../RESULTS.md#weights) |
| [p. 17 · Appendix A](two-four/paper.pdf#page=17) | 三次比值的早期论证。<br>The earlier cubic argument. | [Written argument](../notes/cubic-ratio/) |
| [p. 19 · Appendix B](two-four/paper.pdf#page=19) | 指定三次根下的反射定理及推论。<br>The reflection theorem and its corollary. | [R103](../notes/reflection/) |
| [pp. 25–28](two-four/paper.pdf#page=25) | 中文导读与术语。<br>Chinese reading guide. | [分节导航 · Guide](two-four/) |

**第五稿之后**　[推论 B.2 的结论](../notes/span/lean/Actual106R.lean#L38)现可从实际卷积和比值的三次条件直接在 Lean 中推出。后续跨度定理单列于上方图解与证明，原稿页码和引用版本不变。

**After draft 5**　R106 provides a Lean proof of the conclusion of Corollary B.2 from the actual convolution and the degree-three hypothesis. The new span results are in the separate note above. Draft 5 retains its pagination and original references.

## 早期文稿 · Earlier papers

- [R02 · 有限次数转移 · Degree transfer](../R02/paper/green28-r02.pdf)
- [R03 · 不等次区块 · Blocks of unequal degree](../R03/paper/green28-r03.pdf)
- [R04 · 第二层间距 · Second-layer spacing](../R04/paper/green28-r04.pdf)

[两种对四种阶段报告 · R27–R42 report](../R27-R42.md) · [后续研究路线 · Later notes](../notes/)

本项目由人协调，主要研究和证明工作由 AI 系统完成。文稿尚未经过独立同行评审，不主张优先权。<br>
These are AI-assisted research drafts under human coordination. They have not undergone independent peer review and make no priority claim.
