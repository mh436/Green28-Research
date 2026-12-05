import SectorResolution

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x10K16

abbrev p1 {s : Nat} (G : Grid 4 10 s) : Prop := G.a 0=1

abbrev p2 {s : Nat} (G : Grid 4 10 s) : Prop := G.a 1=1

abbrev p3 {s : Nat} (G : Grid 4 10 s) : Prop := G.a 2=1

abbrev p4 {s : Nat} (G : Grid 4 10 s) : Prop := G.a 3=1

abbrev p5 {s : Nat} (G : Grid 4 10 s) : Prop := G.b 0=1

abbrev p6 {s : Nat} (G : Grid 4 10 s) : Prop := G.b 1=1

abbrev p12 {s : Nat} (G : Grid 4 10 s) : Prop := G.b 7=1

abbrev p13 {s : Nat} (G : Grid 4 10 s) : Prop := G.b 8=1

abbrev p14 {s : Nat} (G : Grid 4 10 s) : Prop := G.b 9=1

abbrev p15 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 1=G.x 1+G.y 0

abbrev p24 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 2=G.x 1+G.y 1

abbrev p32 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 3=G.x 1+G.y 2

abbrev p33 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 2

abbrev p39 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 4=G.x 1+G.y 3

abbrev p45 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 5=G.x 1+G.y 4

abbrev p54 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 7=G.x 1+G.y 6

abbrev p55 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 6

abbrev p56 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 6

abbrev p57 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 8=G.x 1+G.y 7

abbrev p58 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 7

abbrev p59 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 1+G.y 8

abbrev p61 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 2=G.x 2+G.y 0

abbrev p70 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 3=G.x 2+G.y 1

abbrev p71 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 4=G.x 2+G.y 1

abbrev p79 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 5=G.x 2+G.y 2

abbrev p98 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 2+G.y 5

abbrev p101 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 2+G.y 6

abbrev p103 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 2+G.y 7

abbrev p104 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 2+G.y 8

abbrev p106 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 2=G.x 3+G.y 0

abbrev p107 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 3=G.x 3+G.y 0

abbrev p108 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 0

abbrev p109 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 0

abbrev p110 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 0

abbrev p116 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 4=G.x 3+G.y 1

abbrev p117 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 5=G.x 3+G.y 1

abbrev p125 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 6=G.x 3+G.y 2

abbrev p132 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 7=G.x 3+G.y 3

abbrev p138 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 4

abbrev p139 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 3+G.y 4

abbrev p143 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 3+G.y 5

abbrev p146 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 3+G.y 6

abbrev p147 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 8=G.x 3+G.y 7

abbrev p148 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 3+G.y 7

abbrev p149 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 0+G.y 9=G.x 3+G.y 8

abbrev p150 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 1=G.x 2+G.y 0

abbrev p168 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 4=G.x 2+G.y 2

abbrev p194 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 9=G.x 2+G.y 8

abbrev p195 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 1=G.x 3+G.y 0

abbrev p196 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 2=G.x 3+G.y 0

abbrev p197 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 0

abbrev p198 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 4=G.x 3+G.y 0

abbrev p212 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 3=G.x 3+G.y 2

abbrev p220 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 5=G.x 3+G.y 3

abbrev p235 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 6

abbrev p237 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 8=G.x 3+G.y 7

abbrev p238 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 9=G.x 3+G.y 7

abbrev p239 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 1+G.y 9=G.x 3+G.y 8

abbrev p240 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 1=G.x 3+G.y 0

abbrev p241 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 0

abbrev p248 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 0

abbrev p249 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 2=G.x 3+G.y 1

abbrev p256 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 1

abbrev p263 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 2

abbrev p269 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 3

abbrev p274 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 4

abbrev p278 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 5

abbrev p281 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 6

abbrev p282 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 8=G.x 3+G.y 7

abbrev p283 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 7

abbrev p284 {s : Nat} (G : Grid 4 10 s) : Prop := G.x 2+G.y 9=G.x 3+G.y 8

abbrev p287 {s : Nat} (G : Grid 4 10 s) : Prop := 2≤G.rank (G.x 1+G.y 0)

abbrev p288 {s : Nat} (G : Grid 4 10 s) : Prop := 2≤G.rank (G.x 0+G.y 1)

abbrev p294 {s : Nat} (G : Grid 4 10 s) : Prop := 3≤G.rank (G.x 1+G.y 1)

abbrev p295 {s : Nat} (G : Grid 4 10 s) : Prop := 3≤G.rank (G.x 0+G.y 2)

abbrev p296 {s : Nat} (G : Grid 4 10 s) : Prop := 4≤G.rank (G.x 1+G.y 1)

abbrev p297 {s : Nat} (G : Grid 4 10 s) : Prop := 4≤G.rank (G.x 0+G.y 2)

abbrev p300 {s : Nat} (G : Grid 4 10 s) : Prop := 4≤G.rank (G.x 1+G.y 2)

abbrev p301 {s : Nat} (G : Grid 4 10 s) : Prop := 4≤G.rank (G.x 0+G.y 3)

abbrev p302 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 1+G.y 2)

abbrev p303 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 0+G.y 3)

