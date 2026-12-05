import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

abbrev p1 {s : Nat} (G : Grid 6 6 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 6 6 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 6 6 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 6 6 s) : Prop := G.a 3=1

abbrev p5 {s : Nat} (G : Grid 6 6 s) : Prop := G.a 4=1

abbrev p6 {s : Nat} (G : Grid 6 6 s) : Prop := G.a 5=1

abbrev p7 {s : Nat} (G : Grid 6 6 s) : Prop := G.b 0=1

abbrev p8 {s : Nat} (G : Grid 6 6 s) : Prop := G.b 1=1

abbrev p9 {s : Nat} (G : Grid 6 6 s) : Prop := G.b 2=1

abbrev p10 {s : Nat} (G : Grid 6 6 s) : Prop := G.b 3=1

abbrev p11 {s : Nat} (G : Grid 6 6 s) : Prop := G.b 4=1

abbrev p12 {s : Nat} (G : Grid 6 6 s) : Prop := G.b 5=1

abbrev p13 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p14 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 0

abbrev p15 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 0

abbrev p16 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 0

abbrev p17 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 0

abbrev p18 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p19 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p20 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 1

abbrev p21 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 1

abbrev p22 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p23 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p24 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 2

abbrev p25 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p26 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p27 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p28 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p29 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p30 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 0

abbrev p31 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 0

abbrev p32 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 0

abbrev p33 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p34 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p35 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p36 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 1

abbrev p37 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 2

abbrev p38 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 2

abbrev p39 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p40 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 3

abbrev p41 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p42 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 4

abbrev p43 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 1=G.x 3+G.y 0

abbrev p44 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p45 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p46 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p47 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 0

abbrev p48 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 1

abbrev p49 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 1

abbrev p50 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p51 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p52 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 2

abbrev p53 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 2

abbrev p54 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 2

abbrev p55 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 3

abbrev p56 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 3

abbrev p57 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 4

abbrev p58 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 1=G.x 4+G.y 0

abbrev p59 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 4+G.y 0

abbrev p60 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 0

abbrev p61 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 0

abbrev p62 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 0

abbrev p63 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 4+G.y 1

abbrev p64 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 1

abbrev p65 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 1

abbrev p66 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 1

abbrev p67 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 2

abbrev p68 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 2

abbrev p69 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 2

abbrev p70 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 3

abbrev p71 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 3

abbrev p72 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 4

abbrev p73 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 1=G.x 5+G.y 0

abbrev p74 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 5+G.y 0

abbrev p75 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 5+G.y 0

abbrev p76 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 5+G.y 0

abbrev p77 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 0

abbrev p78 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 2=G.x 5+G.y 1

abbrev p79 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 5+G.y 1

abbrev p80 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 5+G.y 1

abbrev p81 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 1

abbrev p82 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 3=G.x 5+G.y 2

abbrev p83 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 5+G.y 2

abbrev p84 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 2

abbrev p85 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 4=G.x 5+G.y 3

abbrev p86 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 3

abbrev p87 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 4

abbrev p88 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p89 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 0

abbrev p90 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 0

abbrev p91 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 0

abbrev p92 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 0

abbrev p93 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p94 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 1

abbrev p95 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 1

abbrev p96 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 1

abbrev p97 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p98 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p99 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 2

abbrev p100 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p101 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 3

abbrev p102 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

abbrev p103 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 1=G.x 3+G.y 0

abbrev p104 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 0

abbrev p105 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 0

abbrev p106 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 0

abbrev p107 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 0

abbrev p108 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 1

abbrev p109 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 1

abbrev p110 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 1

abbrev p111 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 1

abbrev p112 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 2

abbrev p113 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 2

abbrev p114 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 2

abbrev p115 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 3

abbrev p116 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 3

abbrev p117 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 4

abbrev p118 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 1=G.x 4+G.y 0

abbrev p119 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 0

abbrev p120 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 0

abbrev p121 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 0

abbrev p122 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 0

abbrev p123 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 1

abbrev p124 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 1

abbrev p125 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 1

abbrev p126 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 1

abbrev p127 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 2

abbrev p128 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 2

abbrev p129 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 2

abbrev p130 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 3

abbrev p131 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 3

abbrev p132 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 4

abbrev p133 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 1=G.x 5+G.y 0

abbrev p134 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 5+G.y 0

abbrev p135 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 5+G.y 0

abbrev p136 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 5+G.y 0

abbrev p137 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 0

