import Case06x06K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h1410 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p30 G) → (p271 G) → (¬p273 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1411 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p30 G) → (p273 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1412 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p30 G) → (p313 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1413 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p30 G) → (p273 G) → (¬p275 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1421 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1422 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1423 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p31 G) → (¬p281 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1424 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (p281 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1425 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (p312 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1426 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p31 G) → (p281 G) → (¬p283 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1427 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (p283 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1428 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (p313 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1429 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p31 G) → (p283 G) → (¬p285 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1430 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (p285 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1432 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p31 G) → (p285 G) → (¬p287 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1433 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p31 G) → (p287 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1441 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p32 G) → (¬p293 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1444 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p32 G) → (p293 G) → (¬p295 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1447 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p32 G) → (p295 G) → (¬p297 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1450 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p32 G) → (p297 G) → (¬p299 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1454 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1455 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p33 G) → (p257 G) → (¬p259 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1456 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (p259 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1457 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (p316 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1458 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p33 G) → (p259 G) → (¬p261 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1459 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (p261 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1460 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (p317 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1463 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (p318 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1466 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (p319 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1469 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p33 G) → (p320 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1472 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p34 G) → (¬p269 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1473 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p269 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1474 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p316 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1475 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p34 G) → (p269 G) → (¬p271 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1476 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p271 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1477 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p317 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1478 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p34 G) → (p271 G) → (¬p273 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1479 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p273 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1480 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p318 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1481 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p34 G) → (p273 G) → (¬p275 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1482 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p275 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1483 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p319 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1484 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p34 G) → (p275 G) → (¬p277 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1486 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p34 G) → (p320 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (¬p316 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1492 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p35 G) → (¬p281 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1493 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p281 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1494 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p317 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p35 G) → (p281 G) → (¬p283 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1496 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p283 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1497 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p318 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1498 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p35 G) → (p283 G) → (¬p285 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1499 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p285 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1500 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p319 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1501 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p35 G) → (p285 G) → (¬p287 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1502 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p287 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1503 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p35 G) → (p320 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1504 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p35 G) → (p287 G) → (¬p289 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1511 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p36 G) → (¬p293 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1514 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p36 G) → (p293 G) → (¬p295 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p36 G) → (p295 G) → (¬p297 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1520 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p36 G) → (p297 G) → (¬p299 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1523 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p36 G) → (p299 G) → (¬p301 G) → (p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1526 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1527 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p37 G) → (p269 G) → (¬p271 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1528 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p271 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1529 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p322 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1530 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p37 G) → (p271 G) → (¬p273 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1531 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p273 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1532 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p323 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1533 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p37 G) → (p273 G) → (¬p275 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1534 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p275 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1535 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p324 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1536 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p37 G) → (p275 G) → (¬p277 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1537 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p277 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1538 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p325 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1541 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p326 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1543 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p37 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1544 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p38 G) → (¬p281 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1545 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p281 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1546 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p322 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1547 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p38 G) → (p281 G) → (¬p283 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1548 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p283 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1549 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p323 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1550 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p38 G) → (p283 G) → (¬p285 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1551 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p285 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1552 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p324 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1553 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p38 G) → (p285 G) → (¬p287 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p287 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1555 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p325 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1556 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p38 G) → (p287 G) → (¬p289 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1558 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p38 G) → (p326 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1559 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p38 G) → (p289 G) → (¬p291 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1564 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p39 G) → (¬p293 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1567 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p39 G) → (p293 G) → (¬p295 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1570 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p39 G) → (p295 G) → (¬p297 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1573 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p39 G) → (p297 G) → (¬p299 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1576 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p39 G) → (p299 G) → (¬p301 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1579 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p39 G) → (p301 G) → (¬p303 G) → (p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1581 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1582 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p40 G) → (p281 G) → (¬p283 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1583 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p283 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1584 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p328 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1585 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p40 G) → (p283 G) → (¬p285 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1586 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p285 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1587 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p329 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1588 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p40 G) → (p285 G) → (¬p287 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1589 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p287 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1590 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p330 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1591 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p40 G) → (p287 G) → (¬p289 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1592 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p289 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1593 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p331 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p40 G) → (p289 G) → (¬p291 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1595 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p291 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1596 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p332 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1598 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p40 G) → (p333 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1599 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p41 G) → (¬p293 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1602 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p41 G) → (p293 G) → (¬p295 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1605 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p41 G) → (p295 G) → (¬p297 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1608 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p41 G) → (p297 G) → (¬p299 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1611 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p41 G) → (p299 G) → (¬p301 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1614 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p41 G) → (p301 G) → (¬p303 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1617 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p41 G) → (p303 G) → (p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1619 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p42 G) → (p293 G) → (¬p295 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1622 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p42 G) → (p295 G) → (¬p297 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1625 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p42 G) → (p297 G) → (¬p299 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1628 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p42 G) → (p299 G) → (¬p301 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1631 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p42 G) → (p301 G) → (¬p303 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1634 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p42 G) → (p303 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1636 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p43 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1637 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p43 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1638 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p43 G) → (p244 G) → (¬p247 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1640 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p43 G) → (p346 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1643 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p43 G) → (p347 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1649 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p43 G) → (p349 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1651 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p43 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1653 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1654 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p44 G) → (p257 G) → (¬p259 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1655 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (p259 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1656 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (p346 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1657 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p44 G) → (p259 G) → (¬p261 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1658 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (p261 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1659 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (p347 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1660 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p44 G) → (p261 G) → (¬p263 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1662 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (p348 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1665 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (p349 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1666 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p44 G) → (p265 G) → (¬p267 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1668 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p44 G) → (p350 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1671 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p45 G) → (¬p269 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1672 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p269 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1673 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p346 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1674 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p45 G) → (p269 G) → (¬p271 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1675 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p271 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1676 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p347 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1677 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p45 G) → (p271 G) → (¬p273 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1678 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p273 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1679 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p348 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1680 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p45 G) → (p273 G) → (¬p275 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1681 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p275 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1682 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p349 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p45 G) → (p275 G) → (¬p277 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1684 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p277 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1685 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p350 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1688 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p45 G) → (p351 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1690 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1691 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p46 G) → (¬p281 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1692 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p281 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1693 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p347 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1694 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p46 G) → (p281 G) → (¬p283 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p283 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1696 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p348 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p46 G) → (p283 G) → (¬p285 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1698 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p285 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1700 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p46 G) → (p285 G) → (¬p287 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1701 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p287 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1702 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p350 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1703 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p46 G) → (p287 G) → (¬p289 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p289 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1707 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p46 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1710 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p47 G) → (¬p293 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1713 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p47 G) → (p293 G) → (¬p295 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1716 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p47 G) → (p295 G) → (¬p297 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1719 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p47 G) → (p297 G) → (¬p299 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1725 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p48 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1726 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p48 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1727 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p48 G) → (p259 G) → (¬p261 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1729 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p48 G) → (p352 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1730 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p48 G) → (p261 G) → (¬p263 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1732 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p48 G) → (p353 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1735 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p48 G) → (p354 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1738 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p48 G) → (p355 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1740 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p48 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1742 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1743 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p49 G) → (p269 G) → (¬p271 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1744 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (p271 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1745 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (p352 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1746 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p49 G) → (p271 G) → (¬p273 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1747 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (p273 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1748 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (p353 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1749 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p49 G) → (p273 G) → (¬p275 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (p275 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1751 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (p354 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1752 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p49 G) → (p275 G) → (¬p277 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1754 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p49 G) → (p355 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1755 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p49 G) → (p277 G) → (¬p279 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1760 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p50 G) → (¬p281 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1761 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p281 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1762 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p352 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p50 G) → (p281 G) → (¬p283 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1764 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p283 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1765 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p353 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1766 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p50 G) → (p283 G) → (¬p285 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1767 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p285 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p354 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1769 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p50 G) → (p285 G) → (¬p287 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p287 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p355 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1772 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p50 G) → (p287 G) → (¬p289 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1774 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p50 G) → (p356 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1775 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p50 G) → (p289 G) → (¬p291 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1780 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p51 G) → (¬p293 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1783 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p51 G) → (p293 G) → (¬p295 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1786 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p51 G) → (p295 G) → (¬p297 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1789 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p51 G) → (p297 G) → (¬p299 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1792 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p51 G) → (p299 G) → (¬p301 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1795 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p51 G) → (p301 G) → (¬p303 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1797 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1798 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1799 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p52 G) → (p271 G) → (¬p273 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1801 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (p358 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1802 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p52 G) → (p273 G) → (¬p275 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1804 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (p359 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1805 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p52 G) → (p275 G) → (¬p277 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1807 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (p360 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1808 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p52 G) → (p277 G) → (¬p279 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1810 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (p361 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1812 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (p362 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1813 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p52 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1814 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p53 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1815 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p53 G) → (p281 G) → (¬p283 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

end Green28R16.Case06x06K17

