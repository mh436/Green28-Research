# 第四层的有限覆盖

表中左列因子为短因子。每组的数字证明给出原子句的反驳、按 R06 变量标签解码的定义等式与语义公式不可满足性。实数层的证明由对应的类型词、禁位见证和归一化分解导出两个因子二值。没有余型的行仍需内核核验其原始 RUP 推导。

| 总次数 | 短次数 | 长次数 | RUP 添加 | 余型 | 源码 |
| ---: | ---: | ---: | ---: | ---: | --- |
| 23 | 5 | 18 | 373 | 0 | [解码与推导](generated/Rup05x18.lean) · [实数分解](generated/Gap05x18.lean) |
| 23 | 6 | 17 | 419 | 0 | [解码与推导](generated/Rup06x17.lean) · [实数分解](generated/Gap06x17.lean) |
| 23 | 7 | 16 | 539 | 6 | [解码与推导](generated/Rup07x16.lean) · [实数分解](generated/Gap07x16.lean) |
| 23 | 8 | 15 | 603 | 0 | [解码与推导](generated/Rup08x15.lean) · [实数分解](generated/Gap08x15.lean) |
| 23 | 9 | 14 | 610 | 0 | [解码与推导](generated/Rup09x14.lean) · [实数分解](generated/Gap09x14.lean) |
| 23 | 10 | 13 | 650 | 0 | [解码与推导](generated/Rup10x13.lean) · [实数分解](generated/Gap10x13.lean) |
| 28 | 5 | 23 | 456 | 6 | [解码与推导](generated/Rup05x23.lean) · [实数分解](generated/Gap05x23.lean) |
| 28 | 6 | 22 | 518 | 0 | [解码与推导](generated/Rup06x22.lean) · [实数分解](generated/Gap06x22.lean) |
| 28 | 7 | 21 | 798 | 88 | [解码与推导](generated/Rup07x21.lean) · [实数分解](generated/Gap07x21.lean) |
| 28 | 8 | 20 | 740 | 4 | [解码与推导](generated/Rup08x20.lean) · [实数分解](generated/Gap08x20.lean) |
| 28 | 9 | 19 | 926 | 8 | [解码与推导](generated/Rup09x19.lean) · [实数分解](generated/Gap09x19.lean) |
| 28 | 10 | 18 | 1,323 | 2 | [解码与推导](generated/Rup10x18.lean) · [实数分解](generated/Gap10x18.lean) |
| 28 | 11 | 17 | 1,433 | 16 | [解码与推导](generated/Rup11x17.lean) · [实数分解](generated/Gap11x17.lean) |
| 28 | 12 | 16 | 1,073 | 0 | [解码与推导](generated/Rup12x16.lean) · [实数分解](generated/Gap12x16.lean) |

23 次合计 6 组、3,194 步、6 个余型。28 次合计 8 组、7,267 步、124 个余型。两者合计 **14 组、10,461 步、130 个余型**。逐组原始词和 LRAT 摘要、生成源码摘要以及实际占据的禁位分布均可复算。[机器可读覆盖](logs/coverage.json) · [R02 原始证书](https://github.com/mh436/Green28-Research/blob/9f37875d6e275b5a5dd970e5be64353942170b23/R02/evidence/finite32-certificates.zip)

23 次的六个余型都在 11 和 12 位有正配对，形式化使用第 11 位。28 次的 124 个余型有 114 个在 13、14、15 位都有正配对。其余恰占据两位，四个只占 13、14，两个只占 13、15，四个只占 14、15。形式证明为每个词选择一个位于 13 或 14 的配对。程序分别从原始两词直接计算整个分布，并检查随附单项见证。先导次数对的第零个词采用随附的 \((0,13)\) 配对；另核验了落在次数 14 的 \((4,10)\) 和 \((6,8)\) 两个配对。[原始见证](review/Green28-R10-gap-witnesses.json) · [先导对照](checks/Witness.lean)

若在 28 次仅指定一个禁位，选 13、14、15 将分别漏掉 4、2、4 个原编码余型。这是类型词的覆盖计数。要证明仅有一个零位也足够，还需为漏掉的词给出实系数排除理由。

此外，当短因子次数至多 4，直接用 R08 的四次因子定理。对于总次数 13 和 18，分别调用 R06 已公开的 (5,8)、(6,7) 和 (5,13)、(6,12)、(7,11)、(8,10) 六个空余型实例。它们属于先前 21 次证明，未计入本轮 14 组。R07 完整 24 次结果留在其独立归档。[次数分派](lean/GapFinite.lean)
