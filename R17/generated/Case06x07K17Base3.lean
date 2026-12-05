import Case06x07K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h1369 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p20 G) → (p347 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1370 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p20 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1372 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p20 G) → (p349 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1373 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p20 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1376 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p20 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1381 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p21 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1382 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p21 G) → (¬p355 G) → (p344 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1383 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p21 G) → (p355 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1384 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p21 G) → (p346 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1385 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p21 G) → (p355 G) → (¬p357 G) → (p346 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1386 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p21 G) → (p357 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1397 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p22 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1398 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p22 G) → (¬p365 G) → (p346 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1399 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p22 G) → (p365 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1402 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p22 G) → (p367 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1410 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p23 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1411 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p23 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1412 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p23 G) → (¬p348 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1414 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p23 G) → (p375 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1417 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p23 G) → (p377 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1420 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p23 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1430 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p24 G) → (p385 G) → (¬p387 G) → (p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1435 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p25 G) → (¬p355 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1436 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p25 G) → (p355 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1437 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p25 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1438 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p25 G) → (p355 G) → (¬p357 G) → (p354 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1439 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p25 G) → (p357 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1440 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p25 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1441 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p25 G) → (p357 G) → (¬p359 G) → (p356 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1443 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p25 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1444 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p25 G) → (p359 G) → (¬p361 G) → (p358 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1446 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p25 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1451 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p26 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1452 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p26 G) → (¬p365 G) → (p354 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1453 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p26 G) → (p365 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1454 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p26 G) → (p356 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1455 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p26 G) → (p365 G) → (¬p367 G) → (p356 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1456 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p26 G) → (p367 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1457 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p26 G) → (p358 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1458 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p26 G) → (p367 G) → (¬p369 G) → (p358 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1460 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p26 G) → (p360 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1466 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1467 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1468 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p27 G) → (¬p375 G) → (p356 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1469 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (p375 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1470 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (p358 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1471 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p27 G) → (p375 G) → (¬p377 G) → (p358 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1472 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (p377 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1473 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (p360 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1474 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p27 G) → (p377 G) → (¬p379 G) → (p360 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1475 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (p379 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1478 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p27 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1483 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p28 G) → (¬p385 G) → (p358 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1486 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p28 G) → (p385 G) → (¬p387 G) → (p360 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1489 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p28 G) → (p387 G) → (¬p389 G) → (p362 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1493 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p29 G) → (¬p365 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1494 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p29 G) → (p365 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1495 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p29 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1496 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p29 G) → (p365 G) → (¬p367 G) → (p364 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1497 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p29 G) → (p367 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1498 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p29 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1499 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p29 G) → (p367 G) → (¬p369 G) → (p366 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1501 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p29 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1502 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p29 G) → (p369 G) → (¬p371 G) → (p368 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1509 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (¬p364 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1510 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p30 G) → (¬p375 G) → (p364 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1511 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (p375 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1512 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (p366 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1513 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p30 G) → (p375 G) → (¬p377 G) → (p366 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1514 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (p377 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1515 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (p368 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1516 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p30 G) → (p377 G) → (¬p379 G) → (p368 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (p379 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1518 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (p370 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1519 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p30 G) → (p379 G) → (¬p381 G) → (p370 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1520 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p30 G) → (p381 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1526 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p31 G) → (¬p385 G) → (p366 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1529 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p31 G) → (p385 G) → (¬p387 G) → (p368 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1532 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p31 G) → (p387 G) → (¬p389 G) → (p370 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1535 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p31 G) → (p389 G) → (¬p391 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1538 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p32 G) → (¬p375 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1539 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p375 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1540 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1541 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p32 G) → (p375 G) → (¬p377 G) → (p374 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p377 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1543 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1544 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p32 G) → (p377 G) → (¬p379 G) → (p376 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1545 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p379 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1546 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1547 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p32 G) → (p379 G) → (¬p381 G) → (p378 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1548 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p381 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1549 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1550 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p32 G) → (p381 G) → (¬p383 G) → (p380 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1552 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p32 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1555 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p33 G) → (¬p385 G) → (p374 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1558 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p33 G) → (p385 G) → (¬p387 G) → (p376 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1561 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p33 G) → (p387 G) → (¬p389 G) → (p378 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1564 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p33 G) → (p389 G) → (¬p391 G) → (p380 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1567 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p33 G) → (p391 G) → (¬p393 G) → (p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1569 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p34 G) → (¬p385 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1572 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p34 G) → (p385 G) → (¬p387 G) → (p384 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1575 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p34 G) → (p387 G) → (¬p389 G) → (p386 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1578 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p34 G) → (p389 G) → (¬p391 G) → (p388 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1581 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p34 G) → (p391 G) → (¬p393 G) → (p390 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1584 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p34 G) → (p393 G) → (p392 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1585 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p35 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1586 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p35 G) → (p332 G) → (¬p335 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1588 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p35 G) → (p399 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1591 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p35 G) → (p400 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1600 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p36 G) → (¬p345 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1601 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p36 G) → (p345 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1602 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p36 G) → (p399 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1604 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p36 G) → (p347 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1605 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p36 G) → (p400 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1608 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p36 G) → (p401 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1616 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p37 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1617 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p37 G) → (¬p355 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1618 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p37 G) → (p355 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1631 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p38 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1632 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p38 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1633 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p38 G) → (¬p365 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1634 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p38 G) → (p365 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1637 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p38 G) → (p367 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1645 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p39 G) → (¬p399 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1646 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p39 G) → (¬p400 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1647 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p39 G) → (¬p401 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1649 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p39 G) → (p375 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1652 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p39 G) → (p377 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1655 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p39 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1665 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p40 G) → (p385 G) → (¬p387 G) → (p403 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1670 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p41 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1671 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p41 G) → (p345 G) → (¬p347 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1673 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p41 G) → (p404 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1674 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p41 G) → (p347 G) → (¬p349 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1676 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p41 G) → (p405 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1685 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p42 G) → (¬p355 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1686 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p42 G) → (p355 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1687 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p42 G) → (p404 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1688 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p42 G) → (p355 G) → (¬p357 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1689 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p42 G) → (p357 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1690 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p42 G) → (p405 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1691 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p42 G) → (p357 G) → (¬p359 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1693 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p42 G) → (p406 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1696 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p42 G) → (p407 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1701 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p43 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1702 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p43 G) → (¬p365 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1703 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p43 G) → (p365 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1704 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p43 G) → (p405 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1705 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p43 G) → (p365 G) → (¬p367 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1706 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p43 G) → (p367 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1707 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p43 G) → (p406 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1708 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p43 G) → (p367 G) → (¬p369 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1709 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p43 G) → (p369 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1712 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p43 G) → (p371 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1716 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p44 G) → (¬p404 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1717 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p44 G) → (¬p405 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1718 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p44 G) → (¬p375 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1719 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p44 G) → (p375 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1720 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p44 G) → (p406 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1721 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p44 G) → (p375 G) → (¬p377 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1722 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p44 G) → (p377 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1723 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p44 G) → (p407 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1724 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p44 G) → (p377 G) → (¬p379 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1725 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p44 G) → (p379 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1733 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p45 G) → (¬p385 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1736 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p45 G) → (p385 G) → (¬p387 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1739 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p45 G) → (p387 G) → (¬p389 G) → (p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1743 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p46 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1744 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p46 G) → (p355 G) → (¬p357 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1746 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p46 G) → (p409 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1747 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p46 G) → (p357 G) → (¬p359 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1749 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p46 G) → (p410 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1750 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p46 G) → (p359 G) → (¬p361 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1752 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p46 G) → (p411 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1758 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p47 G) → (¬p365 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1759 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p47 G) → (p365 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1760 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p47 G) → (p409 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1761 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p47 G) → (p365 G) → (¬p367 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1762 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p47 G) → (p367 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1763 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p47 G) → (p410 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1764 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p47 G) → (p367 G) → (¬p369 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1766 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p47 G) → (p411 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1767 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p47 G) → (p369 G) → (¬p371 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1774 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (¬p409 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1775 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p48 G) → (¬p375 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1776 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (p375 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (p410 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1778 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p48 G) → (p375 G) → (¬p377 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1779 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (p377 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1780 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (p411 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1781 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p48 G) → (p377 G) → (¬p379 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1782 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (p379 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1783 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (p412 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1784 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p48 G) → (p379 G) → (¬p381 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1785 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p48 G) → (p381 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1791 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p49 G) → (¬p385 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1794 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p49 G) → (p385 G) → (¬p387 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1797 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p49 G) → (p387 G) → (¬p389 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1800 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p49 G) → (p389 G) → (¬p391 G) → (p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1803 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p50 G) → (¬p365 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1804 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p50 G) → (p365 G) → (¬p367 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1805 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p50 G) → (p367 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1806 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p50 G) → (p414 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1807 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p50 G) → (p367 G) → (¬p369 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1809 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p50 G) → (p415 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1810 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p50 G) → (p369 G) → (¬p371 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1812 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p50 G) → (p416 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1818 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p51 G) → (¬p375 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1819 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p375 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1820 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p414 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1821 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p51 G) → (p375 G) → (¬p377 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1822 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p377 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1823 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p415 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1824 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p51 G) → (p377 G) → (¬p379 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1825 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p379 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1826 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p416 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1827 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p51 G) → (p379 G) → (¬p381 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1828 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p381 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1829 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p51 G) → (p417 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1830 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p51 G) → (p381 G) → (¬p383 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1835 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p52 G) → (¬p385 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1838 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p52 G) → (p385 G) → (¬p387 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1841 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p52 G) → (p387 G) → (¬p389 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1844 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p52 G) → (p389 G) → (¬p391 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1847 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p52 G) → (p391 G) → (¬p393 G) → (p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1849 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1850 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p53 G) → (p375 G) → (¬p377 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1851 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p377 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1852 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p419 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1853 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p53 G) → (p377 G) → (¬p379 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1854 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p379 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1855 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p420 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1856 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p53 G) → (p379 G) → (¬p381 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1857 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p381 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1858 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p421 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1859 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p53 G) → (p381 G) → (¬p383 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1861 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p422 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1863 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p53 G) → (p423 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1867 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p54 G) → (p385 G) → (¬p387 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1870 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p54 G) → (p387 G) → (¬p389 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case06x07K17

