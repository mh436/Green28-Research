import Case04x07K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K16

theorem h1392 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p240 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1393 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p49 G) → (p193 G) → (¬p195 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1394 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p195 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1395 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p241 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1396 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p49 G) → (p195 G) → (¬p197 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1397 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p197 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1398 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p242 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1399 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p49 G) → (p197 G) → (¬p199 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1400 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p199 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1401 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p243 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1402 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p49 G) → (p199 G) → (¬p201 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1403 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p201 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1404 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p244 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1405 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p49 G) → (p201 G) → (¬p203 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1407 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p49 G) → (p245 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1410 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p50 G) → (¬p205 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1413 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p50 G) → (p205 G) → (¬p207 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1416 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p50 G) → (p207 G) → (¬p209 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1419 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p50 G) → (p209 G) → (¬p211 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1422 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p50 G) → (p211 G) → (¬p213 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1425 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p50 G) → (p213 G) → (¬p215 G) → (p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1428 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p51 G) → (p193 G) → (¬p195 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1430 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p246 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p51 G) → (p195 G) → (¬p197 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1432 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p197 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1433 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p247 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1434 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p51 G) → (p197 G) → (¬p199 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1435 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p199 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p248 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1437 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p51 G) → (p199 G) → (¬p201 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1438 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p201 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1439 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p249 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1440 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p51 G) → (p201 G) → (¬p203 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1442 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p250 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1444 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p51 G) → (p251 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1451 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p52 G) → (p207 G) → (¬p209 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1454 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p52 G) → (p209 G) → (¬p211 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1457 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p52 G) → (p211 G) → (¬p213 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1460 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p52 G) → (p213 G) → (¬p215 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1463 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p52 G) → (p215 G) → (p251 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1477 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p53 G) → (p213 G) → (¬p215 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1480 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p53 G) → (p215 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1500 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p55 G) → (p157 G) → (¬p159 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1503 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p55 G) → (p159 G) → (¬p161 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p56 G) → (¬p169 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1520 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p56 G) → (p169 G) → (¬p171 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1523 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p56 G) → (p171 G) → (¬p173 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1526 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p56 G) → (p173 G) → (¬p175 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1529 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p56 G) → (p175 G) → (¬p177 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1537 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p57 G) → (¬p181 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1540 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p57 G) → (p181 G) → (¬p183 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1543 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p57 G) → (p183 G) → (¬p185 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1546 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p57 G) → (p185 G) → (¬p187 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1549 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p57 G) → (p187 G) → (¬p189 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1556 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p58 G) → (¬p193 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1559 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p58 G) → (p193 G) → (¬p195 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1562 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p58 G) → (p195 G) → (¬p197 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1565 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p58 G) → (p197 G) → (¬p199 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1568 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p58 G) → (p199 G) → (¬p201 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1574 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p59 G) → (¬p205 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1577 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p59 G) → (p205 G) → (¬p207 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1580 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p59 G) → (p207 G) → (¬p209 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1583 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p59 G) → (p209 G) → (¬p211 G) → (p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1587 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1588 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (¬p159 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1591 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (p270 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (p271 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1597 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (p272 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1600 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (p273 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1602 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1603 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p60 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1604 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (¬p169 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1607 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p270 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1608 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p61 G) → (p171 G) → (¬p173 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1609 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p173 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1610 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p271 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1611 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p61 G) → (p173 G) → (¬p175 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1612 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p175 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1613 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p272 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1614 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p61 G) → (p175 G) → (¬p177 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1616 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p273 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1619 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p274 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1621 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p61 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1624 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p270 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1626 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p183 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1627 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p271 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1628 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p62 G) → (p183 G) → (¬p185 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1629 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p185 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1630 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p272 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1631 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p62 G) → (p185 G) → (¬p187 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1632 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p187 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1633 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p273 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1634 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p62 G) → (p187 G) → (¬p189 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1635 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p189 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1636 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p274 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1639 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p62 G) → (p275 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1642 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p63 G) → (¬p193 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1643 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p193 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1644 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p271 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1645 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p63 G) → (p193 G) → (¬p195 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1646 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p195 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1647 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p272 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1648 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p63 G) → (p195 G) → (¬p197 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1649 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p197 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1650 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p273 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1651 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p63 G) → (p197 G) → (¬p199 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1652 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p199 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1653 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p274 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1654 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p63 G) → (p199 G) → (¬p201 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1655 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p201 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1656 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p63 G) → (p275 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1657 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p63 G) → (p201 G) → (¬p203 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1661 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p64 G) → (¬p205 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1664 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p64 G) → (p205 G) → (¬p207 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1667 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p64 G) → (p207 G) → (¬p209 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1670 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p64 G) → (p209 G) → (¬p211 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1673 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p64 G) → (p211 G) → (¬p213 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1676 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (¬p169 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1677 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (¬p171 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1680 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (p276 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (p277 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1686 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (p278 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1689 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (p279 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1691 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1692 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p65 G) → (p281 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1693 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1696 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p276 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p66 G) → (p183 G) → (¬p185 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1698 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p185 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1699 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p277 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1700 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p66 G) → (p185 G) → (¬p187 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1701 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p187 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1702 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p278 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1703 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p66 G) → (p187 G) → (¬p189 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p189 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1705 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p279 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1706 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p66 G) → (p189 G) → (¬p191 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1708 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p280 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1710 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p66 G) → (p281 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1713 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p276 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1714 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p67 G) → (p193 G) → (¬p195 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1715 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p195 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1716 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p277 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1717 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p67 G) → (p195 G) → (¬p197 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1718 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p197 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1719 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p278 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1720 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p67 G) → (p197 G) → (¬p199 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1721 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p199 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1722 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p279 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1723 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p67 G) → (p199 G) → (¬p201 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1724 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p201 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1725 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p280 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1726 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p67 G) → (p201 G) → (¬p203 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1728 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p67 G) → (p281 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1734 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p68 G) → (p205 G) → (¬p207 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1737 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p68 G) → (p207 G) → (¬p209 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1740 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p68 G) → (p209 G) → (¬p211 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1743 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p68 G) → (p211 G) → (¬p213 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1746 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p68 G) → (p213 G) → (¬p215 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1748 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1749 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1752 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (p282 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1753 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p69 G) → (p185 G) → (¬p187 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1755 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (p283 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1758 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (p284 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1759 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p69 G) → (p189 G) → (¬p191 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1761 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (p285 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1764 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p69 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1765 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1768 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p282 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1769 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p70 G) → (p195 G) → (¬p197 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1771 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p283 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1772 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p70 G) → (p197 G) → (¬p199 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1773 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p199 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1774 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p284 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1775 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p70 G) → (p199 G) → (¬p201 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1776 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p201 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p285 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1778 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p70 G) → (p201 G) → (¬p203 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1780 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p286 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1782 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p70 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1789 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p71 G) → (p207 G) → (¬p209 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1792 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p71 G) → (p209 G) → (¬p211 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1795 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p71 G) → (p211 G) → (¬p213 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1798 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p71 G) → (p213 G) → (¬p215 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1801 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p71 G) → (p215 G) → (p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1802 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1803 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1806 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (p288 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1809 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (p289 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1812 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (p290 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1815 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (p291 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1818 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p72 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1826 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p73 G) → (p209 G) → (¬p211 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1832 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p73 G) → (p213 G) → (¬p215 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1835 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p73 G) → (p215 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1851 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p74 G) → (p215 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1854 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p75 G) → (¬p156 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1855 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p156 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1856 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p222 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1857 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p75 G) → (p156 G) → (¬p158 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1858 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p158 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1859 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p223 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1860 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p75 G) → (p158 G) → (¬p160 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1861 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p160 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1862 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p224 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1863 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p75 G) → (p160 G) → (¬p162 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1864 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p162 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1865 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p225 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1868 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p75 G) → (p226 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1873 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1874 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p76 G) → (¬p168 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1875 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p168 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1876 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p223 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1877 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p76 G) → (p168 G) → (¬p170 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1878 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p170 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1879 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p224 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1880 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p76 G) → (p170 G) → (¬p172 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1881 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p172 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1882 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p225 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1883 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p76 G) → (p172 G) → (¬p174 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1884 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p174 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1885 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p226 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1887 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p76 G) → (p176 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1891 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p77 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1892 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p77 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1893 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p77 G) → (¬p180 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1894 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p77 G) → (p180 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1896 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p77 G) → (p180 G) → (¬p182 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1897 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p77 G) → (p182 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1900 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p77 G) → (p184 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1903 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p77 G) → (p186 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1906 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p77 G) → (p188 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1908 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1909 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1910 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1912 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (p192 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1915 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p78 G) → (p194 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case04x07K16