abbrev p304 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 1+G.y 2)

abbrev p306 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 1+G.y 3)

abbrev p307 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 0+G.y 4)

abbrev p308 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 1+G.y 3)

abbrev p309 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 0+G.y 4)

abbrev p310 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 1+G.y 3)

abbrev p312 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 1+G.y 4)

abbrev p313 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 0+G.y 5)

abbrev p314 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 1+G.y 4)

abbrev p315 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 0+G.y 5)

abbrev p316 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 1+G.y 4)

abbrev p319 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 0+G.y 6)

abbrev p320 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 1+G.y 5)

abbrev p321 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 0+G.y 6)

abbrev p322 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 1+G.y 5)

abbrev p324 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 1+G.y 6)

abbrev p325 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 0+G.y 7)

abbrev p326 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 1+G.y 6)

abbrev p327 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 0+G.y 7)

abbrev p328 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 1+G.y 6)

abbrev p330 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 1+G.y 7)

abbrev p331 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 0+G.y 8)

abbrev p332 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 1+G.y 7)

abbrev p333 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 0+G.y 8)

abbrev p334 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 1+G.y 7)

abbrev p335 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 0+G.y 8)

abbrev p337 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 0+G.y 9)

abbrev p338 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 1+G.y 8)

abbrev p339 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 0+G.y 9)

abbrev p340 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 1+G.y 8)

abbrev p341 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 0+G.y 9)

abbrev p343 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 1+G.y 9)

abbrev p344 {s : Nat} (G : Grid 4 10 s) : Prop := 13≤G.rank (G.x 1+G.y 9)

abbrev p345 {s : Nat} (G : Grid 4 10 s) : Prop := 3≤G.rank (G.x 2+G.y 0)

abbrev p348 {s : Nat} (G : Grid 4 10 s) : Prop := 4≤G.rank (G.x 2+G.y 1)

abbrev p349 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 2+G.y 1)

abbrev p350 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 2+G.y 1)

abbrev p351 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 2+G.y 2)

abbrev p352 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 2+G.y 2)

abbrev p353 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 2+G.y 2)

abbrev p355 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 2+G.y 3)

abbrev p356 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 2+G.y 3)

abbrev p358 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 2+G.y 4)

abbrev p359 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 2+G.y 4)

abbrev p361 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 2+G.y 5)

abbrev p362 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 2+G.y 5)

abbrev p363 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 2+G.y 6)

abbrev p364 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 2+G.y 6)

abbrev p365 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 2+G.y 6)

abbrev p366 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 2+G.y 7)

abbrev p367 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 2+G.y 7)

abbrev p368 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 2+G.y 7)

abbrev p369 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 2+G.y 8)

abbrev p370 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 2+G.y 8)

abbrev p371 {s : Nat} (G : Grid 4 10 s) : Prop := 13≤G.rank (G.x 2+G.y 8)

abbrev p372 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 2+G.y 9)

abbrev p373 {s : Nat} (G : Grid 4 10 s) : Prop := 13≤G.rank (G.x 2+G.y 9)

abbrev p374 {s : Nat} (G : Grid 4 10 s) : Prop := 14≤G.rank (G.x 2+G.y 9)

abbrev p375 {s : Nat} (G : Grid 4 10 s) : Prop := 4≤G.rank (G.x 3+G.y 0)

abbrev p376 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 3+G.y 0)

abbrev p377 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 3+G.y 0)

abbrev p378 {s : Nat} (G : Grid 4 10 s) : Prop := 5≤G.rank (G.x 3+G.y 1)

abbrev p379 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 3+G.y 1)

abbrev p380 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 3+G.y 1)

abbrev p381 {s : Nat} (G : Grid 4 10 s) : Prop := 6≤G.rank (G.x 3+G.y 2)

abbrev p382 {s : Nat} (G : Grid 4 10 s) : Prop := 7≤G.rank (G.x 3+G.y 2)

abbrev p383 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 3+G.y 2)

abbrev p385 {s : Nat} (G : Grid 4 10 s) : Prop := 8≤G.rank (G.x 3+G.y 3)

abbrev p386 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 3+G.y 3)

abbrev p388 {s : Nat} (G : Grid 4 10 s) : Prop := 9≤G.rank (G.x 3+G.y 4)

abbrev p389 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 3+G.y 4)

abbrev p391 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 3+G.y 5)

abbrev p392 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 3+G.y 5)

abbrev p393 {s : Nat} (G : Grid 4 10 s) : Prop := 10≤G.rank (G.x 3+G.y 6)

abbrev p394 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 3+G.y 6)

abbrev p395 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 3+G.y 6)

abbrev p396 {s : Nat} (G : Grid 4 10 s) : Prop := 11≤G.rank (G.x 3+G.y 7)

abbrev p397 {s : Nat} (G : Grid 4 10 s) : Prop := 12≤G.rank (G.x 3+G.y 7)

abbrev p398 {s : Nat} (G : Grid 4 10 s) : Prop := 13≤G.rank (G.x 3+G.y 7)

abbrev p401 {s : Nat} (G : Grid 4 10 s) : Prop := 14≤G.rank (G.x 3+G.y 8)

end Green28R16.Case04x10K16

