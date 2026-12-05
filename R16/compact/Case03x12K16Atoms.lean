import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x12K16

abbrev p1 {s : Nat} (G : Grid 3 12 s) : Prop := G.a 0=1

abbrev p3 {s : Nat} (G : Grid 3 12 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 0=1

abbrev p15 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 11=1

abbrev p79 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 9

abbrev p80 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 9

abbrev p81 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 10

abbrev p83 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p84 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p85 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 0

abbrev p146 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 2+G.y 9

abbrev p147 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 2+G.y 10

abbrev p213 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 11=G.x 2+G.y 10

abbrev p221 {s : Nat} (G : Grid 3 12 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p225 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p229 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p232 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p233 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p236 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p237 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p240 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p241 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p244 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p245 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p248 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 1+G.y 8)

abbrev p249 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 0+G.y 9)

abbrev p252 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 1+G.y 9)

abbrev p253 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 0+G.y 10)

abbrev p254 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 1+G.y 9)

abbrev p255 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 0+G.y 10)

abbrev p256 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 1+G.y 10)

abbrev p257 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 0+G.y 11)

abbrev p258 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 1+G.y 10)

abbrev p259 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 0+G.y 11)

abbrev p261 {s : Nat} (G : Grid 3 12 s) : Prop := 14≤G.rank (G.x 1+G.y 11)

abbrev p262 {s : Nat} (G : Grid 3 12 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p263 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p270 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p272 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p274 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p276 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 2+G.y 7)

abbrev p278 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 2+G.y 8)

abbrev p280 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 2+G.y 9)

abbrev p282 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 2+G.y 10)

abbrev p283 {s : Nat} (G : Grid 3 12 s) : Prop := 14≤G.rank (G.x 2+G.y 10)

end Green28R16.Case03x12K16

