import Case03x09K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x09K17

theorem h1436 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p156 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1437 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p237 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1439 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p158 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1440 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p238 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1441 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p58 G) → (p158 G) → (¬p160 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1443 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p58 G) → (p239 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1448 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1449 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p59 G) → (¬p164 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1450 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p164 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1451 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p236 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1452 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p59 G) → (p164 G) → (¬p166 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1453 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p166 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1454 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p237 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1455 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p59 G) → (p166 G) → (¬p168 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1456 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p168 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1457 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p238 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1458 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p59 G) → (p168 G) → (¬p170 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1459 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p170 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1460 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p239 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1462 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p172 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1463 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p59 G) → (p240 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1467 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1469 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (p176 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1470 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (p237 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1471 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p60 G) → (p176 G) → (¬p178 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1472 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (p178 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1473 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (p238 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1474 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p60 G) → (p178 G) → (¬p180 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1475 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (p180 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1476 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (p239 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1477 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p60 G) → (p180 G) → (¬p182 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1478 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p60 G) → (p182 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1484 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1485 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1487 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (p188 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1488 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (p238 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1489 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p61 G) → (p188 G) → (¬p190 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1490 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (p190 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1491 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (p239 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1492 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p61 G) → (p190 G) → (¬p192 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1493 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (p192 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1496 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p61 G) → (p194 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1504 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p62 G) → (p200 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1506 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p62 G) → (p200 G) → (¬p202 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1507 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p62 G) → (p202 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1510 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p62 G) → (p204 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1522 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p63 G) → (p212 G) → (¬p214 G) → (p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1528 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p64 G) → (¬p152 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1531 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p64 G) → (p241 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1534 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p64 G) → (p242 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1537 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p64 G) → (p243 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1540 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p64 G) → (p244 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1543 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p64 G) → (p245 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1545 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p64 G) → (p246 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1548 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p65 G) → (p241 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1551 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p65 G) → (p242 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1552 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p65 G) → (p166 G) → (¬p168 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p65 G) → (p243 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1557 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p65 G) → (p244 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1560 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p65 G) → (p245 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1563 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p65 G) → (p246 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1567 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p176 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1568 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p242 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1569 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p66 G) → (p176 G) → (¬p178 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1570 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p178 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1571 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p243 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1572 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p66 G) → (p178 G) → (¬p180 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1573 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p180 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1574 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p244 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1575 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p66 G) → (p180 G) → (¬p182 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1576 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p182 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1577 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p245 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1578 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p66 G) → (p182 G) → (¬p184 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1580 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p66 G) → (p246 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1584 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1586 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p188 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1587 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p243 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1588 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p67 G) → (p188 G) → (¬p190 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1589 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p190 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1590 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p244 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1591 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p67 G) → (p190 G) → (¬p192 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1592 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p192 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1593 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p245 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p67 G) → (p192 G) → (¬p194 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1595 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p194 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1596 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p67 G) → (p246 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1602 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p68 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1604 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p68 G) → (p200 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1606 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p68 G) → (p200 G) → (¬p202 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1607 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p68 G) → (p202 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1608 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p68 G) → (p245 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1609 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p68 G) → (p202 G) → (¬p204 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1610 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p68 G) → (p204 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1611 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p68 G) → (p246 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1613 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p68 G) → (p206 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1623 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p69 G) → (p212 G) → (¬p214 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1626 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p69 G) → (p214 G) → (¬p216 G) → (p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1631 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p70 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1634 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p70 G) → (p247 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1637 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p70 G) → (p248 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1640 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p70 G) → (p249 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1643 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p70 G) → (p250 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1646 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p70 G) → (p251 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1648 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p70 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1651 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p247 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1654 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p248 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1656 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p180 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1657 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p249 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1659 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p182 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1660 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p250 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1662 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p184 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1663 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p251 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1666 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p71 G) → (p252 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1671 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p248 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1672 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p72 G) → (p188 G) → (¬p190 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1673 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p190 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1674 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p249 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1675 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p72 G) → (p190 G) → (¬p192 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1676 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p192 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1677 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p250 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1678 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p72 G) → (p192 G) → (¬p194 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1679 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p194 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1680 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p251 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1681 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p72 G) → (p194 G) → (¬p196 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1682 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p196 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1683 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p72 G) → (p252 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1684 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p72 G) → (p196 G) → (¬p198 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1692 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p73 G) → (p202 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1693 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p73 G) → (p250 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1694 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p73 G) → (p202 G) → (¬p204 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p73 G) → (p204 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1696 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p73 G) → (p251 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p73 G) → (p204 G) → (¬p206 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1698 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p73 G) → (p206 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1699 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p73 G) → (p252 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1700 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p73 G) → (p206 G) → (¬p208 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1701 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p73 G) → (p208 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1712 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p74 G) → (p214 G) → (¬p216 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1715 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p74 G) → (p216 G) → (¬p218 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1719 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p75 G) → (¬p176 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1722 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p75 G) → (p253 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1725 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p75 G) → (p254 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1728 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p75 G) → (p255 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1731 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p75 G) → (p256 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1734 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p75 G) → (p257 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1736 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p75 G) → (p258 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1739 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p253 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1740 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p76 G) → (p188 G) → (¬p190 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1742 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p254 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1743 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p76 G) → (p190 G) → (¬p192 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1744 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p192 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1745 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p255 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1746 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p76 G) → (p192 G) → (¬p194 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1747 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p194 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1748 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p256 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1750 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p196 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1751 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p257 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1752 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p76 G) → (p196 G) → (¬p198 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1754 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p76 G) → (p258 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1761 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p202 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1762 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p255 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p77 G) → (p202 G) → (¬p204 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1764 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p204 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1765 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p256 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1766 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p77 G) → (p204 G) → (¬p206 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1767 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p206 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p257 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1769 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p77 G) → (p206 G) → (¬p208 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p208 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p77 G) → (p258 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1772 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p77 G) → (p208 G) → (¬p210 G) → (p258 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1785 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p78 G) → (p216 G) → (¬p218 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1788 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p78 G) → (p218 G) → (¬p220 G) → (p258 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1791 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p79 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1794 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p79 G) → (p259 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1797 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p79 G) → (p260 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1800 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p79 G) → (p261 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1803 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p79 G) → (p262 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1806 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p79 G) → (p263 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1808 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p79 G) → (p264 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1814 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p80 G) → (p260 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p80 G) → (p261 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1819 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p80 G) → (p206 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1820 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p80 G) → (p262 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1821 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p80 G) → (p206 G) → (¬p208 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1822 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p80 G) → (p208 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1823 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p80 G) → (p263 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1824 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p80 G) → (p208 G) → (¬p210 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1826 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p80 G) → (p264 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1841 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p81 G) → (p218 G) → (¬p220 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1844 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p81 G) → (p220 G) → (¬p222 G) → (p264 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1849 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p82 G) → (p265 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1852 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p82 G) → (p266 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1855 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p82 G) → (p267 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1858 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p82 G) → (p268 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1861 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p82 G) → (p269 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1863 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p82 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1879 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p83 G) → (p220 G) → (¬p222 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1882 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p83 G) → (p222 G) → (p270 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1901 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p85 G) → (¬p139 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1904 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p85 G) → (p139 G) → (¬p141 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1907 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p85 G) → (p141 G) → (¬p143 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1910 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p85 G) → (p143 G) → (¬p145 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1913 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p85 G) → (p145 G) → (¬p147 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1916 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p85 G) → (p147 G) → (¬p149 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1921 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p86 G) → (¬p151 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1924 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p86 G) → (p151 G) → (¬p153 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1927 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p86 G) → (p153 G) → (¬p155 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1930 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p86 G) → (p155 G) → (¬p157 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p86 G) → (p157 G) → (¬p159 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1940 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p87 G) → (¬p163 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1943 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p87 G) → (p163 G) → (¬p165 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1946 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p87 G) → (p165 G) → (¬p167 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1949 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p87 G) → (p167 G) → (¬p169 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1958 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p88 G) → (¬p175 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1961 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p88 G) → (p175 G) → (¬p177 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1964 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p88 G) → (p177 G) → (¬p179 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1967 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p88 G) → (p179 G) → (¬p181 G) → (p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1978 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p89 G) → (p187 G) → (¬p189 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1991 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p90 G) → (¬p199 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2029 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p93 G) → (p151 G) → (¬p153 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2032 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p93 G) → (p153 G) → (¬p155 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2035 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p93 G) → (p155 G) → (¬p157 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2037 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p93 G) → (p238 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2038 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p93 G) → (p157 G) → (¬p159 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2040 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p93 G) → (p239 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2041 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p93 G) → (p159 G) → (¬p161 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2046 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p94 G) → (¬p163 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2049 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p94 G) → (p163 G) → (¬p165 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2052 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p94 G) → (p165 G) → (¬p167 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2055 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p94 G) → (p167 G) → (¬p169 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2058 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p94 G) → (p169 G) → (¬p171 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2068 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p95 G) → (p175 G) → (¬p177 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2071 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p95 G) → (p177 G) → (¬p179 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2072 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p95 G) → (p179 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2074 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p95 G) → (p179 G) → (¬p181 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2075 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p95 G) → (p181 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2081 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2082 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2084 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p96 G) → (p187 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case03x09K17

