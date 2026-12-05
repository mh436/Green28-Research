import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x07K17

abbrev p1 {s : Nat} (G : Grid 3 7 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 3 7 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 3 7 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 3 7 s) : Prop := G.b 0=1

abbrev p5 {s : Nat} (G : Grid 3 7 s) : Prop := G.b 1=1

abbrev p6 {s : Nat} (G : Grid 3 7 s) : Prop := G.b 2=1

abbrev p7 {s : Nat} (G : Grid 3 7 s) : Prop := G.b 3=1

abbrev p8 {s : Nat} (G : Grid 3 7 s) : Prop := G.b 4=1

abbrev p9 {s : Nat} (G : Grid 3 7 s) : Prop := G.b 5=1

abbrev p10 {s : Nat} (G : Grid 3 7 s) : Prop := G.b 6=1

abbrev p11 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p12 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p13 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 0

abbrev p14 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 0

abbrev p15 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 0

abbrev p16 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 0

abbrev p17 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p18 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p19 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 1

abbrev p20 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 1

abbrev p21 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 1

abbrev p22 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p23 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p24 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 2

abbrev p25 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 2

abbrev p26 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p27 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p28 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 3

abbrev p29 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p30 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 4

abbrev p31 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 5

abbrev p32 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p33 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p34 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p35 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 0

abbrev p36 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 0

abbrev p37 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 0

abbrev p38 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p39 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p40 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p41 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 1

abbrev p42 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 1

abbrev p43 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 2

abbrev p44 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 2

abbrev p45 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p46 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 2

abbrev p47 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 3

abbrev p48 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p49 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 3

abbrev p50 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 4

abbrev p51 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 4

abbrev p52 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 5

abbrev p53 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p54 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 0

abbrev p55 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 0

abbrev p56 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 0

abbrev p57 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 0

abbrev p58 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 0

abbrev p59 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p60 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 1

abbrev p61 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 1

abbrev p62 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 1

abbrev p63 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 1

abbrev p64 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p65 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p66 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 2

abbrev p67 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 2

abbrev p68 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p69 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 3

abbrev p70 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 3

abbrev p71 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

abbrev p72 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 4

abbrev p73 {s : Nat} (G : Grid 3 7 s) : Prop := G.x 1+G.y 6=G.x 2+G.y 5

abbrev p76 {s : Nat} (G : Grid 3 7 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p77 {s : Nat} (G : Grid 3 7 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p79 {s : Nat} (G : Grid 3 7 s) : Prop := 3≤G.rank (G.x 1+G.y 0)

abbrev p80 {s : Nat} (G : Grid 3 7 s) : Prop := 3≤G.rank (G.x 0+G.y 1)

abbrev p82 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 1+G.y 0)

abbrev p83 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 0+G.y 1)

abbrev p85 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 1+G.y 0)

abbrev p86 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 0+G.y 1)

abbrev p88 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 1+G.y 0)

abbrev p89 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 0+G.y 1)

abbrev p91 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 1+G.y 0)

abbrev p92 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 0+G.y 1)

abbrev p94 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 1+G.y 0)

abbrev p95 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 0+G.y 1)

abbrev p96 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 1+G.y 0)

abbrev p98 {s : Nat} (G : Grid 3 7 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p99 {s : Nat} (G : Grid 3 7 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p100 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p101 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p102 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p103 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p104 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 1+G.y 1)

abbrev p105 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 0+G.y 2)

abbrev p106 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 1+G.y 1)

abbrev p107 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 0+G.y 2)

abbrev p108 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 1+G.y 1)

abbrev p109 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 0+G.y 2)

abbrev p110 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 1+G.y 1)

abbrev p111 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 0+G.y 2)

abbrev p112 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 1+G.y 1)

abbrev p113 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 0+G.y 2)

abbrev p114 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p115 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p116 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p117 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p118 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p119 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p120 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 1+G.y 2)

abbrev p121 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 0+G.y 3)

abbrev p122 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 1+G.y 2)

abbrev p123 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 0+G.y 3)

abbrev p124 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 1+G.y 2)

abbrev p125 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 0+G.y 3)

abbrev p126 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 1+G.y 2)

abbrev p127 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 0+G.y 3)

abbrev p128 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 1+G.y 2)

abbrev p129 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 0+G.y 3)

abbrev p130 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p131 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p132 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p133 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p134 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p135 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p136 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 1+G.y 3)

abbrev p137 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 0+G.y 4)

abbrev p138 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 1+G.y 3)