abbrev p138 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 2=G.x 5+G.y 1

abbrev p139 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 5+G.y 1

abbrev p140 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 5+G.y 1

abbrev p141 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 1

abbrev p142 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 3=G.x 5+G.y 2

abbrev p143 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 5+G.y 2

abbrev p144 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 2

abbrev p145 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 4=G.x 5+G.y 3

abbrev p146 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 3

abbrev p147 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 4

abbrev p148 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p149 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 0

abbrev p150 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 0

abbrev p151 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 0

abbrev p152 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 0

abbrev p153 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 1

abbrev p154 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 1

abbrev p155 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 1

abbrev p156 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 1

abbrev p157 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 2

abbrev p158 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 2

abbrev p159 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 2

abbrev p160 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 3

abbrev p161 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 3

abbrev p162 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 4

abbrev p163 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 1=G.x 4+G.y 0

abbrev p164 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 2=G.x 4+G.y 0

abbrev p165 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 0

abbrev p166 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 0

abbrev p167 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 0

abbrev p168 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 2=G.x 4+G.y 1

abbrev p169 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 1

abbrev p170 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 1

abbrev p171 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 1

abbrev p172 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 2

abbrev p173 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 2

abbrev p174 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 2

abbrev p175 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 3

abbrev p176 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 3

abbrev p177 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 4

abbrev p178 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 1=G.x 5+G.y 0

abbrev p179 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 2=G.x 5+G.y 0

abbrev p180 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 5+G.y 0

abbrev p181 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 5+G.y 0

abbrev p182 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 0

abbrev p183 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 2=G.x 5+G.y 1

abbrev p184 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 5+G.y 1

abbrev p185 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 5+G.y 1

abbrev p186 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 1

abbrev p187 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 3=G.x 5+G.y 2

abbrev p188 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 5+G.y 2

abbrev p189 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 2

abbrev p190 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 4=G.x 5+G.y 3

abbrev p191 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 3

abbrev p192 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 4

abbrev p193 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 1=G.x 4+G.y 0

abbrev p194 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 2=G.x 4+G.y 0

abbrev p195 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 0

abbrev p196 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 0

abbrev p197 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 0

abbrev p198 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 2=G.x 4+G.y 1

abbrev p199 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 1

abbrev p200 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 1

abbrev p201 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 1

abbrev p202 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 2

abbrev p203 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 2

abbrev p204 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 2

abbrev p205 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 3

abbrev p206 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 3

abbrev p207 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 4

abbrev p208 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 1=G.x 5+G.y 0

abbrev p209 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 2=G.x 5+G.y 0

abbrev p210 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 3=G.x 5+G.y 0

abbrev p211 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 5+G.y 0

abbrev p212 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 5+G.y 0

abbrev p213 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 2=G.x 5+G.y 1

abbrev p214 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 3=G.x 5+G.y 1

abbrev p215 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 5+G.y 1

abbrev p216 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 5+G.y 1

abbrev p217 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 3=G.x 5+G.y 2

abbrev p218 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 5+G.y 2

abbrev p219 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 5+G.y 2

abbrev p220 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 4=G.x 5+G.y 3

abbrev p221 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 5+G.y 3

abbrev p222 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 3+G.y 5=G.x 5+G.y 4

abbrev p223 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 1=G.x 5+G.y 0

abbrev p224 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 2=G.x 5+G.y 0

abbrev p225 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 3=G.x 5+G.y 0

abbrev p226 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 4=G.x 5+G.y 0

abbrev p227 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 5=G.x 5+G.y 0

abbrev p228 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 2=G.x 5+G.y 1

abbrev p229 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 3=G.x 5+G.y 1

abbrev p230 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 4=G.x 5+G.y 1

abbrev p231 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 5=G.x 5+G.y 1

abbrev p232 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 3=G.x 5+G.y 2

abbrev p233 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 4=G.x 5+G.y 2

abbrev p234 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 5=G.x 5+G.y 2

abbrev p235 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 4=G.x 5+G.y 3

abbrev p236 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 5=G.x 5+G.y 3

abbrev p237 {s : Nat} (G : Grid 6 6 s) : Prop := G.x 4+G.y 5=G.x 5+G.y 4

