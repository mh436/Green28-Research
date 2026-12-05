import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case07x07K16

abbrev p1 {s : Nat} (G : Grid 7 7 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 7 7 s) : Prop := G.a 1=1

abbrev p5 {s : Nat} (G : Grid 7 7 s) : Prop := G.a 4=1

abbrev p7 {s : Nat} (G : Grid 7 7 s) : Prop := G.a 6=1

abbrev p8 {s : Nat} (G : Grid 7 7 s) : Prop := G.b 0=1

abbrev p9 {s : Nat} (G : Grid 7 7 s) : Prop := G.b 1=1

abbrev p14 {s : Nat} (G : Grid 7 7 s) : Prop := G.b 6=1

abbrev p15 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p21 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p22 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 1

abbrev p26 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p27 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p30 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p31 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 3

abbrev p32 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 3

abbrev p33 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p34 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 4

abbrev p35 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 1+G.y 5

abbrev p36 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 1=G.x 2+G.y 0

abbrev p42 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 1

abbrev p43 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p44 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p48 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 2

abbrev p49 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p50 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 2

abbrev p52 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 3

abbrev p53 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 3

abbrev p55 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 4

abbrev p56 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 2+G.y 5

abbrev p57 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 1=G.x 3+G.y 0

abbrev p58 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p59 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p60 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p64 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 1

abbrev p65 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p66 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p67 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 1

abbrev p71 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 2

abbrev p74 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 3

abbrev p76 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 4

abbrev p77 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 5

abbrev p78 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 1=G.x 4+G.y 0

abbrev p81 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 0

abbrev p82 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 0

abbrev p83 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 0

abbrev p84 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 2=G.x 4+G.y 1

abbrev p85 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 3=G.x 4+G.y 1

abbrev p86 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 4+G.y 1

abbrev p87 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 4+G.y 1

abbrev p88 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 1

abbrev p92 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 2

abbrev p95 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 4+G.y 3

abbrev p99 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 1=G.x 5+G.y 0

abbrev p103 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 5+G.y 0

abbrev p104 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 0

abbrev p109 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 1

abbrev p113 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 2

abbrev p116 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 5+G.y 3

abbrev p120 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 1=G.x 6+G.y 0

abbrev p123 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 4=G.x 6+G.y 0

abbrev p124 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 5=G.x 6+G.y 0

abbrev p125 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 6+G.y 0

abbrev p130 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 0+G.y 6=G.x 6+G.y 1

abbrev p147 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 2=G.x 2+G.y 1

abbrev p152 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 3=G.x 2+G.y 2

abbrev p153 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p156 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 3

abbrev p157 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 3

abbrev p159 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 2+G.y 4

abbrev p163 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 0

abbrev p173 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 2

abbrev p174 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 2

abbrev p175 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 2

abbrev p178 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 3

abbrev p180 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 4

abbrev p185 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 0

abbrev p189 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 2=G.x 4+G.y 1

abbrev p190 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 3=G.x 4+G.y 1

abbrev p191 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 4=G.x 4+G.y 1

abbrev p192 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 1

abbrev p193 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 6=G.x 4+G.y 1

abbrev p196 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 4+G.y 2

abbrev p207 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 4=G.x 5+G.y 0

abbrev p208 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 0

abbrev p213 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 5+G.y 1

abbrev p214 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 1

abbrev p218 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 2

abbrev p221 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 6=G.x 5+G.y 3

abbrev p227 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 3=G.x 6+G.y 0

abbrev p228 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 4=G.x 6+G.y 0

abbrev p229 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 6+G.y 0

abbrev p230 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 6=G.x 6+G.y 0

abbrev p234 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 5=G.x 6+G.y 1

abbrev p235 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 1+G.y 6=G.x 6+G.y 1

abbrev p252 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 1

abbrev p257 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 3=G.x 3+G.y 2

abbrev p261 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 4=G.x 3+G.y 3

abbrev p264 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 5=G.x 3+G.y 4

abbrev p268 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 2=G.x 4+G.y 0

abbrev p273 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 2=G.x 4+G.y 1

abbrev p274 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 3=G.x 4+G.y 1

abbrev p275 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 4=G.x 4+G.y 1

