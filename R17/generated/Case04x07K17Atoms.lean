import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

abbrev p1 {s : Nat} (G : Grid 4 7 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 4 7 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 4 7 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 4 7 s) : Prop := G.a 3=1

abbrev p5 {s : Nat} (G : Grid 4 7 s) : Prop := G.b 0=1

abbrev p6 {s : Nat} (G : Grid 4 7 s) : Prop := G.b 1=1

abbrev p7 {s : Nat} (G : Grid 4 7 s) : Prop := G.b 2=1

abbrev p8 {s : Nat} (G : Grid 4 7 s) : Prop := G.b 3=1

abbrev p9 {s : Nat} (G : Grid 4 7 s) : Prop := G.b 4=1

abbrev p10 {s : Nat} (G : Grid 4 7 s) : Prop := G.b 5=1

abbrev p11 {s : Nat} (G : Grid 4 7 s) : Prop := G.b 6=1

abbrev p12 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p13 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p14 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 0

abbrev p15 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 0

abbrev p16 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 0

abbrev p17 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 0

abbrev p18 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p19 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p20 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 1

abbrev p21 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 1

abbrev p22 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 1

abbrev p23 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p24 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p25 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 2

abbrev p26 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 2

abbrev p27 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p28 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p29 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 3

abbrev p30 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p31 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 4

abbrev p32 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 5

abbrev p33 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p34 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p35 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p36 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 0

abbrev p37 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 0

abbrev p38 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 0

abbrev p39 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p40 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p41 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p42 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 1

abbrev p43 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 1

abbrev p44 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 2

abbrev p45 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 2

abbrev p46 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p47 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 2

abbrev p48 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 3

abbrev p49 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p50 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 3

abbrev p51 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 4

abbrev p52 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 4

abbrev p53 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 5

abbrev p54 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 1=G.x 3+G.y 0

abbrev p55 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p56 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p57 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p58 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 0

abbrev p59 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 0

abbrev p60 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 1

abbrev p61 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 1

abbrev p62 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p63 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p64 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 1

abbrev p65 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 2

abbrev p66 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 2

abbrev p67 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 2

abbrev p68 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 2

abbrev p69 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 3

abbrev p70 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 3

abbrev p71 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 3

abbrev p72 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 4

abbrev p73 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 4

abbrev p74 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 5

abbrev p75 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p76 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 0

abbrev p77 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 0

abbrev p78 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 0

abbrev p79 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 0

abbrev p80 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 0

abbrev p81 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p82 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 1

abbrev p83 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 1

abbrev p84 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 1

abbrev p85 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 1

abbrev p86 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p87 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p88 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 2

abbrev p89 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 2

abbrev p90 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p91 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 3

abbrev p92 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 3

abbrev p93 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

abbrev p94 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 4

abbrev p95 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 5

abbrev p96 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 1=G.x 3+G.y 0

abbrev p97 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 0

abbrev p98 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 0

abbrev p99 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 0

abbrev p100 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 0

abbrev p101 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 0

abbrev p102 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 1

abbrev p103 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 1

abbrev p104 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 1

abbrev p105 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 1

abbrev p106 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 1

abbrev p107 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 2

abbrev p108 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 2

abbrev p109 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 2

abbrev p110 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 2

abbrev p111 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 3

abbrev p112 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 3

abbrev p113 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 3

abbrev p114 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 4

abbrev p115 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 4

abbrev p116 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 1+G.y 6=G.x 3+G.y 5

abbrev p117 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p118 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 0

abbrev p119 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 0

abbrev p120 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 0

abbrev p121 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 0

abbrev p122 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 0

abbrev p123 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 1

abbrev p124 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 1

abbrev p125 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 1

abbrev p126 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 1

abbrev p127 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 1

abbrev p128 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 2

abbrev p129 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 2

abbrev p130 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 2

abbrev p131 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 2

abbrev p132 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 3

