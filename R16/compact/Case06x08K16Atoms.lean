import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x08K16

abbrev p1 {s : Nat} (G : Grid 6 8 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 6 8 s) : Prop := G.a 1=1

abbrev p6 {s : Nat} (G : Grid 6 8 s) : Prop := G.a 5=1

abbrev p7 {s : Nat} (G : Grid 6 8 s) : Prop := G.b 0=1

abbrev p8 {s : Nat} (G : Grid 6 8 s) : Prop := G.b 1=1

abbrev p12 {s : Nat} (G : Grid 6 8 s) : Prop := G.b 5=1

abbrev p13 {s : Nat} (G : Grid 6 8 s) : Prop := G.b 6=1

abbrev p14 {s : Nat} (G : Grid 6 8 s) : Prop := G.b 7=1

abbrev p15 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p16 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p17 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 0

abbrev p18 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 0

abbrev p19 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 0

abbrev p20 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 0

abbrev p21 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 0

abbrev p22 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p23 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p28 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p29 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p33 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p34 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p37 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p39 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 4

abbrev p40 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 5

abbrev p41 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 5

abbrev p42 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 6

abbrev p43 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p51 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p52 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p57 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 2

abbrev p58 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p62 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p64 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 3

abbrev p67 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 4

abbrev p69 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 5

abbrev p70 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 6

abbrev p71 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 1=G.x 3+G.y 0

abbrev p73 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p74 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p80 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p81 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p86 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 2

abbrev p88 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 2

abbrev p92 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 3

abbrev p95 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 4

abbrev p97 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 5

abbrev p98 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 6

abbrev p99 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 1=G.x 4+G.y 0

abbrev p101 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 0

abbrev p102 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 0

abbrev p103 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 0

abbrev p109 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 1

abbrev p111 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 1

abbrev p116 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 2

abbrev p120 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 3

abbrev p123 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 4

abbrev p127 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 1=G.x 5+G.y 0

abbrev p129 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 3=G.x 5+G.y 0

abbrev p130 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 4=G.x 5+G.y 0

abbrev p131 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 0

abbrev p132 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 0

abbrev p133 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 5+G.y 0

abbrev p137 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 1

abbrev p138 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 1

abbrev p139 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 5+G.y 1

abbrev p144 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 5+G.y 2

abbrev p148 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 5+G.y 3

abbrev p152 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 5

abbrev p153 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 5+G.y 5

abbrev p154 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 0+G.y 7=G.x 5+G.y 6

abbrev p162 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p163 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 1

abbrev p169 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p173 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p177 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

abbrev p182 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 7=G.x 2+G.y 6

abbrev p191 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 1

abbrev p198 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 2

abbrev p202 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 3

abbrev p209 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 5

abbrev p210 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 6

abbrev p212 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 0

abbrev p220 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 1

abbrev p226 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 2

abbrev p235 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 7=G.x 4+G.y 4

abbrev p240 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 2=G.x 5+G.y 0

abbrev p241 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 3=G.x 5+G.y 0

abbrev p242 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 4=G.x 5+G.y 0

abbrev p243 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 0

abbrev p244 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 0

abbrev p249 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 1

abbrev p250 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 1

abbrev p255 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 2

abbrev p260 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 7=G.x 5+G.y 3

abbrev p264 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 5

abbrev p265 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 7=G.x 5+G.y 5

abbrev p266 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 1+G.y 7=G.x 5+G.y 6

abbrev p267 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p285 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 3

abbrev p289 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 4

abbrev p294 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 7=G.x 3+G.y 6

abbrev p321 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 5

abbrev p323 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 1=G.x 5+G.y 0

abbrev p324 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 2=G.x 5+G.y 0

abbrev p325 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 3=G.x 5+G.y 0

abbrev p326 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 4=G.x 5+G.y 0

abbrev p327 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 0

abbrev p332 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 4=G.x 5+G.y 1

abbrev p339 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 6=G.x 5+G.y 2

abbrev p348 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 6=G.x 5+G.y 5

abbrev p349 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 7=G.x 5+G.y 5

abbrev p350 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 2+G.y 7=G.x 5+G.y 6

abbrev p351 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 1=G.x 4+G.y 0

abbrev p364 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 2

abbrev p376 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 5

abbrev p379 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 1=G.x 5+G.y 0

abbrev p380 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 2=G.x 5+G.y 0

abbrev p381 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 3=G.x 5+G.y 0

abbrev p382 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 4=G.x 5+G.y 0

abbrev p387 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 3=G.x 5+G.y 1

abbrev p398 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 5=G.x 5+G.y 3

abbrev p402 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 6=G.x 5+G.y 4

abbrev p404 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 6=G.x 5+G.y 5

abbrev p405 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 7=G.x 5+G.y 5

abbrev p406 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 3+G.y 7=G.x 5+G.y 6

abbrev p407 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 4+G.y 1=G.x 5+G.y 0

abbrev p408 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 4+G.y 2=G.x 5+G.y 0

abbrev p414 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 4+G.y 2=G.x 5+G.y 1

abbrev p429 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 4+G.y 5=G.x 5+G.y 4

