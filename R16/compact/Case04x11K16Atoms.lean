import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x11K16

abbrev p1 {s : Nat} (G : Grid 4 11 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 4 11 s) : Prop := G.a 1=1

abbrev p4 {s : Nat} (G : Grid 4 11 s) : Prop := G.a 3=1

abbrev p5 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 0=1

abbrev p6 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 1=1

abbrev p15 {s : Nat} (G : Grid 4 11 s) : Prop := G.b 10=1

abbrev p16 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p43 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p69 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 8

abbrev p70 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 9

abbrev p82 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p122 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 7

abbrev p124 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 8

abbrev p125 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 9

abbrev p127 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p128 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p129 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p130 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 0

abbrev p138 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p174 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 3+G.y 6

abbrev p177 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 0+G.y 10=G.x 3+G.y 7

abbrev p235 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 9

abbrev p238 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 0

abbrev p291 {s : Nat} (G : Grid 4 11 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p348 {s : Nat} (G : Grid 4 11 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p349 {s : Nat} (G : Grid 4 11 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p353 {s : Nat} (G : Grid 4 11 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p355 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p357 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p359 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p360 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p361 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p362 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p363 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p365 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p366 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p367 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p368 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p369 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p370 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p371 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p372 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p373 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p374 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p375 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p376 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p377 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p378 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p379 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p380 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 1+G.y 8)

abbrev p381 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 0+G.y 9)

abbrev p382 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p383 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 0+G.y 9)

abbrev p384 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 1+G.y 9)

abbrev p385 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 0+G.y 10)

abbrev p386 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 1+G.y 9)

abbrev p387 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 0+G.y 10)

abbrev p389 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 1+G.y 10)

abbrev p390 {s : Nat} (G : Grid 4 11 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p392 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p393 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p395 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p397 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p399 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p400 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p401 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p402 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p403 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p404 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 2+G.y 7)

abbrev p405 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 2+G.y 7)

abbrev p406 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 2+G.y 8)

abbrev p407 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 2+G.y 8)

abbrev p408 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 2+G.y 9)

abbrev p409 {s : Nat} (G : Grid 4 11 s) : Prop := 13≤G.rank (G.x 2+G.y 9)

abbrev p412 {s : Nat} (G : Grid 4 11 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p413 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p414 {s : Nat} (G : Grid 4 11 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p415 {s : Nat} (G : Grid 4 11 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p417 {s : Nat} (G : Grid 4 11 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p419 {s : Nat} (G : Grid 4 11 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p421 {s : Nat} (G : Grid 4 11 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p423 {s : Nat} (G : Grid 4 11 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p425 {s : Nat} (G : Grid 4 11 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p427 {s : Nat} (G : Grid 4 11 s) : Prop := 12≤G.rank (G.x 3+G.y 7)

end Green28R16.Case04x11K16

