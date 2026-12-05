import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x09K16

abbrev p1 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 1=1

abbrev p4 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 3=1

abbrev p5 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 4=1

abbrev p6 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 0=1

abbrev p7 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 1=1

abbrev p8 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 2=1

abbrev p10 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 4=1

abbrev p13 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 7=1

abbrev p14 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 8=1

abbrev p15 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p16 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p17 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 0

abbrev p18 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 0

abbrev p19 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 0

abbrev p20 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 0

abbrev p21 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 0

abbrev p22 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 0

abbrev p23 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p24 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p25 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 1

abbrev p26 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 1

abbrev p27 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 1

abbrev p28 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 1

abbrev p29 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 1

abbrev p30 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p31 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p32 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 2

abbrev p33 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 2

abbrev p34 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 2

abbrev p35 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 2

abbrev p36 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p37 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p41 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p45 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 5

abbrev p47 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 5

abbrev p48 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 6

abbrev p49 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 6

abbrev p50 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 7

abbrev p51 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p52 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p54 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 0

abbrev p59 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p60 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p61 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p66 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 2

abbrev p67 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 2

abbrev p68 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p72 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 3

abbrev p73 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p77 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 4

abbrev p80 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 4

abbrev p82 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 5

abbrev p83 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 5

abbrev p85 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 6

abbrev p86 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 7

abbrev p87 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 1=G.x 3+G.y 0

abbrev p88 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p89 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p90 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p91 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 0

abbrev p92 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 0

abbrev p93 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 0

abbrev p94 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 0

abbrev p95 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 1

abbrev p96 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 1

abbrev p97 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p98 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p103 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 2

abbrev p104 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 2

abbrev p108 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 3

abbrev p109 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 3

abbrev p110 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 3

abbrev p111 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 3

abbrev p112 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 3

abbrev p115 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 4

abbrev p116 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 4

abbrev p119 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 5

abbrev p121 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 6

abbrev p123 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 1=G.x 4+G.y 0

abbrev p124 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 4+G.y 0

abbrev p125 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 0

abbrev p126 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 0

abbrev p127 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 0

abbrev p128 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 0

abbrev p129 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 0

abbrev p131 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 4+G.y 1

abbrev p133 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 1

abbrev p134 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 1

abbrev p135 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 1

abbrev p139 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 2

abbrev p140 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 2

abbrev p142 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 2

abbrev p143 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 2

abbrev p144 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 3

abbrev p147 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 3

abbrev p148 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 3

abbrev p152 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 4

abbrev p155 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 5

abbrev p158 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 7

abbrev p159 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p160 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 0

abbrev p167 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p174 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p175 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p180 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p185 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

abbrev p194 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 7

abbrev p195 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 1=G.x 3+G.y 0

abbrev p196 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 0

abbrev p197 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 0

abbrev p198 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 0

abbrev p199 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 0

abbrev p200 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 0

abbrev p201 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 0

abbrev p202 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 0

abbrev p203 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 1

abbrev p205 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 1

abbrev p211 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 2

abbrev p212 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 2

abbrev p217 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 3

abbrev p222 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 4

abbrev p226 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 5

abbrev p229 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 6

abbrev p231 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 1=G.x 4+G.y 0

abbrev p232 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 0

abbrev p233 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 0

abbrev p234 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 0

abbrev p235 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 0

abbrev p239 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 1

abbrev p241 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 1

abbrev p242 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 1

abbrev p248 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 2

abbrev p254 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 4+G.y 3

abbrev p259 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 4+G.y 4

abbrev p260 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 4

abbrev p263 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 5

abbrev p266 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 7

abbrev p267 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p268 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 0

abbrev p269 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 0

abbrev p270 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 0

abbrev p271 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 0

abbrev p272 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 0

abbrev p273 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 3+G.y 0

abbrev p274 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 3+G.y 0

abbrev p275 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 1

abbrev p293 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 4

abbrev p297 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 5

abbrev p302 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 3+G.y 7

abbrev p303 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 1=G.x 4+G.y 0

abbrev p304 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 2=G.x 4+G.y 0

abbrev p305 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 0

abbrev p306 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 0

abbrev p312 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 1

abbrev p313 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 1

abbrev p319 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 2

abbrev p320 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 2

abbrev p325 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 3

abbrev p334 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 5

abbrev p337 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 4+G.y 6

abbrev p338 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 4+G.y 7

abbrev p339 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 1=G.x 4+G.y 0

abbrev p340 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 2=G.x 4+G.y 0

abbrev p341 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 0

abbrev p347 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 2=G.x 4+G.y 1

abbrev p354 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 2

abbrev p360 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 3

abbrev p365 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 4

abbrev p369 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 5

abbrev p372 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 7=G.x 4+G.y 6

abbrev p374 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 8=G.x 4+G.y 7

abbrev p377 {s : Nat} (G : Grid 5 9 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p378 {s : Nat} (G : Grid 5 9 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p380 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 1+G.y 0)

abbrev p381 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 0+G.y 1)

abbrev p382 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 1+G.y 0)

abbrev p384 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p385 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p386 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p387 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p388 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p389 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p390 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p391 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p392 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p393 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p394 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p395 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p396 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p397 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p398 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p399 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p400 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p401 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p402 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p403 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p404 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p405 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p406 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p407 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p408 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p409 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p410 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p411 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p412 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p413 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p414 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p415 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p416 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p417 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p418 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p419 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 0+G.y 7)

abbrev p420 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p421 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p422 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p423 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p424 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 1+G.y 7)

abbrev p425 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 0+G.y 8)

abbrev p427 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p428 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 1+G.y 8)

abbrev p429 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p430 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p431 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 2+G.y 0)

abbrev p432 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p433 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p434 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p435 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p436 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p437 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p438 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p439 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p440 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p441 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p442 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p443 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p444 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p445 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p446 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p448 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p449 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p451 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 2+G.y 7)

abbrev p452 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 2+G.y 7)

abbrev p455 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 2+G.y 8)

abbrev p456 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p457 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p458 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 3+G.y 0)

abbrev p459 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p460 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p461 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p462 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p463 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p464 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p465 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 3+G.y 3)

abbrev p466 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p467 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p468 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 3+G.y 4)

abbrev p469 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p470 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p471 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p472 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p473 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p475 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p476 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 3+G.y 6)

abbrev p479 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 3+G.y 7)

abbrev p482 {s : Nat} (G : Grid 5 9 s) : Prop := 14≤G.rank (G.x 3+G.y 8)

abbrev p483 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 4+G.y 0)

abbrev p484 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 4+G.y 0)

abbrev p485 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 4+G.y 0)

abbrev p486 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 4+G.y 1)

abbrev p487 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 4+G.y 1)

abbrev p488 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 4+G.y 1)

abbrev p489 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 4+G.y 2)

abbrev p490 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 4+G.y 2)

abbrev p491 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 4+G.y 2)

abbrev p493 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 4+G.y 3)

abbrev p494 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 4+G.y 3)

abbrev p496 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 4+G.y 4)

abbrev p497 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 4+G.y 4)

abbrev p499 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 4+G.y 5)

abbrev p500 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 4+G.y 5)

abbrev p503 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 4+G.y 6)

abbrev p506 {s : Nat} (G : Grid 5 9 s) : Prop := 14≤G.rank (G.x 4+G.y 7)

end Green28R16.Case05x09K16

