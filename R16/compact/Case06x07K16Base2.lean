import Case06x07K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K16

theorem h1278 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p23 G) → (¬p345 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1295 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p25 G) → (¬p350 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1296 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p25 G) → (p350 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1297 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p25 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1298 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p25 G) → (p350 G) → (¬p352 G) → (p349 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1300 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p25 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1303 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p25 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1308 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p26 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1309 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p26 G) → (¬p358 G) → (p349 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1310 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p26 G) → (p358 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1311 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p26 G) → (p351 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1312 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p26 G) → (p358 G) → (¬p360 G) → (p351 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1315 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p26 G) → (p360 G) → (¬p362 G) → (p353 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1322 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p27 G) → (¬p366 G) → (p351 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1325 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p27 G) → (p366 G) → (¬p368 G) → (p353 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1326 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p27 G) → (p368 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1334 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p28 G) → (¬p374 G) → (p353 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1337 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p28 G) → (p374 G) → (¬p376 G) → (p355 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1341 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p29 G) → (¬p358 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1342 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p29 G) → (p358 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1343 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p29 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1344 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p29 G) → (p358 G) → (¬p360 G) → (p357 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1345 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p29 G) → (p360 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1346 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p29 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1347 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p29 G) → (p360 G) → (¬p362 G) → (p359 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1349 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p29 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1354 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p30 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1355 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p30 G) → (¬p366 G) → (p357 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1356 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p30 G) → (p366 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1357 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p30 G) → (p359 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1358 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p30 G) → (p366 G) → (¬p368 G) → (p359 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1359 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p30 G) → (p368 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1360 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p30 G) → (p361 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1361 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p30 G) → (p368 G) → (¬p370 G) → (p361 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p30 G) → (p370 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1368 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p31 G) → (¬p374 G) → (p359 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1371 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p31 G) → (p374 G) → (¬p376 G) → (p361 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1374 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p31 G) → (p376 G) → (¬p378 G) → (p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1377 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p32 G) → (¬p366 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1378 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p32 G) → (p366 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1379 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p32 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1380 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p32 G) → (p366 G) → (¬p368 G) → (p365 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1381 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p32 G) → (p368 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1382 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p32 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1383 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p32 G) → (p368 G) → (¬p370 G) → (p367 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1384 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p32 G) → (p370 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1385 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p32 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1386 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p32 G) → (p370 G) → (¬p372 G) → (p369 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1391 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p33 G) → (¬p374 G) → (p365 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1394 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p33 G) → (p374 G) → (¬p376 G) → (p367 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1397 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p33 G) → (p376 G) → (¬p378 G) → (p369 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1400 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p33 G) → (p378 G) → (¬p380 G) → (p371 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1402 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p34 G) → (¬p374 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1405 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p34 G) → (p374 G) → (¬p376 G) → (p373 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1408 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p34 G) → (p376 G) → (¬p378 G) → (p375 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1411 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p34 G) → (p378 G) → (¬p380 G) → (p377 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1414 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p34 G) → (p380 G) → (p379 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1415 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p35 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1427 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p36 G) → (¬p342 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1428 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p36 G) → (p342 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1429 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p36 G) → (p385 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1440 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p37 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1442 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p37 G) → (p350 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1453 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p38 G) → (¬p386 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1464 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p39 G) → (¬p386 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1465 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p39 G) → (¬p387 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1470 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p39 G) → (p368 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=2) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1482 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p41 G) → (¬p342 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1483 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p41 G) → (p342 G) → (¬p344 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1485 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p41 G) → (p389 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1494 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p42 G) → (¬p350 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1495 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p42 G) → (p350 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1496 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p42 G) → (p389 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1497 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p42 G) → (p350 G) → (¬p352 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1507 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p43 G) → (¬p389 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1508 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p43 G) → (¬p358 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1509 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p43 G) → (p358 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1510 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p43 G) → (p390 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1511 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p43 G) → (p358 G) → (¬p360 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1514 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p43 G) → (p360 G) → (¬p362 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1521 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p44 G) → (¬p366 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1525 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p44 G) → (p368 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1533 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p45 G) → (¬p374 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1540 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p46 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1541 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p46 G) → (p350 G) → (¬p352 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1552 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p47 G) → (¬p358 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1554 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p47 G) → (p393 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1555 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p47 G) → (p358 G) → (¬p360 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1556 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p47 G) → (p360 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1557 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p47 G) → (p394 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1558 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p47 G) → (p360 G) → (¬p362 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1565 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p48 G) → (¬p393 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1566 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p48 G) → (¬p366 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1569 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p48 G) → (p366 G) → (¬p368 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1570 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p48 G) → (p368 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1572 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p48 G) → (p368 G) → (¬p370 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1579 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p49 G) → (¬p374 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1582 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p49 G) → (p374 G) → (¬p376 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1585 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p49 G) → (p376 G) → (¬p378 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1588 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p50 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1589 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p50 G) → (p358 G) → (¬p360 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1592 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p50 G) → (p360 G) → (¬p362 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1595 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p50 G) → (p362 G) → (¬p364 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1597 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p50 G) → (p399 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1600 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p51 G) → (¬p366 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1603 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p51 G) → (p366 G) → (¬p368 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1604 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p51 G) → (p368 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1606 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p51 G) → (p368 G) → (¬p370 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1608 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p51 G) → (p399 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1609 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p51 G) → (p370 G) → (¬p372 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1614 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p52 G) → (¬p374 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1617 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p52 G) → (p374 G) → (¬p376 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1620 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p52 G) → (p376 G) → (¬p378 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1623 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p52 G) → (p378 G) → (¬p380 G) → (p400 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1626 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p53 G) → (p366 G) → (¬p368 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1629 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p53 G) → (p368 G) → (¬p370 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1632 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p53 G) → (p370 G) → (¬p372 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1634 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p53 G) → (p403 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1637 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p54 G) → (¬p374 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1640 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p54 G) → (p374 G) → (¬p376 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1643 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p54 G) → (p376 G) → (¬p378 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1646 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p54 G) → (p378 G) → (¬p380 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1649 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p54 G) → (p380 G) → (p404 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1651 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p55 G) → (p374 G) → (¬p376 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h1654 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p55 G) → (p376 G) → (¬p378 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1657 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p55 G) → (p378 G) → (¬p380 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1660 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p55 G) → (p380 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1662 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p56 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1663 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p56 G) → (¬p335 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1673 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p57 G) → (¬p342 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1674 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p57 G) → (p342 G) → (¬p344 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1676 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p57 G) → (p413 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1685 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p58 G) → (¬p350 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1686 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p58 G) → (p350 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1688 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p58 G) → (p350 G) → (¬p352 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1690 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p58 G) → (p414 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1699 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p59 G) → (¬p358 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1700 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p59 G) → (p358 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1711 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p60 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1712 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p60 G) → (¬p366 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1713 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p60 G) → (p366 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1716 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p60 G) → (p368 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1724 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p61 G) → (¬p374 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1731 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p62 G) → (¬p342 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1732 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p62 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1742 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p63 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1743 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p63 G) → (p350 G) → (¬p352 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1745 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p63 G) → (p417 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1754 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p64 G) → (¬p358 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1756 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p64 G) → (p417 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1757 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p64 G) → (p358 G) → (¬p360 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1760 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p64 G) → (p360 G) → (¬p362 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1768 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p65 G) → (¬p366 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1770 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p65 G) → (p418 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1771 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p65 G) → (p366 G) → (¬p368 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1772 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p65 G) → (p368 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1774 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p65 G) → (p368 G) → (¬p370 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1781 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p66 G) → (¬p374 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1784 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p66 G) → (p374 G) → (¬p376 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1787 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p66 G) → (p376 G) → (¬p378 G) → (p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1790 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p67 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1791 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p67 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1792 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p67 G) → (p352 G) → (¬p354 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1795 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p67 G) → (p354 G) → (¬p356 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1801 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p68 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1802 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p68 G) → (p358 G) → (¬p360 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1804 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p68 G) → (p421 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1805 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p68 G) → (p360 G) → (¬p362 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1807 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p68 G) → (p422 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1808 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p68 G) → (p362 G) → (¬p364 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1813 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p69 G) → (¬p366 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1816 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p69 G) → (p366 G) → (¬p368 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1817 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p69 G) → (p368 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1819 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p69 G) → (p368 G) → (¬p370 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1822 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p69 G) → (p370 G) → (¬p372 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1827 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p70 G) → (¬p374 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1830 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p70 G) → (p374 G) → (¬p376 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1833 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p70 G) → (p376 G) → (¬p378 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1836 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p70 G) → (p378 G) → (¬p380 G) → (p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1845 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p71 G) → (p426 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1847 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p71 G) → (p427 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1853 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p72 G) → (p368 G) → (¬p370 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1856 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p72 G) → (p370 G) → (¬p372 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1858 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p72 G) → (p427 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1861 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p73 G) → (¬p374 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1864 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p73 G) → (p374 G) → (¬p376 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1867 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p73 G) → (p376 G) → (¬p378 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1870 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p73 G) → (p378 G) → (¬p380 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1873 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p73 G) → (p380 G) → (p428 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1883 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p74 G) → (p431 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1886 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p75 G) → (p374 G) → (¬p376 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h1889 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p75 G) → (p376 G) → (¬p378 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1892 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p75 G) → (p378 G) → (¬p380 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1895 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p75 G) → (p380 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1899 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p76 G) → (p376 G) → (¬p378 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v3

theorem h1902 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p76 G) → (p378 G) → (¬p380 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1905 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p76 G) → (p380 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1908 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p77 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=4) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1910 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p77 G) → (¬p338 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1918 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p78 G) → (¬p342 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1919 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p78 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1929 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p79 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1930 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p79 G) → (p350 G) → (¬p352 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1938 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p79 G) → (p443 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1941 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p80 G) → (¬p358 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1942 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p80 G) → (p358 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1943 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p80 G) → (p441 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1944 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p80 G) → (p358 G) → (¬p360 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1945 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p80 G) → (p360 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1948 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p80 G) → (p362 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1951 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p80 G) → (p364 G) → (¬p444 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1955 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p81 G) → (¬p366 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1959 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p81 G) → (p368 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1968 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p82 G) → (¬p374 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1971 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p82 G) → (p374 G) → (¬p376 G) → (p443 G) → (¬p444 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1977 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p83 G) → (¬p342 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1978 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p83 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1979 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p83 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1987 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p84 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1988 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p84 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1996 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p84 G) → (p447 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1998 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p85 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1999 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p85 G) → (p358 G) → (¬p360 G) → (¬p445 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2001 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p85 G) → (p445 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2002 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p85 G) → (p360 G) → (¬p362 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2004 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p85 G) → (p446 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2007 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p85 G) → (p447 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2010 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p86 G) → (¬p366 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2012 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p86 G) → (p445 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p86 G) → (p366 G) → (¬p368 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2014 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p86 G) → (p368 G) → (¬p446 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2015 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p86 G) → (p446 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2016 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p86 G) → (p368 G) → (¬p370 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2017 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p86 G) → (p370 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2019 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p86 G) → (p370 G) → (¬p372 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2024 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p87 G) → (¬p374 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2027 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p87 G) → (p374 G) → (¬p376 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2030 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p87 G) → (p376 G) → (¬p378 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2033 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p87 G) → (p378 G) → (¬p380 G) → (p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2035 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p88 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

end Green28R16.Case06x07K16

