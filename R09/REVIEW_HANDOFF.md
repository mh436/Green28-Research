# R08、R09 第四层候选交接

研究 Work 提供源码、数学证明、精确证据及本地 Git 增量包。负责人决定审核结论、发布批次和正式链接。R09 提交不具有独立审阅或同行评审的含义。

## 版本与边界

- 公开父版本为 `r05-r06`，父提交 `2d2b2e5cbd53312a44c588608fc52abb88e67502`。它包含审核过的 R05 和 R06 两次提交。R05、R06 的公开附件已经由负责人匿名复核。Windows 的两次干净构建记录沿用已锁定的依赖与缓存，首次联网取得所有依赖的全过程仍待实测。[正式 Release](https://github.com/mh436/Green28-Research/releases/tag/r05-r06)
- 候选第一笔提交只增量纳入 R08 及其索引和归档设置。R08 审查包 SHA-256 为 `9bdefac05a09c9f3cdf3f111fd3d3599d83b4bac7cb63f4e70faf4fa46eecbe0`，清单 20 项。R08 报告中关于旧版本发布的文字保留当时的历史状态。
- 候选第二笔提交纳入 R09、复现入口、两层证据与阶段索引。本地交付目录 `release/` 中的增量包、校验文件和 Git 对象复核记录由负责人接收，候选不创建公开标签。两轮各自的 SHA-256 清单随源码保存。R07 的 24 次通用结果及 111 次特定分块应用继续在其独立归档内，若负责人选择随版提供，可另用一笔独立提交。
- 宽端交叉无额外公平性或有限次数输入。窄端在两端覆盖 \(B\) 时可用两个原窗。完整第四层的 Lean 定理有明确的 `FairThrough 28` 参数，该参数在本次交付中由 Python 的精确证据支持。中央分数项的纯结构排除及通用 25 至 28 次的内核证明仍待完成。[核验入口](REPRODUCE.md)

## 可供审核的英文版本说明

**Fourth-layer factorizations in Green’s Problem 28.** Let two binary blocks have degree \(d=2g+4\), constant coefficient one and shift \(L=3g+4\). R08 proves that in a crossing nonnegative monic real factorization, short-factor deficit \(p=d-\deg B\ge g\) suffices for both factors to be binary when \(g\ge5\). R09 covers a wide end in either orientation for the same range of \(g\). Writing \(s\) for the last occupied index of \(A\) at or below \(d\), the actual width is \(d-s\). A width of at least \(g\) suffices, without fairness assumptions on either block or window.

The two narrow ends are also covered when they contain the full support of \(B\) and the original end windows are fair. A remaining failure would require a fractional central coefficient in an explicitly bounded range. The R04 compression then reduces the full fourth-layer criterion to fairness of all binary products of degree at most 28. The Lean theorem retains this input. The separately replayed exact R02 certificate supplies it outside Lean. In the resulting criterion \(k=g+4\ge5\), at least one whole block and both original windows are fair. The high window may start with zero. The unrestricted conjecture remains open.

AI systems carried out the mathematical exploration, formalization and local evidence checks. R08 received a targeted review of its sources, manifest, axiom logs and three support examples. The scope of the review and the finite certificate should be reported alongside any later independent review of R09. Project code follows the MIT license and project-owned prose and evidence follow CC BY 4.0. [Licensing and attribution](LICENSE.md)
