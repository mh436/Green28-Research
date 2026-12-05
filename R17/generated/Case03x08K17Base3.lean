import Case03x08K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x08K17

theorem h1412 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p166 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1413 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p220 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1414 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p50 G) → (p166 G) → (¬p168 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1415 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p168 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1416 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p221 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1418 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1422 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1424 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (p174 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1426 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p51 G) → (p174 G) → (¬p176 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1427 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (p176 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1430 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (p178 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1432 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p51 G) → (p178 G) → (¬p180 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1433 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (p180 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1434 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (p221 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1436 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1437 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p51 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1452 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p52 G) → (p192 G) → (¬p194 G) → (p221 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1457 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p53 G) → (¬p132 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1460 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p53 G) → (p222 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1463 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p53 G) → (p223 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1466 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p53 G) → (p224 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1469 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p53 G) → (p225 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1472 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p53 G) → (p226 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1477 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p53 G) → (p228 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1479 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p146 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1480 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p222 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1482 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p148 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1483 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p223 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1485 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p150 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1486 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p224 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1488 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p152 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1489 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p225 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p154 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1492 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p226 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1493 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p54 G) → (p154 G) → (¬p156 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1494 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p156 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1495 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p227 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1498 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p54 G) → (p228 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1502 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p160 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1503 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p223 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1504 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p55 G) → (p160 G) → (¬p162 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1505 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p162 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1506 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p224 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1508 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p164 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1509 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p225 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1510 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p55 G) → (p164 G) → (¬p166 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1511 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p166 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1512 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p226 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1513 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p55 G) → (p166 G) → (¬p168 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1514 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p168 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1515 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p227 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1517 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p170 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1518 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p55 G) → (p228 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1522 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1524 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p174 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1527 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p176 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1528 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p225 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1530 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p178 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1531 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p226 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1532 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p56 G) → (p178 G) → (¬p180 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1533 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p180 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1534 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p227 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1535 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p56 G) → (p180 G) → (¬p182 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1536 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p182 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1537 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p228 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1539 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p56 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1553 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p57 G) → (p192 G) → (¬p194 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1556 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p57 G) → (p194 G) → (¬p196 G) → (p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1560 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (¬p146 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1563 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (p229 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1564 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p58 G) → (p148 G) → (¬p150 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1566 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (p230 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1569 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (p231 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1572 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (p232 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1575 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (p233 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1578 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (p234 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1580 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p58 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1583 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p229 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1586 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p230 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1588 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p164 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1589 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p231 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1591 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p166 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1592 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p232 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p168 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1595 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p233 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1597 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p170 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1598 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p234 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1601 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p59 G) → (p235 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1606 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p230 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1608 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p176 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1609 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p231 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1611 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p178 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1612 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p232 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1613 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p60 G) → (p178 G) → (¬p180 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1614 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p180 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1615 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p233 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1616 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p60 G) → (p180 G) → (¬p182 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1617 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p182 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1618 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p234 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1619 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p60 G) → (p182 G) → (¬p184 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1620 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p184 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1621 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p235 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1623 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p60 G) → (p186 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1638 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p61 G) → (p194 G) → (¬p196 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1641 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p61 G) → (p196 G) → (¬p198 G) → (p235 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1644 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1647 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (p236 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1650 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (p237 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1653 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (p238 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1656 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (p239 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1659 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (p240 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1662 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (p241 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1664 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p62 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1670 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p237 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1672 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p178 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1673 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p238 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1675 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p180 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1676 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p239 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1677 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p63 G) → (p180 G) → (¬p182 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1678 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p182 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1679 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p240 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1681 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p184 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1682 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p241 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p63 G) → (p184 G) → (¬p186 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1684 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p186 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h1685 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p63 G) → (p242 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1694 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p64 G) → (p190 G) → (¬p192 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1697 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p64 G) → (p192 G) → (¬p194 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1700 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p64 G) → (p194 G) → (¬p196 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1703 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p64 G) → (p196 G) → (¬p198 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1706 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p64 G) → (p198 G) → (¬p200 G) → (p242 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1711 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p65 G) → (p243 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1717 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p65 G) → (p245 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1720 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p65 G) → (p246 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1723 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p65 G) → (p247 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1726 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p65 G) → (p248 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1728 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p65 G) → (p249 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1747 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p66 G) → (p198 G) → (¬p200 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p66 G) → (p200 G) → (p249 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1770 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p67 G) → (p200 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1772 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p68 G) → (¬p117 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1775 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p68 G) → (p117 G) → (¬p119 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1778 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p68 G) → (p119 G) → (¬p121 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1798 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p69 G) → (p131 G) → (¬p133 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1801 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p69 G) → (p133 G) → (¬p135 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1807 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p69 G) → (p137 G) → (¬p139 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1817 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p70 G) → (¬p145 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1820 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p70 G) → (p145 G) → (¬p147 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1823 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p70 G) → (p147 G) → (¬p149 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p70 G) → (p151 G) → (¬p153 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1861 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p72 G) → (p173 G) → (¬p175 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1880 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p73 G) → (p187 G) → (¬p189 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1905 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p75 G) → (¬p131 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1906 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p131 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1907 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p215 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1908 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p75 G) → (p131 G) → (¬p133 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1909 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p133 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1910 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p216 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1911 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p75 G) → (p133 G) → (¬p135 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1912 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p135 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1913 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p217 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1914 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p75 G) → (p135 G) → (¬p137 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1915 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p137 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1916 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p218 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1917 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p75 G) → (p137 G) → (¬p139 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1918 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p139 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1919 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p219 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1920 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p75 G) → (p139 G) → (¬p141 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1921 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p141 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1922 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p220 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1923 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p75 G) → (p141 G) → (¬p143 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1925 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p75 G) → (p221 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1927 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (¬p215 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1929 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p145 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1930 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p216 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1931 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p76 G) → (p145 G) → (¬p147 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1932 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p147 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1933 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p217 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1934 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p76 G) → (p147 G) → (¬p149 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1935 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p149 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1936 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p218 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1937 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p76 G) → (p149 G) → (¬p151 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1938 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p151 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1939 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p219 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1940 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p76 G) → (p151 G) → (¬p153 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1941 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p153 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1942 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p220 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1943 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p76 G) → (p153 G) → (¬p155 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1944 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p155 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1945 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p221 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1946 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p76 G) → (p155 G) → (¬p157 G) → (p221 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1947 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p76 G) → (p157 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1948 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (¬p215 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1949 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1951 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p159 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1952 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p217 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1953 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p77 G) → (p159 G) → (¬p161 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1954 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p161 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1955 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p218 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1956 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p77 G) → (p161 G) → (¬p163 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1957 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p163 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1958 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p219 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1959 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p77 G) → (p163 G) → (¬p165 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1960 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p165 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1961 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p220 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1962 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p77 G) → (p165 G) → (¬p167 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1963 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p167 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1964 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p221 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1966 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p77 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1970 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p78 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1972 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p78 G) → (p173 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1973 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p78 G) → (p218 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1975 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p78 G) → (p175 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1978 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p78 G) → (p177 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1981 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p78 G) → (p179 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1984 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p78 G) → (p181 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1989 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p79 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1990 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p79 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1992 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p79 G) → (p187 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1995 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p79 G) → (p189 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1998 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p79 G) → (p191 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2001 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p79 G) → (p193 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2002 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p79 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2008 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p80 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2009 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p80 G) → (¬p219 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2014 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p80 G) → (p202 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2017 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p80 G) → (p203 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2018 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p80 G) → (p204 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2019 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p80 G) → (p205 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2022 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (¬p145 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2024 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p222 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2025 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (p145 G) → (¬p147 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2026 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p147 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2028 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (p147 G) → (¬p149 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2029 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p149 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2030 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p224 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2031 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (p149 G) → (¬p151 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2032 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p151 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2033 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p225 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2034 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (p151 G) → (¬p153 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case03x08K17