abbrev p133 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 3

abbrev p134 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 3

abbrev p135 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 4

abbrev p136 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 4

abbrev p137 {s : Nat} (G : Grid 4 7 s) : Prop := G.x 2+G.y 6=G.x 3+G.y 5

abbrev p140 {s : Nat} (G : Grid 4 7 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p141 {s : Nat} (G : Grid 4 7 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p143 {s : Nat} (G : Grid 4 7 s) : Prop := 3≤G.rank (G.x 1+G.y 0)

abbrev p144 {s : Nat} (G : Grid 4 7 s) : Prop := 3≤G.rank (G.x 0+G.y 1)

abbrev p146 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 1+G.y 0)

abbrev p147 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 0+G.y 1)

abbrev p149 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 1+G.y 0)

abbrev p150 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 0+G.y 1)

abbrev p152 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 1+G.y 0)

abbrev p153 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 0+G.y 1)

abbrev p155 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 1+G.y 0)

abbrev p156 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 0+G.y 1)

abbrev p157 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 1+G.y 0)

abbrev p158 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 0+G.y 1)

abbrev p159 {s : Nat} (G : Grid 4 7 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p160 {s : Nat} (G : Grid 4 7 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p161 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p162 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p163 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p164 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p165 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 1+G.y 1)

abbrev p166 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 0+G.y 2)

abbrev p167 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 1+G.y 1)

abbrev p168 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 0+G.y 2)

abbrev p169 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 1+G.y 1)

abbrev p170 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 0+G.y 2)

abbrev p171 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 1+G.y 1)

abbrev p172 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 0+G.y 2)

abbrev p173 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p174 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p175 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p176 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p177 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p178 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p179 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 1+G.y 2)

abbrev p180 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 0+G.y 3)

abbrev p181 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 1+G.y 2)

abbrev p182 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 0+G.y 3)

abbrev p183 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 1+G.y 2)

abbrev p184 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 0+G.y 3)

abbrev p185 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 1+G.y 2)

abbrev p186 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 0+G.y 3)

abbrev p187 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p188 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p189 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p190 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p191 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p192 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p193 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 1+G.y 3)

abbrev p194 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 0+G.y 4)

abbrev p195 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 1+G.y 3)

abbrev p196 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 0+G.y 4)

abbrev p197 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 1+G.y 3)

abbrev p198 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 0+G.y 4)

abbrev p199 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 1+G.y 3)

abbrev p200 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 0+G.y 4)

abbrev p201 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p202 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p203 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p204 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p205 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p206 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p207 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 1+G.y 4)

abbrev p208 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 0+G.y 5)

abbrev p209 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 1+G.y 4)

abbrev p210 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 0+G.y 5)

abbrev p211 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 1+G.y 4)

abbrev p212 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 0+G.y 5)

abbrev p213 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 1+G.y 4)

abbrev p214 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 0+G.y 5)

abbrev p215 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p216 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p217 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p218 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p219 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p220 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p221 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 1+G.y 5)

abbrev p222 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 0+G.y 6)

abbrev p223 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 1+G.y 5)

abbrev p224 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 0+G.y 6)

abbrev p225 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 1+G.y 5)

abbrev p226 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 0+G.y 6)

abbrev p227 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 1+G.y 5)

abbrev p228 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 0+G.y 6)

abbrev p229 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p230 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p231 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p232 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 1+G.y 6)

abbrev p233 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 1+G.y 6)

abbrev p234 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 1+G.y 6)

abbrev p235 {s : Nat} (G : Grid 4 7 s) : Prop := 14≤G.rank (G.x 1+G.y 6)

abbrev p236 {s : Nat} (G : Grid 4 7 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p237 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p238 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 2+G.y 0)

abbrev p239 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 2+G.y 0)

abbrev p240 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 2+G.y 0)

abbrev p241 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 2+G.y 0)

abbrev p242 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 2+G.y 0)

