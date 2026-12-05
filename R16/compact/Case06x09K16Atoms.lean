import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x09K16

abbrev p1 {s : Nat} (G : Grid 6 9 s) : Prop := G.a 0=1

abbrev p6 {s : Nat} (G : Grid 6 9 s) : Prop := G.a 5=1

abbrev p7 {s : Nat} (G : Grid 6 9 s) : Prop := G.b 0=1

abbrev p15 {s : Nat} (G : Grid 6 9 s) : Prop := G.b 8=1

abbrev p37 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p50 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 6

abbrev p51 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 7

abbrev p86 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 6

abbrev p117 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 4

abbrev p120 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 5

abbrev p122 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 6

abbrev p163 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 4=G.x 5+G.y 0

abbrev p164 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 0

abbrev p165 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 0

abbrev p166 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 7=G.x 5+G.y 0

abbrev p180 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 5+G.y 2

abbrev p185 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 0+G.y 8=G.x 5+G.y 3

abbrev p248 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 2

abbrev p266 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 6

abbrev p306 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 1+G.y 3=G.x 5+G.y 0

abbrev p307 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 1+G.y 4=G.x 5+G.y 0

abbrev p322 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 2

abbrev p485 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 3+G.y 2=G.x 5+G.y 0

abbrev p521 {s : Nat} (G : Grid 6 9 s) : Prop := G.x 4+G.y 2=G.x 5+G.y 0

abbrev p570 {s : Nat} (G : Grid 6 9 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p571 {s : Nat} (G : Grid 6 9 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p572 {s : Nat} (G : Grid 6 9 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p573 {s : Nat} (G : Grid 6 9 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p574 {s : Nat} (G : Grid 6 9 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p575 {s : Nat} (G : Grid 6 9 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p576 {s : Nat} (G : Grid 6 9 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p577 {s : Nat} (G : Grid 6 9 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p578 {s : Nat} (G : Grid 6 9 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p579 {s : Nat} (G : Grid 6 9 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p580 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p581 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p582 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p583 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p584 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p585 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p586 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p587 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p588 {s : Nat} (G : Grid 6 9 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p589 {s : Nat} (G : Grid 6 9 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p591 {s : Nat} (G : Grid 6 9 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p602 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p604 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p605 {s : Nat} (G : Grid 6 9 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p614 {s : Nat} (G : Grid 6 9 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p615 {s : Nat} (G : Grid 6 9 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p617 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p619 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p620 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p621 {s : Nat} (G : Grid 6 9 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p622 {s : Nat} (G : Grid 6 9 s) : Prop := 10≤G.rank (G.x 3+G.y 6)

abbrev p623 {s : Nat} (G : Grid 6 9 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p632 {s : Nat} (G : Grid 6 9 s) : Prop := 7≤G.rank (G.x 4+G.y 2)

abbrev p646 {s : Nat} (G : Grid 6 9 s) : Prop := 6≤G.rank (G.x 5+G.y 0)

abbrev p647 {s : Nat} (G : Grid 6 9 s) : Prop := 7≤G.rank (G.x 5+G.y 0)

abbrev p649 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 5+G.y 1)

abbrev p650 {s : Nat} (G : Grid 6 9 s) : Prop := 8≤G.rank (G.x 5+G.y 2)

abbrev p651 {s : Nat} (G : Grid 6 9 s) : Prop := 9≤G.rank (G.x 5+G.y 2)

abbrev p653 {s : Nat} (G : Grid 6 9 s) : Prop := 10≤G.rank (G.x 5+G.y 3)

end Green28R16.Case06x09K16