abbrev p432 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 4+G.y 6=G.x 5+G.y 5

abbrev p433 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 4+G.y 7=G.x 5+G.y 5

abbrev p434 {s : Nat} (G : Grid 6 8 s) : Prop := G.x 4+G.y 7=G.x 5+G.y 6

abbrev p437 {s : Nat} (G : Grid 6 8 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p438 {s : Nat} (G : Grid 6 8 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p440 {s : Nat} (G : Grid 6 8 s) : Prop := 3≤G.rank (G.x 1+G.y 0)

abbrev p441 {s : Nat} (G : Grid 6 8 s) : Prop := 3≤G.rank (G.x 0+G.y 1)

abbrev p442 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 1+G.y 0)

abbrev p443 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 0+G.y 1)

abbrev p444 {s : Nat} (G : Grid 6 8 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p445 {s : Nat} (G : Grid 6 8 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p446 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p447 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p448 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p449 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p450 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p451 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p452 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p453 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p454 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p455 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p456 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p457 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p458 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p459 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p460 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p461 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p462 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p463 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p464 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p465 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p466 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p467 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p468 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p469 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p470 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p471 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p472 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p473 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p474 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p475 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p476 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p477 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p478 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p479 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 0+G.y 7)

abbrev p481 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p482 {s : Nat} (G : Grid 6 8 s) : Prop := 11≤G.rank (G.x 1+G.y 7)

abbrev p483 {s : Nat} (G : Grid 6 8 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p486 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p487 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p488 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p489 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p490 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p491 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p492 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p493 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p494 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p495 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p496 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p497 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p498 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p499 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p500 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p501 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p502 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p503 {s : Nat} (G : Grid 6 8 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p506 {s : Nat} (G : Grid 6 8 s) : Prop := 12≤G.rank (G.x 2+G.y 7)

abbrev p507 {s : Nat} (G : Grid 6 8 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p508 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p510 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p511 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p512 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p513 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p514 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p515 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p516 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 3+G.y 3)

abbrev p517 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p518 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p519 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 3+G.y 4)

abbrev p520 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p521 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p522 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p523 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p524 {s : Nat} (G : Grid 6 8 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p525 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 3+G.y 6)

abbrev p526 {s : Nat} (G : Grid 6 8 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p527 {s : Nat} (G : Grid 6 8 s) : Prop := 12≤G.rank (G.x 3+G.y 6)

abbrev p530 {s : Nat} (G : Grid 6 8 s) : Prop := 13≤G.rank (G.x 3+G.y 7)

abbrev p531 {s : Nat} (G : Grid 6 8 s) : Prop := 5≤G.rank (G.x 4+G.y 0)

abbrev p532 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 4+G.y 0)

abbrev p534 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 4+G.y 1)

abbrev p535 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 4+G.y 1)

abbrev p536 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 4+G.y 1)

abbrev p537 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 4+G.y 2)

abbrev p538 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 4+G.y 2)

abbrev p539 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 4+G.y 2)

abbrev p541 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 4+G.y 3)

abbrev p542 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 4+G.y 3)

abbrev p544 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 4+G.y 4)

abbrev p545 {s : Nat} (G : Grid 6 8 s) : Prop := 11≤G.rank (G.x 4+G.y 4)

abbrev p548 {s : Nat} (G : Grid 6 8 s) : Prop := 12≤G.rank (G.x 4+G.y 5)

abbrev p551 {s : Nat} (G : Grid 6 8 s) : Prop := 13≤G.rank (G.x 4+G.y 6)

abbrev p554 {s : Nat} (G : Grid 6 8 s) : Prop := 14≤G.rank (G.x 4+G.y 7)

abbrev p555 {s : Nat} (G : Grid 6 8 s) : Prop := 6≤G.rank (G.x 5+G.y 0)

abbrev p556 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 5+G.y 0)

abbrev p557 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 5+G.y 0)

abbrev p558 {s : Nat} (G : Grid 6 8 s) : Prop := 7≤G.rank (G.x 5+G.y 1)

abbrev p559 {s : Nat} (G : Grid 6 8 s) : Prop := 8≤G.rank (G.x 5+G.y 1)

abbrev p560 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 5+G.y 1)

abbrev p562 {s : Nat} (G : Grid 6 8 s) : Prop := 9≤G.rank (G.x 5+G.y 2)

abbrev p563 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 5+G.y 2)

abbrev p565 {s : Nat} (G : Grid 6 8 s) : Prop := 10≤G.rank (G.x 5+G.y 3)

abbrev p566 {s : Nat} (G : Grid 6 8 s) : Prop := 11≤G.rank (G.x 5+G.y 3)

abbrev p569 {s : Nat} (G : Grid 6 8 s) : Prop := 12≤G.rank (G.x 5+G.y 4)

abbrev p572 {s : Nat} (G : Grid 6 8 s) : Prop := 13≤G.rank (G.x 5+G.y 5)

abbrev p575 {s : Nat} (G : Grid 6 8 s) : Prop := 14≤G.rank (G.x 5+G.y 6)

end Green28R16.Case06x08K16

