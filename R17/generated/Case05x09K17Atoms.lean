import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x09K17

abbrev p1 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 3=1

abbrev p5 {s : Nat} (G : Grid 5 9 s) : Prop := G.a 4=1

abbrev p6 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 0=1

abbrev p7 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 1=1

abbrev p8 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 2=1

abbrev p9 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 3=1

abbrev p10 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 4=1

abbrev p11 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 5=1

abbrev p12 {s : Nat} (G : Grid 5 9 s) : Prop := G.b 6=1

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

abbrev p34 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 2

abbrev p36 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p37 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p38 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 3

abbrev p39 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 3

abbrev p40 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 3

abbrev p41 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p43 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 4

abbrev p44 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 4

abbrev p45 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 5

abbrev p46 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 5

abbrev p47 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 5

abbrev p48 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 6

abbrev p49 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 6

abbrev p50 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 7

abbrev p51 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p52 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p53 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p54 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 0

abbrev p55 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 0

abbrev p56 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 0

abbrev p57 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 0

abbrev p58 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 0

abbrev p59 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p60 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p61 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p62 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 1

abbrev p63 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 1

abbrev p64 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 1

abbrev p65 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 1

abbrev p66 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 2

abbrev p67 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 2

abbrev p68 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p69 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 2

abbrev p70 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 2

abbrev p72 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 3

abbrev p73 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p74 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 3

abbrev p75 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 3

abbrev p76 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 3

abbrev p77 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 4

abbrev p79 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 4

abbrev p80 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 4

abbrev p81 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 5

abbrev p82 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 5

abbrev p83 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 5

abbrev p84 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 2+G.y 6

abbrev p85 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 6

abbrev p86 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 2+G.y 7

abbrev p87 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 1=G.x 3+G.y 0

abbrev p88 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p89 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p90 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p91 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 0

abbrev p93 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 0

abbrev p95 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 1

abbrev p96 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 1

abbrev p97 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p98 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p99 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 1

abbrev p100 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 1

abbrev p101 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 1

abbrev p102 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 2

abbrev p103 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 2

abbrev p104 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 2

abbrev p105 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 2

abbrev p106 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 2

abbrev p107 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 2

abbrev p108 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 3

abbrev p109 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 3

abbrev p110 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 3

abbrev p111 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 3

abbrev p112 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 3

abbrev p113 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 4

abbrev p114 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 4

abbrev p115 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 4

abbrev p116 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 4

abbrev p118 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 5

abbrev p119 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 5

abbrev p120 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 6

abbrev p121 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 6

abbrev p122 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 7

abbrev p123 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 1=G.x 4+G.y 0

abbrev p124 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 4+G.y 0

abbrev p125 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 0

abbrev p126 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 0

abbrev p127 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 0

abbrev p128 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 0

abbrev p129 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 0

abbrev p130 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 0

abbrev p131 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 2=G.x 4+G.y 1

abbrev p132 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 1

abbrev p133 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 1

abbrev p134 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 1

abbrev p135 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 1

abbrev p136 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 1

abbrev p137 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 1

abbrev p138 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 2

abbrev p139 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 2

abbrev p140 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 2

abbrev p141 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 2

abbrev p142 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 2

abbrev p143 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 2

abbrev p144 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 3

abbrev p145 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 3

abbrev p146 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 3

abbrev p147 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 3

abbrev p148 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 3

abbrev p149 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 4

abbrev p151 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 4

abbrev p152 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 4

abbrev p154 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 5

abbrev p155 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 5

abbrev p156 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 7=G.x 4+G.y 6

abbrev p157 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 6

abbrev p158 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 0+G.y 8=G.x 4+G.y 7

abbrev p159 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p160 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 0

abbrev p161 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 0

abbrev p162 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 0

abbrev p163 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 0

abbrev p164 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 0

abbrev p165 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 2+G.y 0

abbrev p166 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 0

abbrev p167 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p168 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 1

abbrev p169 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 1

abbrev p170 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 1

abbrev p171 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 1

abbrev p172 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 2+G.y 1

abbrev p173 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 1

abbrev p174 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p175 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p176 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 2

abbrev p180 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p185 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

abbrev p186 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 4

abbrev p189 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 5

abbrev p190 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 2+G.y 5

abbrev p191 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 5

abbrev p192 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 2+G.y 6

abbrev p193 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 6

abbrev p194 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 2+G.y 7

abbrev p195 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 1=G.x 3+G.y 0

abbrev p196 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 0

abbrev p197 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 0

abbrev p198 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 0

abbrev p203 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 1

abbrev p204 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 1

abbrev p205 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 1

abbrev p206 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 1

abbrev p207 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 1

abbrev p208 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 1

abbrev p209 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 1

abbrev p210 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 2

abbrev p211 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 2

abbrev p212 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 2

abbrev p216 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 3

abbrev p217 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 3

abbrev p218 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 3

abbrev p219 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 3

abbrev p221 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 4

abbrev p222 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 4

abbrev p223 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 4

abbrev p225 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 5

abbrev p226 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 5

abbrev p227 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 5

abbrev p228 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 3+G.y 6

abbrev p229 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 6

