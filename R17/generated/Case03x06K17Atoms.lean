import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x06K17

abbrev p1 {s : Nat} (G : Grid 3 6 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 3 6 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 3 6 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 3 6 s) : Prop := G.b 0=1

abbrev p5 {s : Nat} (G : Grid 3 6 s) : Prop := G.b 1=1

abbrev p6 {s : Nat} (G : Grid 3 6 s) : Prop := G.b 2=1

abbrev p7 {s : Nat} (G : Grid 3 6 s) : Prop := G.b 3=1

abbrev p8 {s : Nat} (G : Grid 3 6 s) : Prop := G.b 4=1

abbrev p9 {s : Nat} (G : Grid 3 6 s) : Prop := G.b 5=1

abbrev p10 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p11 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p12 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 0

abbrev p15 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p16 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p17 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 1

abbrev p18 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 1

abbrev p19 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p20 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p21 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 2

abbrev p22 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p23 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p24 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p25 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p26 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p27 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p30 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p31 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p32 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p33 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 1

abbrev p34 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 2

abbrev p37 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 3

abbrev p38 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p39 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 4

abbrev p40 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p41 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 0

abbrev p42 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 0

abbrev p43 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 0

abbrev p45 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p46 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 1

abbrev p47 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 1

abbrev p48 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 1

abbrev p49 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p50 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p51 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 2

abbrev p52 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p53 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 3

abbrev p54 {s : Nat} (G : Grid 3 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

end Green28R16.Case03x06K17

