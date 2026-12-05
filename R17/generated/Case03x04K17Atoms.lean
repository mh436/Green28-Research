import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x04K17

abbrev p1 {s : Nat} (G : Grid 3 4 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 3 4 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 3 4 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 3 4 s) : Prop := G.b 0=1

abbrev p6 {s : Nat} (G : Grid 3 4 s) : Prop := G.b 2=1

abbrev p7 {s : Nat} (G : Grid 3 4 s) : Prop := G.b 3=1

abbrev p11 {s : Nat} (G : Grid 3 4 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p12 {s : Nat} (G : Grid 3 4 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p18 {s : Nat} (G : Grid 3 4 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p19 {s : Nat} (G : Grid 3 4 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 2

abbrev p20 {s : Nat} (G : Grid 3 4 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p25 {s : Nat} (G : Grid 3 4 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

end Green28R16.Case03x04K17