abbrev p243 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p244 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p245 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p246 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 2+G.y 1)

abbrev p247 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 2+G.y 1)

abbrev p248 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 2+G.y 1)

abbrev p249 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 2+G.y 1)

abbrev p250 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p251 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p252 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p253 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 2+G.y 2)

abbrev p254 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 2+G.y 2)

abbrev p255 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 2+G.y 2)

abbrev p256 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 2+G.y 2)

abbrev p257 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p258 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p259 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p260 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 2+G.y 3)

abbrev p261 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 2+G.y 3)

abbrev p262 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 2+G.y 3)

abbrev p263 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 2+G.y 3)

abbrev p264 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p265 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p266 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p267 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 2+G.y 4)

abbrev p268 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 2+G.y 4)

abbrev p269 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 2+G.y 4)

abbrev p270 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 2+G.y 4)

abbrev p271 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p272 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p273 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p274 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 2+G.y 5)

abbrev p275 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 2+G.y 5)

abbrev p276 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 2+G.y 5)

abbrev p277 {s : Nat} (G : Grid 4 7 s) : Prop := 14≤G.rank (G.x 2+G.y 5)

abbrev p278 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p279 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p280 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p281 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 2+G.y 6)

abbrev p282 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 2+G.y 6)

abbrev p283 {s : Nat} (G : Grid 4 7 s) : Prop := 14≤G.rank (G.x 2+G.y 6)

abbrev p284 {s : Nat} (G : Grid 4 7 s) : Prop := 15≤G.rank (G.x 2+G.y 6)

abbrev p285 {s : Nat} (G : Grid 4 7 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p286 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p287 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 3+G.y 0)

abbrev p288 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 3+G.y 0)

abbrev p289 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 3+G.y 0)

abbrev p290 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 3+G.y 0)

abbrev p291 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 3+G.y 0)

abbrev p292 {s : Nat} (G : Grid 4 7 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p293 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p294 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p295 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 3+G.y 1)

abbrev p296 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 3+G.y 1)

abbrev p297 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 3+G.y 1)

abbrev p298 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 3+G.y 1)

abbrev p299 {s : Nat} (G : Grid 4 7 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p300 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p301 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p302 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 3+G.y 2)

abbrev p303 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 3+G.y 2)

abbrev p304 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 3+G.y 2)

abbrev p305 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 3+G.y 2)

abbrev p306 {s : Nat} (G : Grid 4 7 s) : Prop := 7≤G.rank (G.x 3+G.y 3)

abbrev p307 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p308 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p309 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 3+G.y 3)

abbrev p310 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 3+G.y 3)

abbrev p311 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 3+G.y 3)

abbrev p312 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 3+G.y 3)

abbrev p313 {s : Nat} (G : Grid 4 7 s) : Prop := 8≤G.rank (G.x 3+G.y 4)

abbrev p314 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p315 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p316 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 3+G.y 4)

abbrev p317 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 3+G.y 4)

abbrev p318 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 3+G.y 4)

abbrev p319 {s : Nat} (G : Grid 4 7 s) : Prop := 14≤G.rank (G.x 3+G.y 4)

abbrev p320 {s : Nat} (G : Grid 4 7 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p321 {s : Nat} (G : Grid 4 7 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p322 {s : Nat} (G : Grid 4 7 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p323 {s : Nat} (G : Grid 4 7 s) : Prop := 12≤G.rank (G.x 3+G.y 5)

abbrev p324 {s : Nat} (G : Grid 4 7 s) : Prop := 13≤G.rank (G.x 3+G.y 5)

abbrev p325 {s : Nat} (G : Grid 4 7 s) : Prop := 14≤G.rank (G.x 3+G.y 5)

abbrev p326 {s : Nat} (G : Grid 4 7 s) : Prop := 15≤G.rank (G.x 3+G.y 5)

end Green28R16.Case04x07K17

