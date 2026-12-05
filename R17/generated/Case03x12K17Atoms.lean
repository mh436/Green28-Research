import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x12K17

abbrev p1 {s : Nat} (G : Grid 3 12 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 3 12 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 3 12 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 0=1

abbrev p5 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 1=1

abbrev p6 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 2=1

abbrev p13 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 9=1

abbrev p14 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 10=1

abbrev p15 {s : Nat} (G : Grid 3 12 s) : Prop := G.b 11=1

abbrev p16 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p17 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p18 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 0

abbrev p19 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 0

abbrev p20 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 0

abbrev p21 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 0

abbrev p22 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 0

abbrev p23 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 0

abbrev p24 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 0

abbrev p25 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 0

abbrev p26 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 0

abbrev p27 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p28 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p29 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 1

abbrev p30 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 1

abbrev p31 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 1

abbrev p32 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 1

abbrev p33 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 1

abbrev p34 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 1

abbrev p35 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 1

abbrev p36 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 1

abbrev p37 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p44 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 2

abbrev p46 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p47 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p48 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 3

abbrev p49 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 3

abbrev p50 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 3

abbrev p51 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 3

abbrev p52 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 3

abbrev p53 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 3

abbrev p59 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 4

abbrev p65 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 5

abbrev p67 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 6

abbrev p70 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 6

abbrev p74 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 7

abbrev p76 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 8

abbrev p77 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 8

abbrev p78 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 8

abbrev p79 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 1+G.y 9

abbrev p80 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 9

abbrev p81 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 1+G.y 10

abbrev p82 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p83 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p84 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p85 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 0

abbrev p86 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 0

abbrev p91 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 0

abbrev p93 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p101 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 1

abbrev p105 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p110 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 2

abbrev p118 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 3

abbrev p125 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 4

abbrev p131 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 5

abbrev p134 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 6

abbrev p135 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 9=G.x 2+G.y 6

abbrev p136 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 6

abbrev p140 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 7

abbrev p141 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 2+G.y 7

abbrev p143 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 8

abbrev p144 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 2+G.y 8

abbrev p145 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 10=G.x 2+G.y 9

abbrev p146 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 2+G.y 9

abbrev p147 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 0+G.y 11=G.x 2+G.y 10

abbrev p148 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p149 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 0

abbrev p150 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 0

abbrev p156 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 0

abbrev p157 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 0

abbrev p160 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 1

abbrev p166 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 1

abbrev p167 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 1

abbrev p169 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p170 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p175 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 2

abbrev p176 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 2

abbrev p183 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 3

abbrev p184 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 3

abbrev p190 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 4

abbrev p191 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 4

abbrev p196 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 5

abbrev p197 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 5

abbrev p199 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 7=G.x 2+G.y 6

abbrev p200 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 6

abbrev p201 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 6

abbrev p202 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 6

abbrev p205 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 7

abbrev p206 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 7

abbrev p208 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 8

abbrev p209 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 8

abbrev p211 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 10=G.x 2+G.y 9

abbrev p212 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 11=G.x 2+G.y 9

abbrev p213 {s : Nat} (G : Grid 3 12 s) : Prop := G.x 1+G.y 11=G.x 2+G.y 10

abbrev p216 {s : Nat} (G : Grid 3 12 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p217 {s : Nat} (G : Grid 3 12 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p219 {s : Nat} (G : Grid 3 12 s) : Prop := 3≤G.rank (G.x 1+G.y 0)

abbrev p221 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 1+G.y 0)

abbrev p223 {s : Nat} (G : Grid 3 12 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p224 {s : Nat} (G : Grid 3 12 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p225 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p227 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p228 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p229 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p230 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p231 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p232 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p233 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p234 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p235 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p236 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p237 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p238 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p239 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p240 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p241 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p242 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p243 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p244 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p245 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p246 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p247 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p248 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p249 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p250 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p251 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p252 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p253 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p254 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p255 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p256 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p257 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p258 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 0+G.y 7)

abbrev p259 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p260 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p261 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p262 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p263 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 1+G.y 7)

abbrev p264 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 0+G.y 8)

abbrev p265 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 1+G.y 8)

abbrev p266 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 0+G.y 9)

abbrev p267 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p268 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 0+G.y 9)

abbrev p269 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 1+G.y 8)

abbrev p270 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 0+G.y 9)

abbrev p271 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 1+G.y 9)

abbrev p272 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 0+G.y 10)

abbrev p273 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 1+G.y 9)

abbrev p274 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 0+G.y 10)

abbrev p275 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 1+G.y 9)

abbrev p276 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 0+G.y 10)

abbrev p277 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 1+G.y 10)

abbrev p278 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 0+G.y 11)

abbrev p279 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 1+G.y 10)

abbrev p280 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 0+G.y 11)

abbrev p281 {s : Nat} (G : Grid 3 12 s) : Prop := 14≤G.rank (G.x 1+G.y 10)

abbrev p282 {s : Nat} (G : Grid 3 12 s) : Prop := 14≤G.rank (G.x 0+G.y 11)

abbrev p284 {s : Nat} (G : Grid 3 12 s) : Prop := 14≤G.rank (G.x 1+G.y 11)

abbrev p285 {s : Nat} (G : Grid 3 12 s) : Prop := 15≤G.rank (G.x 1+G.y 11)

abbrev p286 {s : Nat} (G : Grid 3 12 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p287 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p288 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 2+G.y 0)

abbrev p289 {s : Nat} (G : Grid 3 12 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p290 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p291 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p292 {s : Nat} (G : Grid 3 12 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p293 {s : Nat} (G : Grid 3 12 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p294 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p296 {s : Nat} (G : Grid 3 12 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p297 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p299 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p300 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p301 {s : Nat} (G : Grid 3 12 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p302 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p303 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p304 {s : Nat} (G : Grid 3 12 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p305 {s : Nat} (G : Grid 3 12 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p306 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p308 {s : Nat} (G : Grid 3 12 s) : Prop := 11≤G.rank (G.x 2+G.y 7)

abbrev p309 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 2+G.y 7)

abbrev p311 {s : Nat} (G : Grid 3 12 s) : Prop := 12≤G.rank (G.x 2+G.y 8)

abbrev p312 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 2+G.y 8)

abbrev p314 {s : Nat} (G : Grid 3 12 s) : Prop := 13≤G.rank (G.x 2+G.y 9)

abbrev p315 {s : Nat} (G : Grid 3 12 s) : Prop := 14≤G.rank (G.x 2+G.y 9)

abbrev p317 {s : Nat} (G : Grid 3 12 s) : Prop := 14≤G.rank (G.x 2+G.y 10)

abbrev p318 {s : Nat} (G : Grid 3 12 s) : Prop := 15≤G.rank (G.x 2+G.y 10)

end Green28R16.Case03x12K17

