import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x10K16

abbrev p1 {s : Nat} (G : Grid 5 10 s) : Prop := G.a 0=1

abbrev p5 {s : Nat} (G : Grid 5 10 s) : Prop := G.a 4=1

abbrev p6 {s : Nat} (G : Grid 5 10 s) : Prop := G.b 0=1

abbrev p15 {s : Nat} (G : Grid 5 10 s) : Prop := G.b 9=1

abbrev p58 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 7

abbrev p59 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 7

abbrev p60 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 8

abbrev p104 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 9=G.x 2+G.y 7

abbrev p105 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 9=G.x 2+G.y 8

abbrev p154 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 0

abbrev p155 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 0

abbrev p156 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 0

abbrev p240 {s : Nat} (G : Grid 5 10 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 8

abbrev p481 {s : Nat} (G : Grid 5 10 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p485 {s : Nat} (G : Grid 5 10 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p489 {s : Nat} (G : Grid 5 10 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p492 {s : Nat} (G : Grid 5 10 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p493 {s : Nat} (G : Grid 5 10 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p496 {s : Nat} (G : Grid 5 10 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p497 {s : Nat} (G : Grid 5 10 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p498 {s : Nat} (G : Grid 5 10 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p499 {s : Nat} (G : Grid 5 10 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p500 {s : Nat} (G : Grid 5 10 s) : Prop := 10≤G.rank (G.x 1+G.y 8)

abbrev p501 {s : Nat} (G : Grid 5 10 s) : Prop := 10≤G.rank (G.x 0+G.y 9)

abbrev p502 {s : Nat} (G : Grid 5 10 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p503 {s : Nat} (G : Grid 5 10 s) : Prop := 11≤G.rank (G.x 0+G.y 9)

abbrev p505 {s : Nat} (G : Grid 5 10 s) : Prop := 12≤G.rank (G.x 1+G.y 9)

abbrev p518 {s : Nat} (G : Grid 5 10 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p520 {s : Nat} (G : Grid 5 10 s) : Prop := 10≤G.rank (G.x 2+G.y 7)

abbrev p521 {s : Nat} (G : Grid 5 10 s) : Prop := 11≤G.rank (G.x 2+G.y 7)

abbrev p522 {s : Nat} (G : Grid 5 10 s) : Prop := 11≤G.rank (G.x 2+G.y 8)

abbrev p523 {s : Nat} (G : Grid 5 10 s) : Prop := 12≤G.rank (G.x 2+G.y 8)

abbrev p546 {s : Nat} (G : Grid 5 10 s) : Prop := 5≤G.rank (G.x 4+G.y 0)

abbrev p547 {s : Nat} (G : Grid 5 10 s) : Prop := 6≤G.rank (G.x 4+G.y 0)

end Green28R16.Case05x10K16

