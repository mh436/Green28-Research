# R35 形式化验收记录

[实测构建记录](logs/verification.json) · [完整类型与公理输出](logs/audit.txt) · [审计源](lean/AuditR35.lean) · [失败索引](logs/diagnostics-index.json)

## 构建范围与依赖

- 固定父提交 `889192c6b29604d85442a7200ea2fb1c3c22f341`，R34 和 R32 验收日志均由入口绑定。开工时先核对 R32 全部 13 个历史源文件和对象。R35 从 `Affine32` 引入实际用到的 R32 模块 10 个，历史闭包共 479 个项目模块。每个按原源码及对象双 SHA-256 复用，历史编译次数 0。外部包依据历史锁定 Git 版本复用。未做从空缓存安装。
- Windows x86-64，Lean 4.12.0，提交 `dc2533473114`。实际使用项目共享 `r17-adaptive/lean_guard.py`，SHA-256 为 `6b7eb86a017bd74538bdb5968ca3c4986586ab05a27ac2aa62ea9e7fc30c576e`。本地随包副本同摘要。一次一个 Windows 作业，一个 Lean 工作线程。物理内存约 63.61 GiB，采样到获取名额时物理可用最低 33.57 GiB，可提交余量最低 21.98 GiB。全部作业上限 8 GiB，物理与提交预留各 8 GiB。
- 新增 22 个证明模块及 1 个审计模块。只有新输入实际编译，成功记录匹配时跳过。日志中 `slot_peak_commit_bytes` 是 Windows 作业树累计峰值提交量，可能包括同一次锁定中较早模块的水位。各次最大值 345,624,576 字节，即 329.61 MiB，不能解释为整个系统总驻留内存。最终成功调用合计 487.751 秒，含开发诊断及负对照累计 770.828 秒，均按受控调用记录累计。
- 所有 85 个新增定理及 12 项历史接口逐一运行 `#check`、`#print axioms`，共 97 项。每项传递公理列表均为 `[propext, Classical.choice, Quot.sound]`。定义和结构另用 `#print`。审计原始输出 SHA-256 为 `301bdebdd23f5091212e496309c1fb5712abb52cb51880d5bb0c656133fb49fd`。成功源码未使用占位证明、原生判定或新增公理。归档检查会对新增输入静态扫描，实际结论以编译及传递公理为准。

## 与书面命题对应

|模块|作用与检查点|
|---|---|
|`Ends35`、`Powers35`、`Project35`|原 R32 有理分解、首尾支撑、共同域幂基、检测非零坐标。`project` 只使用实际二值乘积和幂坐标，未要求权重数取等。|
|`Rays35`、`Tags35`、`Columns35`、`Slope35`|低端 $kp$ 与高端 $E-kt$ 各自的最大非零层标签。`gain` 过滤同层保证不同的读数。`positionCount` 显式接受严格分离。|
|`ReadBit35`、`Pure35`、`Filling35`、`Gap35`|相接时全部投影成为幂。整数性只用在 $i\ne p$ 的系数。`strictOriented` 限 $t<p$，需要 $h\ge2$。|
|`Turn35`、`Separation35`|单位配对排除 $p=t$。反读重新取域基，保留原次数与维数。`strictDegree` 用 R32 的 `degree_three` 提供 $h\ge2$。|
|`Base35`、`Main35`|斜率唯一和正负单位的双向判别、平移、`normalizedCoordinates`、`realCoordinates`、`realPositions`、`realSpectrum`。|
|`Offset35`、`Extra35`|第一次偏离的精确读数和 $q\ge2h-1$。|
|`Secants35`、`IntegerGap35`、`Contacts35`|有符号幂接触次数、整幂间隔、`usefulSize`。有理假设作用于 $v$，偏离量允许任意非零实数。|
|`Triple35`、`Visible35`|`threeColumns` 的 $3h-2$ 以及用原始实系数和任一偏离见证触发的 `realOffset`。|

[第 491 行起](logs/audit.txt#L491)的 `realCoordinates` 只接受原始分解和维数，输出归一化因子、首尾参数、严格分离与计数。`realPositions` 直接以原 $B$ 的 `strictPositions` 计数。`realSpectrum` 接受标明首尾位置的 `Boundary A r t`，该参数可由 `realCoordinates` 得到，且 `Boundary.unique` 保证唯一。其 $r$ 在原坐标下，$p$ 在移位后，$t$ 为从最高次量起的距离。`realOffset` 还需最低非零位置和偏离见证。各接口均为 `Polynomial ℝ`，`strictValues` 是 `strictPositions` 经系数函数所取的像。递推公式中的 `track ... k` 对应书面 $R_k=T_{h-k}$。

## 失败和负对照

[失败目录](logs/failures)有 14 对文本和资源记录。开发期间 12 次编译错误涉及结构继承语法、显式传父结构、幂次改写、自然数下标和实数提升、局部定义、绝对值解析及严格正性。另有一次编译返回 0 但旧名 `div_le_iff` 触发弃用警告，入口按规则拒收，改成 `div_le_iff₀` 后验收。保留诊断中的 Lean 错误恢复文字，不能把它当作成功声明。每次修正均改变了输入摘要。无资源超限后自动重试。

剩余一次为[故意错误的负对照](evidence/Rejected35.lean.txt)。它声称 $2\in\mathrm{gain}(2,-1)$。实际 $(-1)^2=1$，故化简后目标为 `False`，Lean 以退出码 1 拒绝。该文件不在成功证明的导入链内。诊断正文将本机绝对路径改为占位符，保留原始与便携版的两套散列。

## 精确复算口径

[scripts/controls.py](scripts/controls.py) 在形式商代数 $a^{h+1}=1-a$ 中直接构造有理乘积的伴随因子，用向量乘 $a$ 后取最高坐标，不把目标递推作为定义。逐一核测 960 个构造和 3,840 个递推步骤，含 432 处互补斜率下位置分开但同层读数相等的情形。相接的 90 例都在 $p+t$ 行得到 $h$，直接违反二值上界。这些构造只测代数式，不要求商代数为域或输入为真实非负二值分解。

对 84 个有理底数和两种起始比特，枚举 $1\le k\le12$ 内能命中任一排除项的全部斜率，共 4,007 组。25 组确有两次损失，9 组为两次幂接触，16 组为二值和幂各一次。局部对照不承担定理证明。另见[审查流程](REPRODUCE.md)的篡改测试。