abbrev p230 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 7

abbrev p231 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 1=G.x 4+G.y 0

abbrev p232 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 0

abbrev p233 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 0

abbrev p234 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 0

abbrev p235 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 0

abbrev p236 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 4+G.y 0

abbrev p239 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 1

abbrev p240 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 1

abbrev p241 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 1

abbrev p242 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 1

abbrev p243 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 4+G.y 1

abbrev p244 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 4+G.y 1

abbrev p245 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 1

abbrev p246 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 2

abbrev p247 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 2

abbrev p248 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 2

abbrev p249 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 4+G.y 2

abbrev p250 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 4+G.y 2

abbrev p251 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 2

abbrev p252 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 3

abbrev p253 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 3

abbrev p254 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 6=G.x 4+G.y 3

abbrev p255 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 4+G.y 3

abbrev p256 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 3

abbrev p259 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 4+G.y 4

abbrev p260 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 4

abbrev p263 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 5

abbrev p264 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 7=G.x 4+G.y 6

abbrev p265 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 6

abbrev p266 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 1+G.y 8=G.x 4+G.y 7

abbrev p267 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p268 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 0

abbrev p271 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 0

abbrev p275 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 1

abbrev p276 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 1

abbrev p277 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 1

abbrev p278 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 1

abbrev p279 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 1

abbrev p280 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 3+G.y 1

abbrev p281 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 3+G.y 1

abbrev p284 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 2

abbrev p288 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 3

abbrev p289 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 3

abbrev p293 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 4

abbrev p297 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 5

abbrev p298 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 3+G.y 5

abbrev p300 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 3+G.y 6

abbrev p301 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 3+G.y 6

abbrev p302 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 3+G.y 7

abbrev p303 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 1=G.x 4+G.y 0

abbrev p304 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 2=G.x 4+G.y 0

abbrev p305 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 0

abbrev p306 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 0

abbrev p307 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 0

abbrev p311 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 2=G.x 4+G.y 1

abbrev p312 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 1

abbrev p313 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 1

abbrev p314 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 1

abbrev p315 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 6=G.x 4+G.y 1

abbrev p316 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 1

abbrev p317 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 4+G.y 1

abbrev p318 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 2

abbrev p319 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 2

abbrev p320 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 2

abbrev p321 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 6=G.x 4+G.y 2

abbrev p322 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 2

abbrev p323 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 4+G.y 2

abbrev p324 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 3

abbrev p325 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 3

abbrev p326 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 6=G.x 4+G.y 3

abbrev p327 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 3

abbrev p328 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 4+G.y 3

abbrev p329 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 4

abbrev p331 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 4

abbrev p334 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 5

abbrev p336 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 7=G.x 4+G.y 6

abbrev p337 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 4+G.y 6

abbrev p338 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 2+G.y 8=G.x 4+G.y 7

abbrev p339 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 1=G.x 4+G.y 0

abbrev p340 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 2=G.x 4+G.y 0

abbrev p341 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 0

abbrev p347 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 2=G.x 4+G.y 1

abbrev p348 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 1

abbrev p349 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 1

abbrev p350 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 1

abbrev p351 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 1

abbrev p352 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 7=G.x 4+G.y 1

abbrev p353 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 8=G.x 4+G.y 1

abbrev p354 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 2

abbrev p355 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 2

abbrev p356 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 2

abbrev p357 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 2

abbrev p358 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 7=G.x 4+G.y 2

abbrev p359 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 8=G.x 4+G.y 2

abbrev p360 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 3

abbrev p361 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 3

abbrev p362 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 3

abbrev p363 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 7=G.x 4+G.y 3

abbrev p364 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 8=G.x 4+G.y 3

abbrev p365 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 4

abbrev p366 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 4

abbrev p369 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 5

abbrev p370 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 7=G.x 4+G.y 5

abbrev p372 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 7=G.x 4+G.y 6

abbrev p373 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 8=G.x 4+G.y 6

abbrev p374 {s : Nat} (G : Grid 5 9 s) : Prop := G.x 3+G.y 8=G.x 4+G.y 7

abbrev p377 {s : Nat} (G : Grid 5 9 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p378 {s : Nat} (G : Grid 5 9 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p380 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 1+G.y 0)

abbrev p381 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 0+G.y 1)

abbrev p383 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 1+G.y 0)

abbrev p384 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 0+G.y 1)

abbrev p385 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 1+G.y 0)

abbrev p387 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p388 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p389 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p390 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p391 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p392 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p393 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 1+G.y 1)

abbrev p395 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p396 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p397 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p398 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p399 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p400 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p401 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 1+G.y 2)

abbrev p403 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p404 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p405 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p406 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p407 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p408 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p409 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 1+G.y 3)

abbrev p411 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p412 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p413 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p414 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p415 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p416 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p417 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 1+G.y 4)

abbrev p418 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 0+G.y 5)

abbrev p419 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p420 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p421 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p422 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p423 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p424 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p425 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 1+G.y 5)

abbrev p426 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 0+G.y 6)

abbrev p427 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p428 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p429 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p430 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p431 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p432 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 0+G.y 7)