abbrev p139 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 0+G.y 4)

abbrev p140 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 1+G.y 3)

abbrev p141 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 0+G.y 4)

abbrev p142 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 1+G.y 3)

abbrev p143 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 0+G.y 4)

abbrev p144 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 1+G.y 3)

abbrev p145 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 0+G.y 4)

abbrev p146 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p147 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p148 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p149 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p150 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p151 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p152 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 1+G.y 4)

abbrev p153 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 0+G.y 5)

abbrev p154 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 1+G.y 4)

abbrev p155 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 0+G.y 5)

abbrev p156 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 1+G.y 4)

abbrev p157 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 0+G.y 5)

abbrev p158 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 1+G.y 4)

abbrev p159 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 0+G.y 5)

abbrev p160 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 1+G.y 4)

abbrev p161 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 0+G.y 5)

abbrev p162 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p164 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p166 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p167 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p168 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 1+G.y 5)

abbrev p169 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 0+G.y 6)

abbrev p170 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 1+G.y 5)

abbrev p171 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 0+G.y 6)

abbrev p172 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 1+G.y 5)

abbrev p173 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 0+G.y 6)

abbrev p174 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 1+G.y 5)

abbrev p175 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 0+G.y 6)

abbrev p176 {s : Nat} (G : Grid 3 7 s) : Prop := 14≤G.rank (G.x 1+G.y 5)

abbrev p177 {s : Nat} (G : Grid 3 7 s) : Prop := 14≤G.rank (G.x 0+G.y 6)

abbrev p178 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p179 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p180 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p181 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 1+G.y 6)

abbrev p182 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 1+G.y 6)

abbrev p183 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 1+G.y 6)

abbrev p184 {s : Nat} (G : Grid 3 7 s) : Prop := 14≤G.rank (G.x 1+G.y 6)

abbrev p185 {s : Nat} (G : Grid 3 7 s) : Prop := 15≤G.rank (G.x 1+G.y 6)

abbrev p186 {s : Nat} (G : Grid 3 7 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p187 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p188 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 2+G.y 0)

abbrev p189 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 2+G.y 0)

abbrev p190 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 2+G.y 0)

abbrev p191 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 2+G.y 0)

abbrev p192 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 2+G.y 0)

abbrev p193 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 2+G.y 0)

abbrev p194 {s : Nat} (G : Grid 3 7 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p195 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p196 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p197 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 2+G.y 1)

abbrev p198 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 2+G.y 1)

abbrev p199 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 2+G.y 1)

abbrev p200 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 2+G.y 1)

abbrev p201 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 2+G.y 1)

abbrev p202 {s : Nat} (G : Grid 3 7 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p203 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p204 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p205 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 2+G.y 2)

abbrev p206 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 2+G.y 2)

abbrev p207 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 2+G.y 2)

abbrev p208 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 2+G.y 2)

abbrev p209 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 2+G.y 2)

abbrev p210 {s : Nat} (G : Grid 3 7 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p211 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p212 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p213 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 2+G.y 3)

abbrev p214 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 2+G.y 3)

abbrev p215 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 2+G.y 3)

abbrev p216 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 2+G.y 3)

abbrev p217 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 2+G.y 3)

abbrev p218 {s : Nat} (G : Grid 3 7 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p219 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p220 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p221 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 2+G.y 4)

abbrev p222 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 2+G.y 4)

abbrev p223 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 2+G.y 4)

abbrev p224 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 2+G.y 4)

abbrev p225 {s : Nat} (G : Grid 3 7 s) : Prop := 14≤G.rank (G.x 2+G.y 4)

abbrev p226 {s : Nat} (G : Grid 3 7 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p227 {s : Nat} (G : Grid 3 7 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p228 {s : Nat} (G : Grid 3 7 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p229 {s : Nat} (G : Grid 3 7 s) : Prop := 11≤G.rank (G.x 2+G.y 5)

abbrev p230 {s : Nat} (G : Grid 3 7 s) : Prop := 12≤G.rank (G.x 2+G.y 5)

abbrev p231 {s : Nat} (G : Grid 3 7 s) : Prop := 13≤G.rank (G.x 2+G.y 5)

abbrev p232 {s : Nat} (G : Grid 3 7 s) : Prop := 14≤G.rank (G.x 2+G.y 5)

abbrev p233 {s : Nat} (G : Grid 3 7 s) : Prop := 15≤G.rank (G.x 2+G.y 5)

end Green28R16.Case03x07K17

