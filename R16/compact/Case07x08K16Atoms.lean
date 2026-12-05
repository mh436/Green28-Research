import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case07x08K16

abbrev p1 {s : Nat} (G : Grid 7 8 s) : Prop := G.a 0=1

abbrev p7 {s : Nat} (G : Grid 7 8 s) : Prop := G.a 6=1

abbrev p8 {s : Nat} (G : Grid 7 8 s) : Prop := G.b 0=1

abbrev p15 {s : Nat} (G : Grid 7 8 s) : Prop := G.b 7=1

abbrev p23 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p34 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p38 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p42 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 5

abbrev p43 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 6

abbrev p70 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 5

abbrev p71 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 6

abbrev p74 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p93 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 3

abbrev p96 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 4

abbrev p98 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 5

abbrev p160 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 5=G.x 6+G.y 0

abbrev p161 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 6=G.x 6+G.y 0

abbrev p162 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 6+G.y 0

abbrev p168 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 0+G.y 7=G.x 6+G.y 1

abbrev p226 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 2

abbrev p299 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 1+G.y 4=G.x 6+G.y 0

abbrev p300 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 1+G.y 5=G.x 6+G.y 0

abbrev p301 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 1+G.y 6=G.x 6+G.y 0

abbrev p307 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 1+G.y 6=G.x 6+G.y 1

abbrev p410 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 2+G.y 3=G.x 6+G.y 0

abbrev p412 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 2+G.y 5=G.x 6+G.y 0

abbrev p461 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 5

abbrev p493 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 3+G.y 2=G.x 6+G.y 0

abbrev p494 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 3+G.y 3=G.x 6+G.y 0

abbrev p549 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 4+G.y 2=G.x 6+G.y 0

abbrev p576 {s : Nat} (G : Grid 7 8 s) : Prop := G.x 5+G.y 1=G.x 6+G.y 0

abbrev p610 {s : Nat} (G : Grid 7 8 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p611 {s : Nat} (G : Grid 7 8 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p614 {s : Nat} (G : Grid 7 8 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p615 {s : Nat} (G : Grid 7 8 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p618 {s : Nat} (G : Grid 7 8 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p619 {s : Nat} (G : Grid 7 8 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p622 {s : Nat} (G : Grid 7 8 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p623 {s : Nat} (G : Grid 7 8 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p624 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p625 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p626 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p627 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p628 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p629 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p630 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p631 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p632 {s : Nat} (G : Grid 7 8 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p633 {s : Nat} (G : Grid 7 8 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p642 {s : Nat} (G : Grid 7 8 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p643 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p645 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p646 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p647 {s : Nat} (G : Grid 7 8 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p648 {s : Nat} (G : Grid 7 8 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p649 {s : Nat} (G : Grid 7 8 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p652 {s : Nat} (G : Grid 7 8 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p654 {s : Nat} (G : Grid 7 8 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p656 {s : Nat} (G : Grid 7 8 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p657 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p658 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 3+G.y 3)

abbrev p659 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p661 {s : Nat} (G : Grid 7 8 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p662 {s : Nat} (G : Grid 7 8 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p663 {s : Nat} (G : Grid 7 8 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p665 {s : Nat} (G : Grid 7 8 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p668 {s : Nat} (G : Grid 7 8 s) : Prop := 5≤G.rank (G.x 4+G.y 0)

abbrev p679 {s : Nat} (G : Grid 7 8 s) : Prop := 11≤G.rank (G.x 4+G.y 5)

abbrev p684 {s : Nat} (G : Grid 7 8 s) : Prop := 6≤G.rank (G.x 5+G.y 0)

abbrev p686 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 5+G.y 1)

abbrev p700 {s : Nat} (G : Grid 7 8 s) : Prop := 7≤G.rank (G.x 6+G.y 0)

abbrev p701 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 6+G.y 0)

abbrev p702 {s : Nat} (G : Grid 7 8 s) : Prop := 8≤G.rank (G.x 6+G.y 1)

abbrev p703 {s : Nat} (G : Grid 7 8 s) : Prop := 9≤G.rank (G.x 6+G.y 1)

end Green28R16.Case07x08K16

