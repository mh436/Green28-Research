import Case05x07K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h1329 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p269 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1330 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p29 G) → (p280 G) → (¬p282 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1331 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p282 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1332 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p271 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1333 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p29 G) → (p282 G) → (¬p284 G) → (p271 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1334 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p284 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1335 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p273 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1336 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p29 G) → (p284 G) → (¬p286 G) → (p273 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1337 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p286 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1338 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p275 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1343 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p30 G) → (¬p290 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1346 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p30 G) → (p290 G) → (¬p292 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1349 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p30 G) → (p292 G) → (¬p294 G) → (p271 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1352 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p30 G) → (p294 G) → (¬p296 G) → (p273 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1355 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p30 G) → (p296 G) → (¬p298 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1358 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p31 G) → (¬p278 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1359 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p278 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1360 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1361 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p31 G) → (p278 G) → (¬p280 G) → (p277 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p280 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1363 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1364 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p31 G) → (p280 G) → (¬p282 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p282 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1366 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1367 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p31 G) → (p282 G) → (¬p284 G) → (p281 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1368 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p284 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1369 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1370 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p31 G) → (p284 G) → (¬p286 G) → (p283 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1371 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p286 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1372 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1373 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p31 G) → (p286 G) → (¬p288 G) → (p285 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1375 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p31 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1378 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p32 G) → (¬p290 G) → (p277 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1381 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p32 G) → (p290 G) → (¬p292 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1384 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p32 G) → (p292 G) → (¬p294 G) → (p281 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1387 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p32 G) → (p294 G) → (¬p296 G) → (p283 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1390 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p32 G) → (p296 G) → (¬p298 G) → (p285 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1393 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p32 G) → (p298 G) → (¬p300 G) → (p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1395 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p33 G) → (¬p290 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1398 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p33 G) → (p290 G) → (¬p292 G) → (p289 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1401 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p33 G) → (p292 G) → (¬p294 G) → (p291 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1404 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p33 G) → (p294 G) → (¬p296 G) → (p293 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1407 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p33 G) → (p296 G) → (¬p298 G) → (p295 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1410 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p33 G) → (p298 G) → (¬p300 G) → (p297 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1413 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p33 G) → (p300 G) → (p299 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1414 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (¬p226 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1415 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p34 G) → (p226 G) → (¬p229 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1416 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p229 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1417 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p307 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1419 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p232 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1420 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p308 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1422 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p235 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1423 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p309 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1426 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p310 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1429 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p34 G) → (p311 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1432 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p35 G) → (¬p242 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1433 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p242 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1434 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p307 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1435 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p35 G) → (p242 G) → (¬p244 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1436 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p244 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1437 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p308 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1438 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p35 G) → (p244 G) → (¬p246 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1439 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p246 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1440 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p309 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1442 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p248 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1443 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p310 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1446 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p35 G) → (p311 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1451 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1452 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p36 G) → (¬p254 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1453 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (p254 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1454 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (p308 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1455 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p36 G) → (p254 G) → (¬p256 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1456 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (p256 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1457 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (p309 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1458 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p36 G) → (p256 G) → (¬p258 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1459 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (p258 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1460 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (p310 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1461 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p36 G) → (p258 G) → (¬p260 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1462 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p36 G) → (p260 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1469 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1470 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1471 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p37 G) → (¬p266 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1472 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (p266 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1473 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (p309 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1474 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p37 G) → (p266 G) → (¬p268 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1475 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (p268 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1476 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (p310 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1478 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (p270 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1479 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (p311 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1481 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p37 G) → (p272 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1486 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1487 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1488 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1489 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p38 G) → (¬p278 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1490 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (p278 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1492 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p38 G) → (p278 G) → (¬p280 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1493 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (p280 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1494 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (p311 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p38 G) → (p280 G) → (¬p282 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1496 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (p282 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1499 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p38 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1506 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p39 G) → (¬p290 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1509 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p39 G) → (p290 G) → (¬p292 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1518 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p40 G) → (p242 G) → (¬p244 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1519 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p244 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1520 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p313 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1521 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p40 G) → (p244 G) → (¬p246 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1522 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p246 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1523 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p314 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1524 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p40 G) → (p246 G) → (¬p248 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1526 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p315 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1529 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p316 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1532 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p317 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1534 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p40 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1535 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p41 G) → (¬p254 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1536 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p254 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1537 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p313 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1538 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p41 G) → (p254 G) → (¬p256 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1539 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p256 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1540 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p314 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1541 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p41 G) → (p256 G) → (¬p258 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p258 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1543 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p315 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1544 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p41 G) → (p258 G) → (¬p260 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1545 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p260 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1546 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p316 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1549 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p317 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1552 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p41 G) → (p318 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1554 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1555 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p42 G) → (¬p266 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1556 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p266 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1557 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p314 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1558 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p42 G) → (p266 G) → (¬p268 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1559 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p268 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1560 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p315 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1561 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p42 G) → (p268 G) → (¬p270 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1562 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p270 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1563 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p316 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1564 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p42 G) → (p270 G) → (¬p272 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1565 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p272 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1566 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p317 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1569 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p42 G) → (p318 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1572 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1573 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1574 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p43 G) → (¬p278 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1575 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p278 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1576 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p315 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1577 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p43 G) → (p278 G) → (¬p280 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1578 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p280 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1579 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p316 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1580 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p43 G) → (p280 G) → (¬p282 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1581 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p282 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1582 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p317 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1583 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p43 G) → (p282 G) → (¬p284 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1584 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p284 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1585 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p318 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1587 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p43 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1592 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p44 G) → (¬p290 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1595 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p44 G) → (p290 G) → (¬p292 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1598 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p44 G) → (p292 G) → (¬p294 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1605 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1606 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p45 G) → (p254 G) → (¬p256 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1607 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p256 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1608 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p319 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1609 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p45 G) → (p256 G) → (¬p258 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1610 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p258 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1611 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p320 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1612 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p45 G) → (p258 G) → (¬p260 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1613 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p260 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1614 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p321 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1617 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p322 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1620 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p45 G) → (p323 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1623 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p46 G) → (¬p266 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1624 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p266 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1625 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p319 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1626 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p46 G) → (p266 G) → (¬p268 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1627 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p268 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1628 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p320 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1629 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p46 G) → (p268 G) → (¬p270 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1630 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p270 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1631 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p321 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1632 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p46 G) → (p270 G) → (¬p272 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1633 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p272 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1634 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p322 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1635 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p46 G) → (p272 G) → (¬p274 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1637 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p46 G) → (p323 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1642 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1643 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p47 G) → (¬p278 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1644 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p278 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1645 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p320 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1646 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p47 G) → (p278 G) → (¬p280 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1647 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p280 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1648 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p321 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1649 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p47 G) → (p280 G) → (¬p282 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1650 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p282 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1651 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p322 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1652 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p47 G) → (p282 G) → (¬p284 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1653 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p284 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1654 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p323 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1655 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p47 G) → (p284 G) → (¬p286 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1656 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p286 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1657 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p47 G) → (p324 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1658 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p47 G) → (p286 G) → (¬p288 G) → (p324 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1662 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p48 G) → (¬p290 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1665 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p48 G) → (p290 G) → (¬p292 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1668 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p48 G) → (p292 G) → (¬p294 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1671 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p48 G) → (p294 G) → (¬p296 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1674 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p48 G) → (p296 G) → (¬p298 G) → (p324 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1677 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1678 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p49 G) → (p266 G) → (¬p268 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1679 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p268 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1680 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p325 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1681 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p49 G) → (p268 G) → (¬p270 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1682 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p270 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1683 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p326 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1684 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p49 G) → (p270 G) → (¬p272 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1685 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p272 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1686 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p327 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1687 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p49 G) → (p272 G) → (¬p274 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1689 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p328 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1692 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p329 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1694 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p49 G) → (p330 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1695 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p50 G) → (¬p278 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1696 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p278 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1697 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p325 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1698 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p50 G) → (p278 G) → (¬p280 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1699 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p280 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1700 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p326 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1701 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p50 G) → (p280 G) → (¬p282 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1702 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p282 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1703 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p327 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1704 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p50 G) → (p282 G) → (¬p284 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1705 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p284 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1706 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p328 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1707 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p50 G) → (p284 G) → (¬p286 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1709 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p329 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1710 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p50 G) → (p286 G) → (¬p288 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1712 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p50 G) → (p330 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1715 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p51 G) → (¬p290 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

end Green28R16.Case05x07K17

