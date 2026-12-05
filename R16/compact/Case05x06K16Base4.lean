import Case05x06K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h1407 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p44 G) → (p270 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1408 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p44 G) → (p193 G) → (¬p195 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1409 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p44 G) → (p195 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1410 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p44 G) → (p271 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1411 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p44 G) → (p195 G) → (¬p197 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1412 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p44 G) → (p197 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1413 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p44 G) → (p272 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1414 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p44 G) → (p197 G) → (¬p199 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1416 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p44 G) → (p273 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1417 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p44 G) → (p199 G) → (¬p201 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1424 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p45 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1425 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p45 G) → (¬p205 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1428 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p45 G) → (p205 G) → (¬p207 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1431 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p45 G) → (p207 G) → (¬p209 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1434 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p45 G) → (p209 G) → (¬p211 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1444 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p46 G) → (¬p217 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1447 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p46 G) → (p217 G) → (¬p219 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1450 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p46 G) → (p219 G) → (¬p221 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1453 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p46 G) → (p221 G) → (¬p223 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1459 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1460 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1461 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p47 G) → (p183 G) → (¬p185 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1463 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (p276 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1465 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (p187 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1466 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (p277 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1469 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (p278 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1472 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (p279 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1474 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p47 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1476 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1477 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p48 G) → (p193 G) → (¬p195 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1478 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p195 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1479 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p276 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1480 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p48 G) → (p195 G) → (¬p197 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1481 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p197 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1482 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p277 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1483 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p48 G) → (p197 G) → (¬p199 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1484 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p199 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1485 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p278 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1486 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p48 G) → (p199 G) → (¬p201 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1487 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p201 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1488 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p279 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p48 G) → (p280 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1494 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p49 G) → (¬p205 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1495 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p205 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1496 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p276 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1497 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p49 G) → (p205 G) → (¬p207 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1498 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p207 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1499 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p277 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1500 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p49 G) → (p207 G) → (¬p209 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1501 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p209 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1502 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p278 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1503 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p49 G) → (p209 G) → (¬p211 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1504 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p211 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1505 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p279 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1506 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p49 G) → (p211 G) → (¬p213 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1507 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p213 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1508 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p280 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1509 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p49 G) → (p213 G) → (¬p215 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1510 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p215 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1511 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p49 G) → (p281 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1514 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p50 G) → (¬p217 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1517 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p50 G) → (p217 G) → (¬p219 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1520 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p50 G) → (p219 G) → (¬p221 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1523 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p50 G) → (p221 G) → (¬p223 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1526 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p50 G) → (p223 G) → (¬p225 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1529 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p50 G) → (p225 G) → (¬p227 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1531 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1532 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1535 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (p282 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1538 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (p283 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1539 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p51 G) → (p199 G) → (¬p201 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1541 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (p284 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1542 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p51 G) → (p201 G) → (¬p203 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1544 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (p285 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1546 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1547 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p51 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1548 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p52 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1549 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p52 G) → (p205 G) → (¬p207 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1550 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p52 G) → (p207 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1551 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p52 G) → (p282 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1552 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p52 G) → (p207 G) → (¬p209 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p52 G) → (p283 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1555 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p52 G) → (p209 G) → (¬p211 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1557 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p52 G) → (p284 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1558 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p52 G) → (p211 G) → (¬p213 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1560 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p52 G) → (p285 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1561 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p52 G) → (p213 G) → (¬p215 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1563 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p52 G) → (p286 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1566 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p53 G) → (¬p217 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1572 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p53 G) → (p219 G) → (¬p221 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1575 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p53 G) → (p221 G) → (¬p223 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1578 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p53 G) → (p223 G) → (¬p225 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1581 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p53 G) → (p225 G) → (¬p227 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1584 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p53 G) → (p227 G) → (p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1585 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1586 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1589 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (p288 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1590 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p54 G) → (p209 G) → (¬p211 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1592 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (p289 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1595 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (p290 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1596 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p54 G) → (p213 G) → (¬p215 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1598 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (p291 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1600 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1601 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p54 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1609 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p55 G) → (p221 G) → (¬p223 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1612 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p55 G) → (p223 G) → (¬p225 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1615 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p55 G) → (p225 G) → (¬p227 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1618 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p55 G) → (p227 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1625 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p56 G) → (p221 G) → (¬p223 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1628 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p56 G) → (p223 G) → (¬p225 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1631 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p56 G) → (p225 G) → (¬p227 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1634 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p56 G) → (p227 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1655 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p58 G) → (p183 G) → (¬p185 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1658 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p58 G) → (p185 G) → (¬p187 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1671 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p59 G) → (p193 G) → (¬p195 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1674 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p59 G) → (p195 G) → (¬p197 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1677 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p59 G) → (p197 G) → (¬p199 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1688 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p60 G) → (¬p205 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1691 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p60 G) → (p205 G) → (¬p207 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1694 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p60 G) → (p207 G) → (¬p209 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1697 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p60 G) → (p209 G) → (¬p211 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1700 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p60 G) → (p211 G) → (¬p213 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1703 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p60 G) → (p213 G) → (¬p215 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1708 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p61 G) → (¬p217 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1711 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p61 G) → (p217 G) → (¬p219 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1714 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p61 G) → (p219 G) → (¬p221 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1717 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p61 G) → (p221 G) → (¬p223 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1720 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p61 G) → (p223 G) → (¬p225 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1723 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p61 G) → (p225 G) → (¬p227 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1725 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1726 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1727 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1730 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (p312 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1733 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (p313 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1736 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (p314 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1738 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1739 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1740 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p62 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1741 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1742 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1745 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (p312 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1746 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p63 G) → (p197 G) → (¬p199 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1748 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (p313 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1749 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p63 G) → (p199 G) → (¬p201 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1751 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (p314 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1752 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p63 G) → (p201 G) → (¬p203 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1754 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (p315 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1756 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1757 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p63 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1758 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1761 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p312 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1762 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p64 G) → (p207 G) → (¬p209 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1763 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p209 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1764 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p313 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1765 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p64 G) → (p209 G) → (¬p211 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1766 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p211 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1767 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p314 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1768 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p64 G) → (p211 G) → (¬p213 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1769 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p213 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1770 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p315 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1771 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p64 G) → (p213 G) → (¬p215 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1773 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p316 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1775 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p64 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1779 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p65 G) → (p217 G) → (¬p219 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1782 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p65 G) → (p219 G) → (¬p221 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1785 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p65 G) → (p221 G) → (¬p223 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1788 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p65 G) → (p223 G) → (¬p225 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1791 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p65 G) → (p225 G) → (¬p227 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1794 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p65 G) → (p227 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1795 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1796 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1797 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1800 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (p318 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1803 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (p319 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1806 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (p320 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1808 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1809 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1810 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p66 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1811 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1812 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1815 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (p318 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1816 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p67 G) → (p209 G) → (¬p211 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1818 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (p319 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1819 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p67 G) → (p211 G) → (¬p213 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1821 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (p320 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1823 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (p215 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1824 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (p321 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1826 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1827 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p67 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1835 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p68 G) → (p221 G) → (¬p223 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1838 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p68 G) → (p223 G) → (¬p225 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1841 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p68 G) → (p225 G) → (¬p227 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1844 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p68 G) → (p227 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1846 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1847 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1851 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (p324 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1854 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (p325 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1857 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (p326 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1859 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1860 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (p328 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1861 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p69 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1873 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p70 G) → (p225 G) → (¬p227 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1876 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p70 G) → (p227 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1895 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p72 G) → (¬p180 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1896 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p180 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1897 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p234 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1898 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p72 G) → (p180 G) → (¬p182 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1899 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p182 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1900 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p235 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1901 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p72 G) → (p182 G) → (¬p184 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1902 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p184 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1903 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p236 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1904 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p72 G) → (p184 G) → (¬p186 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1905 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p186 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1906 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p237 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1907 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p72 G) → (p186 G) → (¬p188 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1909 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p72 G) → (p238 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1914 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1915 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p73 G) → (¬p192 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1916 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p192 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1917 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p235 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1918 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p73 G) → (p192 G) → (¬p194 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1919 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p194 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1920 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p236 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1921 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p73 G) → (p194 G) → (¬p196 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1922 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p196 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1923 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p237 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1925 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p198 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1926 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p238 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1928 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p200 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1931 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p73 G) → (p202 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1932 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1933 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1934 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p74 G) → (¬p204 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1935 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p204 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1936 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p236 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1937 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p74 G) → (p204 G) → (¬p206 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1938 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p206 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1939 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p237 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1941 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p74 G) → (p208 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case05x06K16