abbrev p276 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 5=G.x 4+G.y 1

abbrev p277 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 6=G.x 4+G.y 1

abbrev p296 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 4=G.x 5+G.y 1

abbrev p297 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 1

abbrev p301 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 5=G.x 5+G.y 2

abbrev p302 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 6=G.x 5+G.y 2

abbrev p305 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 6=G.x 5+G.y 3

abbrev p310 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 2=G.x 6+G.y 0

abbrev p311 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 3=G.x 6+G.y 0

abbrev p312 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 4=G.x 6+G.y 0

abbrev p313 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 5=G.x 6+G.y 0

abbrev p314 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 6=G.x 6+G.y 0

abbrev p318 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 2+G.y 5=G.x 6+G.y 1

abbrev p336 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 2=G.x 4+G.y 1

abbrev p337 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 1

abbrev p338 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 1

abbrev p339 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 1

abbrev p340 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 1

abbrev p341 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 3=G.x 4+G.y 2

abbrev p342 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 2

abbrev p345 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 4=G.x 4+G.y 3

abbrev p346 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 5=G.x 4+G.y 3

abbrev p350 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 6=G.x 4+G.y 5

abbrev p357 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 2=G.x 5+G.y 1

abbrev p358 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 3=G.x 5+G.y 1

abbrev p370 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 6=G.x 5+G.y 4

abbrev p371 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 6=G.x 5+G.y 5

abbrev p372 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 1=G.x 6+G.y 0

abbrev p373 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 2=G.x 6+G.y 0

abbrev p374 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 3=G.x 6+G.y 0

abbrev p375 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 4=G.x 6+G.y 0

abbrev p376 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 5=G.x 6+G.y 0

abbrev p380 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 4=G.x 6+G.y 1

abbrev p381 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 5=G.x 6+G.y 1

abbrev p385 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 3+G.y 5=G.x 6+G.y 2

abbrev p393 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 1=G.x 5+G.y 0

abbrev p404 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 3=G.x 5+G.y 2

abbrev p411 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 5=G.x 5+G.y 4

abbrev p413 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 6=G.x 5+G.y 5

abbrev p414 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 1=G.x 6+G.y 0

abbrev p415 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 2=G.x 6+G.y 0

abbrev p416 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 3=G.x 6+G.y 0

abbrev p420 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 4+G.y 2=G.x 6+G.y 1

abbrev p435 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 5+G.y 1=G.x 6+G.y 0

abbrev p436 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 5+G.y 2=G.x 6+G.y 0

abbrev p437 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 5+G.y 3=G.x 6+G.y 0

abbrev p441 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 5+G.y 2=G.x 6+G.y 1

abbrev p455 {s : Nat} (G : Grid 7 7 s) : Prop := G.x 5+G.y 6=G.x 6+G.y 5

abbrev p458 {s : Nat} (G : Grid 7 7 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p459 {s : Nat} (G : Grid 7 7 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p462 {s : Nat} (G : Grid 7 7 s) : Prop := 3≤G.rank (G.x 0+G.y 1)

abbrev p464 {s : Nat} (G : Grid 7 7 s) : Prop := 4≤G.rank (G.x 0+G.y 1)

abbrev p465 {s : Nat} (G : Grid 7 7 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p466 {s : Nat} (G : Grid 7 7 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p467 {s : Nat} (G : Grid 7 7 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p468 {s : Nat} (G : Grid 7 7 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p469 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 1+G.y 1)

abbrev p470 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 0+G.y 2)

abbrev p471 {s : Nat} (G : Grid 7 7 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p472 {s : Nat} (G : Grid 7 7 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p473 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p474 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p475 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p476 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 0+G.y 3)

abbrev p477 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p478 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p479 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p480 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p481 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p482 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 0+G.y 4)

abbrev p483 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p484 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p485 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p486 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p487 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p488 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 0+G.y 5)

abbrev p489 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 1+G.y 5)

abbrev p490 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p491 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p492 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p493 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p494 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 0+G.y 6)

abbrev p495 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p496 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p497 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p498 {s : Nat} (G : Grid 7 7 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p501 {s : Nat} (G : Grid 7 7 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p502 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p503 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p504 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p505 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p506 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p507 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 2+G.y 3)

abbrev p508 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p509 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p510 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 2+G.y 4)

abbrev p511 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p512 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p513 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 2+G.y 5)

