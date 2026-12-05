import Case05x09K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x09K16

theorem h1224 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p497 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1229 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p500 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1234 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p503 G) → (¬p506 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=6) (k:=4) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1242 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p15 G) → (¬p378 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1246 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p15 G) → (p381 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1252 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p16 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1261 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p17 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1264 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p17 G) → (p391 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1271 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p18 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1273 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p18 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 v1 (level_hi (i:=1) (j:=0) (n:=5) G cap (by decide) (by decide) (by decide))

theorem h1310 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p23 G) → (¬p385 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1312 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p23 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1320 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p24 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1321 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p24 G) → (¬p391 G) → (p384 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1330 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p25 G) → (¬p386 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1332 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p25 G) → (p397 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1339 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p26 G) → (¬p388 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1368 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p30 G) → (¬p391 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1369 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p30 G) → (p391 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1370 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p30 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1371 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p30 G) → (p391 G) → (¬p393 G) → (p390 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1374 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p30 G) → (p393 G) → (¬p395 G) → (p392 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1379 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p31 G) → (¬p397 G) → (p390 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1380 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p31 G) → (p397 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1382 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p31 G) → (p397 G) → (¬p399 G) → (p392 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1388 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p32 G) → (¬p392 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1390 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p32 G) → (p403 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1397 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p33 G) → (¬p394 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1399 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p33 G) → (p409 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=2) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1417 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p36 G) → (¬p397 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1420 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p36 G) → (p397 G) → (¬p399 G) → (p396 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1421 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p36 G) → (p399 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1422 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p36 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1423 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p36 G) → (p399 G) → (¬p401 G) → (p398 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1428 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p37 G) → (¬p403 G) → (p396 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1431 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p37 G) → (p403 G) → (¬p405 G) → (p398 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1458 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p41 G) → (¬p403 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1461 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p41 G) → (p403 G) → (¬p405 G) → (p402 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1462 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p41 G) → (p405 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1463 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p41 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1464 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p41 G) → (p405 G) → (¬p407 G) → (p404 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1465 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p41 G) → (p407 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1466 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p41 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p45 G) → (p409 G) → (¬p411 G) → (p408 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1516 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p47 G) → (p421 G) → (¬p423 G) → (p412 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1522 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p48 G) → (p415 G) → (¬p417 G) → (p414 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1525 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p48 G) → (p417 G) → (¬p419 G) → (p416 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1533 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p49 G) → (p421 G) → (¬p423 G) → (p416 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1536 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p49 G) → (p423 G) → (¬p425 G) → (p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1541 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p50 G) → (p421 G) → (¬p423 G) → (p420 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1544 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p50 G) → (p423 G) → (¬p425 G) → (p422 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1547 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p50 G) → (p425 G) → (p424 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1548 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p51 G) → (¬p378 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1558 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p52 G) → (p385 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1576 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p54 G) → (¬p429 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1579 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p54 G) → (p397 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1624 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p60 G) → (¬p391 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1625 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p60 G) → (p391 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1626 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p60 G) → (p432 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1634 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p61 G) → (¬p432 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1635 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p61 G) → (¬p397 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1638 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p61 G) → (p397 G) → (¬p399 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1674 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p66 G) → (p391 G) → (¬p393 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1677 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p66 G) → (p393 G) → (¬p395 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1682 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p67 G) → (¬p397 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1683 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p67 G) → (p397 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1685 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p67 G) → (p397 G) → (¬p399 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1688 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p67 G) → (p399 G) → (¬p401 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1693 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p68 G) → (¬p403 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1696 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p68 G) → (p403 G) → (¬p405 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1724 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p72 G) → (p397 G) → (¬p399 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1726 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p72 G) → (p438 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1727 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p72 G) → (p399 G) → (¬p401 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1738 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p73 G) → (p405 G) → (¬p407 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p77 G) → (p405 G) → (¬p407 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1799 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p80 G) → (p421 G) → (¬p423 G) → (p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1817 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p82 G) → (p417 G) → (¬p419 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1825 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p83 G) → (p421 G) → (¬p423 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1828 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p83 G) → (p423 G) → (¬p425 G) → (p446 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1845 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p85 G) → (p423 G) → (¬p425 G) → (p448 G) → (¬p449 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1848 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p85 G) → (p425 G) → (p449 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1856 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p86 G) → (p425 G) → (p451 G) → (¬p452 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1858 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p87 G) → (¬p378 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1859 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p87 G) → (¬p381 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1866 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p88 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1867 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p88 G) → (p385 G) → (¬p387 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1875 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p89 G) → (¬p391 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1876 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p89 G) → (p391 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1877 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p89 G) → (p456 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1878 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p89 G) → (p391 G) → (¬p393 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1885 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p90 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1886 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p90 G) → (¬p397 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1887 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p90 G) → (p397 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1890 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p90 G) → (p399 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1894 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p91 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1895 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p91 G) → (¬p457 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1900 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p91 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=3) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1902 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p92 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1904 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p92 G) → (¬p458 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1925 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p95 G) → (¬p387 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1933 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p96 G) → (p391 G) → (¬p393 G) → (¬p459 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1936 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p96 G) → (p393 G) → (¬p395 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1941 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p97 G) → (¬p397 G) → (¬p459 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1944 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p97 G) → (p397 G) → (¬p399 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1947 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p97 G) → (p399 G) → (¬p401 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1951 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p98 G) → (¬p459 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1952 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p98 G) → (¬p403 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1955 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p98 G) → (p403 G) → (¬p405 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1996 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p103 G) → (p463 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2005 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p104 G) → (p405 G) → (¬p407 G) → (p463 G) → (¬p464 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2037 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p108 G) → (p465 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2045 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p109 G) → (p405 G) → (¬p407 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2047 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p109 G) → (p466 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2053 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p110 G) → (p409 G) → (¬p411 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2064 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p111 G) → (p415 G) → (¬p417 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2074 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p112 G) → (p421 G) → (¬p423 G) → (p467 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2100 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p115 G) → (p417 G) → (¬p419 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2108 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p116 G) → (p421 G) → (¬p423 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2111 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p116 G) → (p423 G) → (¬p425 G) → (p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2133 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p119 G) → (p421 G) → (¬p423 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2136 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p119 G) → (p423 G) → (¬p425 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2139 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p119 G) → (p425 G) → (p473 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2155 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p121 G) → (p425 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2174 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p124 G) → (p387 G) → (¬p389 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2181 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p125 G) → (p391 G) → (¬p393 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2184 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p125 G) → (p393 G) → (¬p395 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2189 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p126 G) → (¬p397 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2192 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p126 G) → (p397 G) → (¬p399 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2195 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p126 G) → (p399 G) → (¬p401 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2200 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p127 G) → (¬p403 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2203 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p127 G) → (p403 G) → (¬p405 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2210 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p128 G) → (¬p409 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2219 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p129 G) → (¬p415 G) → (p485 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=4) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2232 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p131 G) → (¬p389 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2248 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p133 G) → (p486 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2249 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p133 G) → (p399 G) → (¬p401 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2251 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p133 G) → (p487 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2257 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p134 G) → (p403 G) → (¬p405 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2260 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p134 G) → (p405 G) → (¬p407 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2268 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p135 G) → (p409 G) → (¬p411 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2299 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p139 G) → (p489 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2307 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p140 G) → (p405 G) → (¬p407 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2326 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p142 G) → (p415 G) → (¬p417 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2327 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p142 G) → (p417 G) → (¬p491 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2336 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p143 G) → (p421 G) → (¬p423 G) → (p491 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2341 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p144 G) → (¬p401 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2369 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p147 G) → (p417 G) → (¬p419 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2377 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p148 G) → (p421 G) → (¬p423 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2380 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p148 G) → (p423 G) → (¬p425 G) → (p494 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2412 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p152 G) → (p423 G) → (¬p425 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2415 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p152 G) → (p425 G) → (p497 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2438 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p155 G) → (p425 G) → (p499 G) → (¬p500 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=4) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2464 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p159 G) → (p429 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2472 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p160 G) → (¬p429 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2474 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p160 G) → (p390 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2531 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p167 G) → (p390 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2588 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p174 G) → (¬p396 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2591 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p174 G) → (p396 G) → (¬p398 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2599 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p175 G) → (¬p402 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2602 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p175 G) → (p402 G) → (¬p404 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2643 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p180 G) → (p404 G) → (¬p406 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2681 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p185 G) → (p408 G) → (¬p410 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2684 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p185 G) → (p410 G) → (¬p412 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2765 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p194 G) → (p428 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2767 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p194 G) → (p428 G) → (p452 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2768 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p195 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2769 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p195 G) → (p384 G) → (¬p386 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2777 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p196 G) → (¬p390 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2778 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p196 G) → (p390 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2779 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p196 G) → (p456 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2780 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p196 G) → (p390 G) → (¬p392 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2787 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p197 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2788 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p197 G) → (¬p396 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2789 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p197 G) → (p396 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2796 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p198 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2797 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p198 G) → (¬p457 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2799 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p198 G) → (p402 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2802 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p198 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=3) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h2804 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p199 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2806 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p199 G) → (¬p458 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2836 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p203 G) → (p390 G) → (¬p392 G) → (¬p459 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2839 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p203 G) → (p392 G) → (¬p394 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2841 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p203 G) → (p460 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2855 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p205 G) → (¬p402 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2858 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p205 G) → (p402 G) → (¬p404 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2859 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p205 G) → (p404 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2908 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p211 G) → (p404 G) → (¬p406 G) → (p463 G) → (¬p464 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2916 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p212 G) → (p408 G) → (¬p410 G) → (p463 G) → (¬p464 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2917 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p212 G) → (p410 G) → (¬p464 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2958 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p217 G) → (p410 G) → (¬p412 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3000 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p222 G) → (p469 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3004 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p222 G) → (p418 G) → (p470 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3034 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p226 G) → (p420 G) → (¬p422 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3037 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p226 G) → (p422 G) → (¬p424 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3040 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p226 G) → (p424 G) → (p473 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3068 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p229 G) → (p428 G) → (p476 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3080 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p231 G) → (p386 G) → (¬p388 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3087 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p232 G) → (p390 G) → (¬p392 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3090 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p232 G) → (p392 G) → (¬p394 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3095 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p233 G) → (¬p396 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3098 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p233 G) → (p396 G) → (¬p398 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3101 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p233 G) → (p398 G) → (¬p400 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3106 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p234 G) → (¬p402 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3109 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p234 G) → (p402 G) → (¬p404 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3116 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p235 G) → (¬p408 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3148 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p239 G) → (p486 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3167 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p241 G) → (p404 G) → (¬p406 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3175 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p242 G) → (p408 G) → (¬p410 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3225 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p248 G) → (p410 G) → (¬p412 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3276 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p254 G) → (p416 G) → (¬p418 G) → (p493 G) → (¬p494 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3279 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p254 G) → (p418 G) → (p494 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3319 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p259 G) → (p496 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3320 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p259 G) → (p422 G) → (¬p424 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3321 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p259 G) → (p424 G) → (¬p497 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3322 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p259 G) → (p497 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3323 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p259 G) → (p424 G) → (p497 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3331 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p260 G) → (p427 G) → (¬p428 G) → (p497 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3359 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p263 G) → (p428 G) → (p500 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3384 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p266 G) → (p506 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3386 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p267 G) → (p432 G) → (¬p456 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3387 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p267 G) → (p456 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3395 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p268 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3396 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p268 G) → (¬p435 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3397 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p268 G) → (p435 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3404 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p269 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3405 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p269 G) → (¬p457 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3407 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p269 G) → (p438 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3412 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p270 G) → (¬p456 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3414 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p270 G) → (¬p458 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3453 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p275 G) → (¬p435 G) → (¬p459 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3455 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p275 G) → (p459 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3456 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p275 G) → (p435 G) → (¬p436 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3457 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p275 G) → (p436 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3458 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p275 G) → (p460 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3459 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p275 G) → (p436 G) → (¬p437 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3604 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p293 G) → (p444 G) → (¬p445 G) → (p468 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3605 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p293 G) → (p445 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3606 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (p293 G) → (p469 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3607 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p293 G) → (p445 G) → (¬p446 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3610 {s : Nat} (G : Grid 5 9 s) (cap : s≤16) :
    (¬p293 G) → (p446 G) → (p470 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x09K16

