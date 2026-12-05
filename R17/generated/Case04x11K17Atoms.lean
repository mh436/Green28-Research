import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x11K17

abbrev p1 {s : Nat} (G : Grid 4 11 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 4 11 s) : Prop := G.a 1=1

abbrev p4 {s : Nat} (G : Grid 4 11 s) : Prop := G.a 3=1

abbrev p5 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 0=1

abbrev p6 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 1=1

abbrev p7 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 2=1

abbrev p14 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 9=1

abbrev p15 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 10=1

abbrev p16 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p17 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p26 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p27 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p28 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 1

abbrev p29 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 1

abbrev p30 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 1

abbrev p31 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 1

abbrev p32 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 1

abbrev p33 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 1

abbrev p34 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 1

abbrev p35 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p43 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p51 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 4

abbrev p56 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 5

abbrev p57 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 5

abbrev p66 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 7

abbrev p67 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 7

abbrev p68 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 8

abbrev p69 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 8

abbrev p70 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 9

abbrev p71 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p72 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p73 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p81 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p82 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p119 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 6

abbrev p122 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 7

abbrev p124 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 8

abbrev p125 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 9

abbrev p126 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 1=G.x 3+G.y 0

abbrev p127 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p128 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p129 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p130 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 0

abbrev p131 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 0

abbrev p136 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 1

abbrev p138 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p139 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p148 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 2

abbrev p169 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 9=G.x 3+G.y 5

abbrev p170 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 3+G.y 5

abbrev p174 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 3+G.y 6

abbrev p177 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 3+G.y 7

abbrev p179 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 3+G.y 8

abbrev p180 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 3+G.y 9

abbrev p181 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p216 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 4

abbrev p221 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 5

abbrev p227 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 6

abbrev p230 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 7

abbrev p233 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 8

abbrev p234 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 8

abbrev p235 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 9

abbrev p236 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 1=G.x 3+G.y 0

abbrev p237 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 0

abbrev p238 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 0

abbrev p239 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 0

abbrev p247 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 1

abbrev p248 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 1

abbrev p265 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 3

abbrev p271 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 4

abbrev p278 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 5

abbrev p287 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 10=G.x 3+G.y 7

abbrev p289 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 10=G.x 3+G.y 8

abbrev p290 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 10=G.x 3+G.y 9

abbrev p291 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p292 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 0

abbrev p293 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 0

abbrev p301 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 1

abbrev p302 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 1

abbrev p310 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 2

abbrev p325 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 4

abbrev p345 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 10=G.x 3+G.y 9

abbrev p348 {s : Nat} (G : Grid 4 11 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p349 {s : Nat} (G : Grid 4 11 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p355 {s : Nat} (G : Grid 4 11 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p356 {s : Nat} (G : Grid 4 11 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p357 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p358 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p359 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p361 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p362 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p363 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p364 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p365 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p367 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p368 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p369 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p370 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p371 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p373 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p374 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p375 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p376 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p377 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p379 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p380 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p381 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p382 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p383 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p384 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p385 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p386 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p387 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p388 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p389 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p390 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 0+G.y 7)

abbrev p391 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p392 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p393 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p394 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p395 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 1+G.y 7)

abbrev p396 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 0+G.y 8)

abbrev p397 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 1+G.y 8)

abbrev p398 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 0+G.y 9)

abbrev p399 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p400 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 0+G.y 9)

abbrev p401 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 1+G.y 8)

abbrev p402 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 0+G.y 9)

abbrev p403 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 1+G.y 9)

abbrev p404 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 0+G.y 10)

abbrev p405 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 1+G.y 9)

abbrev p406 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 0+G.y 10)

abbrev p407 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 1+G.y 9)

abbrev p408 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 0+G.y 10)

abbrev p410 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 1+G.y 10)

abbrev p411 {s : Nat} (G : Grid 4 11 s) : Prop := 14≤G.rank (G.x 1+G.y 10)

abbrev p412 {s : Nat} (G : Grid 4 11 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p413 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p415 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p416 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p417 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p418 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p419 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p420 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p421 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p422 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p423 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p424 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p425 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p426 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p427 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p428 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p429 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p430 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p431 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p432 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p433 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 2+G.y 7)

abbrev p434 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 2+G.y 7)

abbrev p435 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 2+G.y 7)

abbrev p436 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 2+G.y 8)

abbrev p437 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 2+G.y 8)

abbrev p438 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 2+G.y 8)

abbrev p440 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 2+G.y 9)

abbrev p441 {s : Nat} (G : Grid 4 11 s) : Prop := 14≤G.rank (G.x 2+G.y 9)

abbrev p444 {s : Nat} (G : Grid 4 11 s) : Prop := 15≤G.rank (G.x 2+G.y 10)

abbrev p445 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p446 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p447 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 3+G.y 0)

abbrev p448 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p449 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p450 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p452 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p453 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p455 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p456 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p458 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p459 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p461 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p462 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p464 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p465 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 3+G.y 6)

abbrev p467 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 3+G.y 7)

abbrev p468 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 3+G.y 7)

abbrev p470 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 3+G.y 8)

abbrev p471 {s : Nat} (G : Grid 4 11 s) : Prop := 14≤G.rank (G.x 3+G.y 8)

abbrev p474 {s : Nat} (G : Grid 4 11 s) : Prop := 15≤G.rank (G.x 3+G.y 9)

end Green28R16.Case04x11K17