abbrev p514 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p515 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p516 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p517 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p518 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p519 {s : Nat} (G : Grid 7 7 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p520 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p522 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p523 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p524 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p525 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p526 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p527 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p528 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 3+G.y 3)

abbrev p529 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p530 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p531 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 3+G.y 4)

abbrev p532 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p533 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p534 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 3+G.y 5)

abbrev p535 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p536 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p538 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p539 {s : Nat} (G : Grid 7 7 s) : Prop := 12≤G.rank (G.x 3+G.y 6)

abbrev p540 {s : Nat} (G : Grid 7 7 s) : Prop := 5≤G.rank (G.x 4+G.y 0)

abbrev p541 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 4+G.y 0)

abbrev p542 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 4+G.y 0)

abbrev p543 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 4+G.y 1)

abbrev p544 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 4+G.y 1)

abbrev p545 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 4+G.y 1)

abbrev p546 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 4+G.y 2)

abbrev p547 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 4+G.y 2)

abbrev p548 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 4+G.y 2)

abbrev p549 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 4+G.y 3)

abbrev p550 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 4+G.y 3)

abbrev p551 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 4+G.y 3)

abbrev p553 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 4+G.y 4)

abbrev p554 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 4+G.y 4)

abbrev p556 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 4+G.y 5)

abbrev p557 {s : Nat} (G : Grid 7 7 s) : Prop := 12≤G.rank (G.x 4+G.y 5)

abbrev p560 {s : Nat} (G : Grid 7 7 s) : Prop := 13≤G.rank (G.x 4+G.y 6)

abbrev p561 {s : Nat} (G : Grid 7 7 s) : Prop := 6≤G.rank (G.x 5+G.y 0)

abbrev p562 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 5+G.y 0)

abbrev p563 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 5+G.y 0)

abbrev p564 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 5+G.y 1)

abbrev p565 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 5+G.y 1)

abbrev p566 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 5+G.y 1)

abbrev p567 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 5+G.y 2)

abbrev p568 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 5+G.y 2)

abbrev p569 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 5+G.y 2)

abbrev p570 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 5+G.y 3)

abbrev p571 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 5+G.y 3)

abbrev p572 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 5+G.y 3)

abbrev p574 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 5+G.y 4)

abbrev p575 {s : Nat} (G : Grid 7 7 s) : Prop := 12≤G.rank (G.x 5+G.y 4)

abbrev p577 {s : Nat} (G : Grid 7 7 s) : Prop := 12≤G.rank (G.x 5+G.y 5)

abbrev p578 {s : Nat} (G : Grid 7 7 s) : Prop := 13≤G.rank (G.x 5+G.y 5)

abbrev p581 {s : Nat} (G : Grid 7 7 s) : Prop := 14≤G.rank (G.x 5+G.y 6)

abbrev p582 {s : Nat} (G : Grid 7 7 s) : Prop := 7≤G.rank (G.x 6+G.y 0)

abbrev p583 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 6+G.y 0)

abbrev p584 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 6+G.y 0)

abbrev p585 {s : Nat} (G : Grid 7 7 s) : Prop := 8≤G.rank (G.x 6+G.y 1)

abbrev p586 {s : Nat} (G : Grid 7 7 s) : Prop := 9≤G.rank (G.x 6+G.y 1)

abbrev p587 {s : Nat} (G : Grid 7 7 s) : Prop := 10≤G.rank (G.x 6+G.y 1)

abbrev p590 {s : Nat} (G : Grid 7 7 s) : Prop := 11≤G.rank (G.x 6+G.y 2)

abbrev p593 {s : Nat} (G : Grid 7 7 s) : Prop := 12≤G.rank (G.x 6+G.y 3)

abbrev p596 {s : Nat} (G : Grid 7 7 s) : Prop := 13≤G.rank (G.x 6+G.y 4)

abbrev p599 {s : Nat} (G : Grid 7 7 s) : Prop := 14≤G.rank (G.x 6+G.y 5)

end Green28R16.Case07x07K16