abbrev p433 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 1+G.y 6)

abbrev p434 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 0+G.y 7)

abbrev p435 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p436 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p437 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p438 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p439 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 1+G.y 7)

abbrev p440 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 0+G.y 8)

abbrev p441 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 1+G.y 7)

abbrev p442 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 0+G.y 8)

abbrev p443 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 1+G.y 8)

abbrev p444 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p445 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 1+G.y 8)

abbrev p446 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 1+G.y 8)

abbrev p447 {s : Nat} (G : Grid 5 9 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p448 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p449 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 2+G.y 0)

abbrev p450 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 2+G.y 0)

abbrev p451 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p452 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p453 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p454 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 2+G.y 1)

abbrev p455 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p456 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p457 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p458 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 2+G.y 2)

abbrev p459 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p460 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p461 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p462 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 2+G.y 3)

abbrev p463 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p464 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p465 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p466 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 2+G.y 4)

abbrev p467 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p468 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p469 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p470 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 2+G.y 5)

abbrev p471 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p472 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p473 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p474 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 2+G.y 6)

abbrev p475 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 2+G.y 7)

abbrev p476 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 2+G.y 7)

abbrev p477 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 2+G.y 7)

abbrev p478 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 2+G.y 7)

abbrev p479 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 2+G.y 8)

abbrev p480 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 2+G.y 8)

abbrev p481 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 2+G.y 8)

abbrev p482 {s : Nat} (G : Grid 5 9 s) : Prop := 14≤G.rank (G.x 2+G.y 8)

abbrev p483 {s : Nat} (G : Grid 5 9 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p484 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p485 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 3+G.y 0)

abbrev p486 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 3+G.y 0)

abbrev p487 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p488 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p489 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p490 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 3+G.y 1)

abbrev p491 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p492 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p493 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p494 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 3+G.y 2)

abbrev p495 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 3+G.y 3)

abbrev p496 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p497 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p498 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 3+G.y 3)

abbrev p499 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 3+G.y 4)

abbrev p500 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p501 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p502 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 3+G.y 4)

abbrev p503 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p504 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p505 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p506 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 3+G.y 5)

abbrev p507 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 3+G.y 6)

abbrev p508 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p509 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 3+G.y 6)

abbrev p510 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 3+G.y 6)

abbrev p511 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 3+G.y 7)

abbrev p512 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 3+G.y 7)

abbrev p513 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 3+G.y 7)

abbrev p514 {s : Nat} (G : Grid 5 9 s) : Prop := 14≤G.rank (G.x 3+G.y 7)

abbrev p515 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 3+G.y 8)

abbrev p518 {s : Nat} (G : Grid 5 9 s) : Prop := 15≤G.rank (G.x 3+G.y 8)

abbrev p519 {s : Nat} (G : Grid 5 9 s) : Prop := 5≤G.rank (G.x 4+G.y 0)

abbrev p520 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 4+G.y 0)

abbrev p521 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 4+G.y 0)

abbrev p522 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 4+G.y 0)

abbrev p523 {s : Nat} (G : Grid 5 9 s) : Prop := 6≤G.rank (G.x 4+G.y 1)

abbrev p524 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 4+G.y 1)

abbrev p525 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 4+G.y 1)

abbrev p526 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 4+G.y 1)

abbrev p527 {s : Nat} (G : Grid 5 9 s) : Prop := 7≤G.rank (G.x 4+G.y 2)

abbrev p528 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 4+G.y 2)

abbrev p529 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 4+G.y 2)

abbrev p530 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 4+G.y 2)

abbrev p531 {s : Nat} (G : Grid 5 9 s) : Prop := 8≤G.rank (G.x 4+G.y 3)

abbrev p532 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 4+G.y 3)

abbrev p533 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 4+G.y 3)

abbrev p534 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 4+G.y 3)

abbrev p535 {s : Nat} (G : Grid 5 9 s) : Prop := 9≤G.rank (G.x 4+G.y 4)

abbrev p536 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 4+G.y 4)

abbrev p537 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 4+G.y 4)

abbrev p538 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 4+G.y 4)

abbrev p539 {s : Nat} (G : Grid 5 9 s) : Prop := 10≤G.rank (G.x 4+G.y 5)

abbrev p540 {s : Nat} (G : Grid 5 9 s) : Prop := 11≤G.rank (G.x 4+G.y 5)

abbrev p541 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 4+G.y 5)

abbrev p542 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 4+G.y 5)

abbrev p544 {s : Nat} (G : Grid 5 9 s) : Prop := 12≤G.rank (G.x 4+G.y 6)

abbrev p545 {s : Nat} (G : Grid 5 9 s) : Prop := 13≤G.rank (G.x 4+G.y 6)

abbrev p546 {s : Nat} (G : Grid 5 9 s) : Prop := 14≤G.rank (G.x 4+G.y 6)

abbrev p549 {s : Nat} (G : Grid 5 9 s) : Prop := 14≤G.rank (G.x 4+G.y 7)

abbrev p550 {s : Nat} (G : Grid 5 9 s) : Prop := 15≤G.rank (G.x 4+G.y 7)

end Green28R16.Case05x09K17