abbrev p240 {s : Nat} (G : Grid 6 6 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p241 {s : Nat} (G : Grid 6 6 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p243 {s : Nat} (G : Grid 6 6 s) : Prop := 3≤G.rank (G.x 1+G.y 0)

abbrev p244 {s : Nat} (G : Grid 6 6 s) : Prop := 3≤G.rank (G.x 0+G.y 1)

abbrev p246 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 1+G.y 0)

abbrev p247 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 0+G.y 1)

abbrev p249 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 1+G.y 0)

abbrev p250 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 0+G.y 1)

abbrev p252 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 1+G.y 0)

abbrev p253 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 0+G.y 1)

abbrev p254 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 1+G.y 0)

abbrev p255 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 0+G.y 1)

abbrev p256 {s : Nat} (G : Grid 6 6 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p257 {s : Nat} (G : Grid 6 6 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p258 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p259 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p260 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p261 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p262 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 1+G.y 1)

abbrev p263 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 0+G.y 2)

abbrev p264 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 1+G.y 1)

abbrev p265 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 0+G.y 2)

abbrev p266 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 1+G.y 1)

abbrev p267 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 0+G.y 2)

abbrev p268 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p269 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p270 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p271 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p272 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p273 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p274 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 1+G.y 2)

abbrev p275 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 0+G.y 3)

abbrev p276 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 1+G.y 2)

abbrev p277 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 0+G.y 3)

abbrev p278 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 1+G.y 2)

abbrev p279 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 0+G.y 3)

abbrev p280 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p281 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p282 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p283 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p284 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p285 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p286 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 1+G.y 3)

abbrev p287 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 0+G.y 4)

abbrev p288 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 1+G.y 3)

abbrev p289 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 0+G.y 4)

abbrev p290 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 1+G.y 3)

abbrev p291 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 0+G.y 4)

abbrev p292 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p293 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p294 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p295 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p296 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p297 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p298 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 1+G.y 4)

abbrev p299 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 0+G.y 5)

abbrev p300 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 1+G.y 4)

abbrev p301 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 0+G.y 5)

abbrev p302 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 1+G.y 4)

abbrev p303 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 0+G.y 5)

abbrev p304 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p305 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p306 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p307 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 1+G.y 5)

abbrev p308 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 1+G.y 5)

abbrev p309 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 1+G.y 5)

abbrev p310 {s : Nat} (G : Grid 6 6 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p311 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 2+G.y 0)

abbrev p312 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 2+G.y 0)

abbrev p313 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 2+G.y 0)

abbrev p314 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 2+G.y 0)

abbrev p315 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 2+G.y 0)

abbrev p316 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p317 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p318 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p319 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 2+G.y 1)

abbrev p320 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 2+G.y 1)

abbrev p321 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 2+G.y 1)

abbrev p322 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p323 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p324 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p325 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 2+G.y 2)

abbrev p326 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 2+G.y 2)

abbrev p327 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 2+G.y 2)

abbrev p328 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p329 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p330 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p331 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 2+G.y 3)

abbrev p332 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 2+G.y 3)

abbrev p333 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 2+G.y 3)

abbrev p334 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p335 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p336 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p337 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 2+G.y 4)

abbrev p338 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 2+G.y 4)

abbrev p339 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 2+G.y 4)

abbrev p340 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p341 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p342 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p343 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 2+G.y 5)

abbrev p344 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 2+G.y 5)

abbrev p345 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 2+G.y 5)

abbrev p346 {s : Nat} (G : Grid 6 6 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p347 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p348 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 3+G.y 0)

abbrev p349 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 3+G.y 0)

abbrev p350 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 3+G.y 0)

abbrev p351 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 3+G.y 0)

abbrev p352 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p353 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p354 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p355 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 3+G.y 1)

abbrev p356 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 3+G.y 1)

abbrev p357 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 3+G.y 1)

abbrev p358 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p359 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p360 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p361 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 3+G.y 2)

abbrev p362 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 3+G.y 2)

abbrev p363 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 3+G.y 2)

abbrev p364 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 3+G.y 3)

abbrev p365 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p366 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p367 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 3+G.y 3)

abbrev p368 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 3+G.y 3)

abbrev p369 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 3+G.y 3)

abbrev p370 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 3+G.y 4)

abbrev p371 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p372 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p373 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 3+G.y 4)

abbrev p374 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 3+G.y 4)

abbrev p375 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 3+G.y 4)

abbrev p376 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p377 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p378 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p379 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 3+G.y 5)

abbrev p380 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 3+G.y 5)

abbrev p381 {s : Nat} (G : Grid 6 6 s) : Prop := 14≤G.rank (G.x 3+G.y 5)

