import Case04x09K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K17

theorem h1418 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p45 G) → (p300 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1419 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p45 G) → (p291 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1420 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p45 G) → (p300 G) → (¬p302 G) → (p291 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1430 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p46 G) → (p306 G) → (¬p308 G) → (p289 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1433 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p46 G) → (p308 G) → (¬p310 G) → (p291 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1436 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p46 G) → (p310 G) → (¬p312 G) → (p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1442 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p47 G) → (p296 G) → (¬p298 G) → (p295 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1443 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p47 G) → (p298 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1444 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p47 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1445 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p47 G) → (p298 G) → (¬p300 G) → (p297 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1446 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p47 G) → (p300 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1447 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p47 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1448 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p47 G) → (p300 G) → (¬p302 G) → (p299 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1450 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p47 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1451 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p47 G) → (p302 G) → (¬p304 G) → (p301 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1459 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p48 G) → (p306 G) → (¬p308 G) → (p297 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1462 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p48 G) → (p308 G) → (¬p310 G) → (p299 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1465 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p48 G) → (p310 G) → (¬p312 G) → (p301 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1468 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p48 G) → (p312 G) → (¬p314 G) → (p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1473 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p49 G) → (p306 G) → (¬p308 G) → (p305 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1476 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p49 G) → (p308 G) → (¬p310 G) → (p307 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1479 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p49 G) → (p310 G) → (¬p312 G) → (p309 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1482 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p49 G) → (p312 G) → (¬p314 G) → (p311 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1485 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p49 G) → (p314 G) → (p313 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1486 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p50 G) → (¬p233 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1487 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p50 G) → (p233 G) → (¬p236 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1489 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p50 G) → (p320 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1492 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p50 G) → (p321 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1501 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p51 G) → (¬p246 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1502 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p51 G) → (p246 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1503 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p51 G) → (p320 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1504 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p51 G) → (p246 G) → (¬p248 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1505 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p51 G) → (p248 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1506 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p51 G) → (p321 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1512 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p51 G) → (p323 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1517 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p52 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1518 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p52 G) → (¬p256 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1519 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p52 G) → (p256 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1520 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p52 G) → (p321 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1521 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p52 G) → (p256 G) → (¬p258 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1522 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p52 G) → (p258 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1525 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p52 G) → (p260 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1532 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p53 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1533 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p53 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1534 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p53 G) → (¬p266 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1535 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p53 G) → (p266 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1536 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p53 G) → (p322 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1537 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p53 G) → (p266 G) → (¬p268 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1541 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p53 G) → (p270 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1547 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p54 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1548 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p54 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1550 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p54 G) → (p276 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1552 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p54 G) → (p276 G) → (¬p278 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1553 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p54 G) → (p278 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1556 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p54 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1560 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p55 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1561 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p55 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1562 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p55 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1564 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p55 G) → (p286 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1567 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p55 G) → (p288 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1568 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p55 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1575 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p56 G) → (¬p324 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1578 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p56 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1593 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p58 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1594 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p58 G) → (p246 G) → (¬p248 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1596 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p58 G) → (p325 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1597 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p58 G) → (p248 G) → (¬p250 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1598 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p58 G) → (p250 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1599 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p58 G) → (p326 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1608 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p59 G) → (¬p256 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1609 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p59 G) → (p256 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1610 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p59 G) → (p325 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1611 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p59 G) → (p256 G) → (¬p258 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1612 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p59 G) → (p258 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1613 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p59 G) → (p326 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1614 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p59 G) → (p258 G) → (¬p260 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1615 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p59 G) → (p260 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1616 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p59 G) → (p327 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1617 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p59 G) → (p260 G) → (¬p262 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1619 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p59 G) → (p328 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1624 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p60 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1625 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p60 G) → (¬p266 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1626 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p60 G) → (p266 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1627 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p60 G) → (p326 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1628 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p60 G) → (p266 G) → (¬p268 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1629 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p60 G) → (p268 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1630 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p60 G) → (p327 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1631 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p60 G) → (p268 G) → (¬p270 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1632 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p60 G) → (p270 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1633 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p60 G) → (p328 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1639 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p61 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1640 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p61 G) → (¬p326 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1641 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p61 G) → (¬p276 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1642 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p61 G) → (p276 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1643 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p61 G) → (p327 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1644 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p61 G) → (p276 G) → (¬p278 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1645 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p61 G) → (p278 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1647 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p61 G) → (p278 G) → (¬p280 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1648 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p61 G) → (p280 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1654 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p62 G) → (¬p326 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1655 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p62 G) → (¬p327 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1657 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p62 G) → (p286 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1660 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p62 G) → (p288 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1663 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p62 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1667 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p63 G) → (¬p326 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=7) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1668 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p63 G) → (¬p327 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1669 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p63 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1671 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p63 G) → (p296 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1674 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p63 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1675 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p63 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1689 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p65 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1690 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p65 G) → (p256 G) → (¬p258 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1692 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p65 G) → (p330 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1693 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p65 G) → (p258 G) → (¬p260 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p65 G) → (p331 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1696 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p65 G) → (p260 G) → (¬p262 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1698 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p65 G) → (p332 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1701 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p65 G) → (p333 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1703 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p65 G) → (p334 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1705 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p66 G) → (p266 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1706 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p66 G) → (p330 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1707 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p66 G) → (p266 G) → (¬p268 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1708 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p66 G) → (p268 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1709 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p66 G) → (p331 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1710 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p66 G) → (p268 G) → (¬p270 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1711 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p66 G) → (p270 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1712 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p66 G) → (p332 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1713 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p66 G) → (p270 G) → (¬p272 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1720 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p67 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1721 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p67 G) → (¬p276 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1722 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p67 G) → (p276 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1723 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p67 G) → (p331 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1724 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p67 G) → (p276 G) → (¬p278 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1725 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p67 G) → (p278 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1726 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p67 G) → (p332 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1727 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p67 G) → (p278 G) → (¬p280 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1728 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p67 G) → (p280 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1729 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p67 G) → (p333 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1730 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p67 G) → (p280 G) → (¬p282 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1736 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p68 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1737 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p68 G) → (¬p286 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1738 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p68 G) → (p286 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1740 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p68 G) → (p286 G) → (¬p288 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1741 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p68 G) → (p288 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1742 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p68 G) → (p333 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1744 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p68 G) → (p290 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1751 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p69 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1752 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p69 G) → (¬p296 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1753 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p69 G) → (p296 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1755 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p69 G) → (p296 G) → (¬p298 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1756 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p69 G) → (p298 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1759 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p69 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1769 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p70 G) → (p306 G) → (¬p308 G) → (p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1774 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p71 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1777 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p71 G) → (p335 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1780 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p71 G) → (p336 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1781 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p71 G) → (p270 G) → (¬p272 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1783 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p71 G) → (p337 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1789 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p72 G) → (¬p276 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1791 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p72 G) → (p335 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1792 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p72 G) → (p276 G) → (¬p278 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1793 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p72 G) → (p278 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1794 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p72 G) → (p336 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1795 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p72 G) → (p278 G) → (¬p280 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1796 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p72 G) → (p280 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1797 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p72 G) → (p337 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1798 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p72 G) → (p280 G) → (¬p282 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1806 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p73 G) → (¬p286 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1807 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p73 G) → (p286 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1809 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p73 G) → (p286 G) → (¬p288 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1811 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p73 G) → (p337 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1812 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p73 G) → (p288 G) → (¬p290 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1814 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p73 G) → (p338 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1823 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p74 G) → (p296 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1825 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p74 G) → (p296 G) → (¬p298 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1826 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p74 G) → (p298 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1828 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p74 G) → (p298 G) → (¬p300 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p74 G) → (p300 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1840 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p75 G) → (p306 G) → (¬p308 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1843 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p75 G) → (p308 G) → (¬p310 G) → (p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1847 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p76 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1848 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p76 G) → (p276 G) → (¬p278 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1850 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p76 G) → (p340 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1851 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p76 G) → (p278 G) → (¬p280 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1853 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p76 G) → (p341 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1854 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p76 G) → (p280 G) → (¬p282 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1856 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p76 G) → (p342 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1865 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p77 G) → (p286 G) → (¬p288 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1866 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p77 G) → (p288 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1867 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p77 G) → (p341 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1868 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p77 G) → (p288 G) → (¬p290 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1869 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p77 G) → (p290 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1870 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p77 G) → (p342 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1871 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p77 G) → (p290 G) → (¬p292 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1873 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p77 G) → (p343 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1882 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p78 G) → (p296 G) → (¬p298 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1885 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p78 G) → (p298 G) → (¬p300 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1888 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p78 G) → (p300 G) → (¬p302 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1898 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p79 G) → (p306 G) → (¬p308 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1901 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p79 G) → (p308 G) → (¬p310 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1904 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p79 G) → (p310 G) → (¬p312 G) → (p344 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1910 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p80 G) → (p345 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1913 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p80 G) → (p346 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1914 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p80 G) → (p290 G) → (¬p292 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1916 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p80 G) → (p347 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1919 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p80 G) → (p348 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1925 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p81 G) → (p296 G) → (¬p298 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1927 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p81 G) → (p346 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1928 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p81 G) → (p298 G) → (¬p300 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1931 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p81 G) → (p300 G) → (¬p302 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p81 G) → (p348 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1934 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p81 G) → (p302 G) → (¬p304 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1942 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p82 G) → (p306 G) → (¬p308 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1945 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p82 G) → (p308 G) → (¬p310 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1948 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p82 G) → (p310 G) → (¬p312 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1951 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p82 G) → (p312 G) → (¬p314 G) → (p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1956 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p83 G) → (p350 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1959 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p83 G) → (p351 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1960 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p83 G) → (p300 G) → (¬p302 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1962 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p83 G) → (p352 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1963 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p83 G) → (p302 G) → (¬p304 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1965 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p83 G) → (p353 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1971 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p84 G) → (p306 G) → (¬p308 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1977 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p84 G) → (p310 G) → (¬p312 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1980 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p84 G) → (p312 G) → (¬p314 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1983 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p84 G) → (p314 G) → (p354 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1985 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p85 G) → (p306 G) → (¬p308 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v3

theorem h1994 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p85 G) → (p312 G) → (¬p314 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1997 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p85 G) → (p314 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2001 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p86 G) → (p236 G) → (¬p239 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2014 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p87 G) → (p246 G) → (¬p248 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2017 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p87 G) → (p248 G) → (¬p250 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2020 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p87 G) → (p250 G) → (¬p252 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2028 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p88 G) → (¬p256 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2031 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p88 G) → (p256 G) → (¬p258 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2034 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p88 G) → (p258 G) → (¬p260 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2037 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p88 G) → (p260 G) → (¬p262 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2045 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p89 G) → (¬p266 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2048 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p89 G) → (p266 G) → (¬p268 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p89 G) → (p268 G) → (¬p270 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x09K17

