import Case05x05K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K17

theorem h1343 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p34 G) → (p178 G) → (¬p180 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1348 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (¬p136 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1349 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (¬p138 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1350 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p35 G) → (p138 G) → (¬p140 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1351 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p140 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1352 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p239 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1355 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p240 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1357 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p144 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1358 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p241 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1360 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p146 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1361 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p242 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1363 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p148 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1364 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p243 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1367 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p244 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1369 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1370 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p35 G) → (p246 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1371 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (¬p152 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1372 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p36 G) → (p152 G) → (¬p154 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1373 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p154 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1374 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p239 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1375 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p36 G) → (p154 G) → (¬p156 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1376 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p156 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1377 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p240 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1378 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p36 G) → (p156 G) → (¬p158 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1379 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p158 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1380 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p241 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1381 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p36 G) → (p158 G) → (¬p160 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1382 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p160 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1383 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p242 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1384 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p36 G) → (p160 G) → (¬p162 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1385 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p162 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1386 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p243 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1387 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p36 G) → (p162 G) → (¬p164 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1388 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p164 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1389 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p244 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1392 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p245 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1394 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p36 G) → (p246 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1395 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (¬p168 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1398 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p168 G) → (¬p170 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1401 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p170 G) → (¬p172 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1404 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p172 G) → (¬p174 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1407 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p174 G) → (¬p176 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1410 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p176 G) → (¬p178 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1413 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p178 G) → (¬p180 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1416 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p180 G) → (¬p182 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1419 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p37 G) → (p182 G) → (p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1420 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (¬p152 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1421 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (¬p154 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1424 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p247 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1425 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p38 G) → (p156 G) → (¬p158 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1426 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p158 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1427 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p248 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1428 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p38 G) → (p158 G) → (¬p160 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1429 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p160 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1430 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p249 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1432 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p162 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1433 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p250 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1434 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p38 G) → (p162 G) → (¬p164 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1435 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p164 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p251 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1437 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p38 G) → (p164 G) → (¬p166 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1439 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p252 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1441 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p253 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1442 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p38 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1450 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p39 G) → (p172 G) → (¬p174 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1453 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p39 G) → (p174 G) → (¬p176 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1456 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p39 G) → (p176 G) → (¬p178 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1459 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p39 G) → (p178 G) → (¬p180 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1462 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p39 G) → (p180 G) → (¬p182 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1465 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p39 G) → (p182 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1484 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p40 G) → (p180 G) → (¬p182 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1487 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p40 G) → (p182 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1514 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p42 G) → (p138 G) → (¬p140 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1536 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p43 G) → (p152 G) → (¬p154 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1539 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p43 G) → (p154 G) → (¬p156 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p43 G) → (p156 G) → (¬p158 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1545 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p43 G) → (p158 G) → (¬p160 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1551 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p43 G) → (p162 G) → (¬p164 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p43 G) → (p164 G) → (¬p166 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1559 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (¬p168 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1562 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p168 G) → (¬p170 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1565 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p170 G) → (¬p172 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1568 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p172 G) → (¬p174 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1571 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p174 G) → (¬p176 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1574 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p176 G) → (¬p178 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1577 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p178 G) → (¬p180 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1580 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p180 G) → (¬p182 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1583 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p44 G) → (p182 G) → (p278 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1585 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (¬p138 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1586 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (¬p140 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1589 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p279 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1592 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p280 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1593 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p45 G) → (p144 G) → (¬p146 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1595 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p281 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1598 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p282 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1601 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p283 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1603 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1604 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1605 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p45 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1606 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (¬p152 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1607 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (¬p154 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1609 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p156 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1610 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p279 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1612 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p158 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1613 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p280 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1614 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p46 G) → (p158 G) → (¬p160 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1615 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p160 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1616 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p281 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1617 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p46 G) → (p160 G) → (¬p162 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1618 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p162 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1619 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p282 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1620 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p46 G) → (p162 G) → (¬p164 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1621 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p164 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1622 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p283 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1623 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p46 G) → (p164 G) → (¬p166 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1625 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p284 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1627 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1628 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p46 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1636 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p47 G) → (p172 G) → (¬p174 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1639 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p47 G) → (p174 G) → (¬p176 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1642 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p47 G) → (p176 G) → (¬p178 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1645 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p47 G) → (p178 G) → (¬p180 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1648 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p47 G) → (p180 G) → (¬p182 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1651 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p47 G) → (p182 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1653 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (¬p152 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1654 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (¬p154 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1655 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (¬p156 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1658 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p287 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1661 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p288 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1662 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p48 G) → (p160 G) → (¬p162 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1664 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p289 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1667 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p290 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1670 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p291 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1672 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1673 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1674 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p48 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1683 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p49 G) → (p174 G) → (¬p176 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1686 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p49 G) → (p176 G) → (¬p178 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p49 G) → (p182 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1720 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p51 G) → (¬p135 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1721 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p135 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1722 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p191 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1723 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p51 G) → (p135 G) → (¬p137 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1724 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p137 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1725 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p192 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1726 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p51 G) → (p137 G) → (¬p139 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1727 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p139 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1728 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p193 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1729 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p51 G) → (p139 G) → (¬p141 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1730 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p141 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1731 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p194 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1732 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p51 G) → (p141 G) → (¬p143 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1733 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p143 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1734 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p195 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1735 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p51 G) → (p143 G) → (¬p145 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1736 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p145 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1737 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p196 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1738 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p51 G) → (p145 G) → (¬p147 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1739 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p147 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1740 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p51 G) → (p197 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1745 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (¬p191 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1746 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p52 G) → (¬p151 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1747 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p151 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1748 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p192 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1749 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p52 G) → (p151 G) → (¬p153 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p153 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1751 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p193 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1752 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p52 G) → (p153 G) → (¬p155 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1753 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p155 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1754 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p194 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1756 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p157 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1757 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p195 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1759 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p159 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1760 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p196 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1761 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p52 G) → (p159 G) → (¬p161 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1762 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p161 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1763 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p197 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1765 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p163 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1766 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p198 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1768 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p52 G) → (p165 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1769 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (¬p191 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1770 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1771 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p53 G) → (¬p167 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1772 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p167 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1773 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p193 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1775 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p169 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1776 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p194 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1778 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p171 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1779 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p195 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1780 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p53 G) → (p171 G) → (¬p173 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1781 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p173 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1782 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p196 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1784 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p175 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1785 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p197 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1787 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p177 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1790 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p179 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1791 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p53 G) → (p181 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1792 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (¬p191 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1793 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1794 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1796 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p183 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1799 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p184 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1802 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p185 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1805 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p186 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1806 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p197 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1808 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p187 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1811 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p188 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1812 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p189 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1813 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p54 G) → (p190 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1814 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (¬p151 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1815 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p151 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1816 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p199 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (p151 G) → (¬p153 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1818 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p153 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1819 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p200 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1820 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (p153 G) → (¬p155 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1821 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p155 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1822 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p201 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1823 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (p155 G) → (¬p157 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1824 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p157 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1825 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p202 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1826 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (p157 G) → (¬p159 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1827 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p159 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1828 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p203 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1829 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (p159 G) → (¬p161 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1830 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p161 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1831 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p204 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1832 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (p161 G) → (¬p163 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1833 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p163 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1834 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p205 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1835 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p55 G) → (p163 G) → (¬p165 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1836 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p165 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1837 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p55 G) → (p206 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1839 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1840 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p56 G) → (¬p167 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1841 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p167 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1842 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p200 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1843 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p56 G) → (p167 G) → (¬p169 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1844 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p169 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1845 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p56 G) → (p201 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

end Green28R16.Case05x05K17