abbrev p382 {s : Nat} (G : Grid 6 6 s) : Prop := 5≤G.rank (G.x 4+G.y 0)

abbrev p383 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 4+G.y 0)

abbrev p384 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 4+G.y 0)

abbrev p385 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 4+G.y 0)

abbrev p386 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 4+G.y 0)

abbrev p387 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 4+G.y 0)

abbrev p388 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 4+G.y 1)

abbrev p389 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 4+G.y 1)

abbrev p390 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 4+G.y 1)

abbrev p391 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 4+G.y 1)

abbrev p392 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 4+G.y 1)

abbrev p393 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 4+G.y 1)

abbrev p394 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 4+G.y 2)

abbrev p395 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 4+G.y 2)

abbrev p396 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 4+G.y 2)

abbrev p397 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 4+G.y 2)

abbrev p398 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 4+G.y 2)

abbrev p399 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 4+G.y 2)

abbrev p400 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 4+G.y 3)

abbrev p401 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 4+G.y 3)

abbrev p402 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 4+G.y 3)

abbrev p403 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 4+G.y 3)

abbrev p404 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 4+G.y 3)

abbrev p405 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 4+G.y 3)

abbrev p406 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 4+G.y 4)

abbrev p407 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 4+G.y 4)

abbrev p408 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 4+G.y 4)

abbrev p409 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 4+G.y 4)

abbrev p410 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 4+G.y 4)

abbrev p411 {s : Nat} (G : Grid 6 6 s) : Prop := 14≤G.rank (G.x 4+G.y 4)

abbrev p412 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 4+G.y 5)

abbrev p413 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 4+G.y 5)

abbrev p414 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 4+G.y 5)

abbrev p415 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 4+G.y 5)

abbrev p416 {s : Nat} (G : Grid 6 6 s) : Prop := 14≤G.rank (G.x 4+G.y 5)

abbrev p417 {s : Nat} (G : Grid 6 6 s) : Prop := 15≤G.rank (G.x 4+G.y 5)

abbrev p418 {s : Nat} (G : Grid 6 6 s) : Prop := 6≤G.rank (G.x 5+G.y 0)

abbrev p419 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 5+G.y 0)

abbrev p420 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 5+G.y 0)

abbrev p421 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 5+G.y 0)

abbrev p422 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 5+G.y 0)

abbrev p423 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 5+G.y 0)

abbrev p424 {s : Nat} (G : Grid 6 6 s) : Prop := 7≤G.rank (G.x 5+G.y 1)

abbrev p425 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 5+G.y 1)

abbrev p426 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 5+G.y 1)

abbrev p427 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 5+G.y 1)

abbrev p428 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 5+G.y 1)

abbrev p429 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 5+G.y 1)

abbrev p430 {s : Nat} (G : Grid 6 6 s) : Prop := 8≤G.rank (G.x 5+G.y 2)

abbrev p431 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 5+G.y 2)

abbrev p432 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 5+G.y 2)

abbrev p433 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 5+G.y 2)

abbrev p434 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 5+G.y 2)

abbrev p435 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 5+G.y 2)

abbrev p436 {s : Nat} (G : Grid 6 6 s) : Prop := 9≤G.rank (G.x 5+G.y 3)

abbrev p437 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 5+G.y 3)

abbrev p438 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 5+G.y 3)

abbrev p439 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 5+G.y 3)

abbrev p440 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 5+G.y 3)

abbrev p441 {s : Nat} (G : Grid 6 6 s) : Prop := 14≤G.rank (G.x 5+G.y 3)

abbrev p442 {s : Nat} (G : Grid 6 6 s) : Prop := 10≤G.rank (G.x 5+G.y 4)

abbrev p443 {s : Nat} (G : Grid 6 6 s) : Prop := 11≤G.rank (G.x 5+G.y 4)

abbrev p444 {s : Nat} (G : Grid 6 6 s) : Prop := 12≤G.rank (G.x 5+G.y 4)

abbrev p445 {s : Nat} (G : Grid 6 6 s) : Prop := 13≤G.rank (G.x 5+G.y 4)

abbrev p446 {s : Nat} (G : Grid 6 6 s) : Prop := 14≤G.rank (G.x 5+G.y 4)

abbrev p447 {s : Nat} (G : Grid 6 6 s) : Prop := 15≤G.rank (G.x 5+G.y 4)

end Green28R16.Case06x06K17

