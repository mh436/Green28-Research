import Case04x09K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K16

theorem h1216 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p42 G) → (p283 G) → (¬p285 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1228 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p43 G) → (p291 G) → (¬p293 G) → (p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1238 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p44 G) → (p277 G) → (¬p279 G) → (p276 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1249 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p45 G) → (p283 G) → (¬p285 G) → (p276 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1250 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p45 G) → (p285 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1251 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p45 G) → (p278 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1252 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p45 G) → (p285 G) → (¬p287 G) → (p278 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1254 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p45 G) → (p280 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1262 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p46 G) → (p291 G) → (¬p293 G) → (p278 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1265 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p46 G) → (p293 G) → (¬p295 G) → (p280 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1274 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p47 G) → (p285 G) → (¬p287 G) → (p284 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1276 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p47 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1277 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p47 G) → (p287 G) → (¬p289 G) → (p286 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1279 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p47 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p48 G) → (p291 G) → (¬p293 G) → (p284 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1288 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p48 G) → (p293 G) → (¬p295 G) → (p286 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1291 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p48 G) → (p295 G) → (¬p297 G) → (p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1296 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p49 G) → (p291 G) → (¬p293 G) → (p290 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1299 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p49 G) → (p293 G) → (¬p295 G) → (p292 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1302 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p49 G) → (p295 G) → (¬p297 G) → (p294 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1305 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p49 G) → (p297 G) → (p296 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1306 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p50 G) → (¬p233 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1309 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p50 G) → (p302 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1318 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p51 G) → (¬p243 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1319 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p51 G) → (p243 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1320 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p51 G) → (p302 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1322 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p51 G) → (p245 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1323 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p51 G) → (p303 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1331 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p52 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1332 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p52 G) → (¬p251 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1333 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p52 G) → (p251 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1334 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p52 G) → (p303 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1335 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p52 G) → (p251 G) → (¬p253 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1336 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p52 G) → (p253 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1343 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p53 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1344 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p53 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1346 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p53 G) → (p259 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1349 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p53 G) → (p261 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1355 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p54 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1356 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p54 G) → (¬p304 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1358 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p54 G) → (p267 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1367 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p55 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1392 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p58 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1393 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p58 G) → (p243 G) → (¬p245 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1395 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p58 G) → (p306 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1398 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p58 G) → (p307 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1404 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p59 G) → (¬p251 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1405 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p59 G) → (p251 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1406 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p59 G) → (p306 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1407 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p59 G) → (p251 G) → (¬p253 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1408 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p59 G) → (p253 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1409 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p59 G) → (p307 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1410 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p59 G) → (p253 G) → (¬p255 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1411 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p59 G) → (p255 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1412 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p59 G) → (p308 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1417 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p60 G) → (¬p306 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1418 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p60 G) → (¬p259 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1419 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p60 G) → (p259 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1420 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p60 G) → (p307 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1421 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p60 G) → (p259 G) → (¬p261 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1422 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p60 G) → (p261 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1423 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p60 G) → (p308 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1424 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p60 G) → (p261 G) → (¬p263 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1425 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p60 G) → (p263 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1430 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p61 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1431 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p61 G) → (¬p267 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1432 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p61 G) → (p267 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1434 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p61 G) → (p267 G) → (¬p269 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1435 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p61 G) → (p269 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1441 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p62 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1442 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p62 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1444 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p62 G) → (p275 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1447 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p62 G) → (p277 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1455 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p63 G) → (p283 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1468 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p65 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1469 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p65 G) → (p251 G) → (¬p253 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1470 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p65 G) → (p253 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1471 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p65 G) → (p310 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1472 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p65 G) → (p253 G) → (¬p255 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1474 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p65 G) → (p311 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1482 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p66 G) → (p310 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1483 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p66 G) → (p259 G) → (¬p261 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1484 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p66 G) → (p261 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1485 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p66 G) → (p311 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1486 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p66 G) → (p261 G) → (¬p263 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1488 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p66 G) → (p312 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1494 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p67 G) → (¬p267 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1495 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p67 G) → (p267 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1496 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p67 G) → (p311 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1497 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p67 G) → (p267 G) → (¬p269 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1498 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p67 G) → (p269 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1499 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p67 G) → (p312 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1500 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p67 G) → (p269 G) → (¬p271 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1501 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p67 G) → (p271 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1511 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p68 G) → (p277 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1520 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p69 G) → (p283 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1535 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p71 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1538 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p71 G) → (p314 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1539 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p71 G) → (p261 G) → (¬p263 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1541 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p71 G) → (p315 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1542 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p71 G) → (p263 G) → (¬p265 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1544 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p71 G) → (p316 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1547 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p72 G) → (¬p267 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1549 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p72 G) → (p314 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1551 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p72 G) → (p269 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1552 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p72 G) → (p315 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1553 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p72 G) → (p269 G) → (¬p271 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p72 G) → (p271 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1555 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p72 G) → (p316 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1556 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p72 G) → (p271 G) → (¬p273 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1557 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p72 G) → (p273 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1565 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p73 G) → (p277 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1577 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p74 G) → (p283 G) → (¬p285 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1589 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p75 G) → (p291 G) → (¬p293 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1593 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p76 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1596 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p76 G) → (p318 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1597 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p76 G) → (p269 G) → (¬p271 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1599 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p76 G) → (p319 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1600 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p76 G) → (p271 G) → (¬p273 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1602 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p76 G) → (p320 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1611 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p77 G) → (p277 G) → (¬p279 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1622 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p78 G) → (p283 G) → (¬p285 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1623 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p78 G) → (p285 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1625 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p78 G) → (p285 G) → (¬p287 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1626 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p78 G) → (p287 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1635 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p79 G) → (p291 G) → (¬p293 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1638 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p79 G) → (p293 G) → (¬p295 G) → (p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1644 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p80 G) → (p322 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1647 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p80 G) → (p323 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1650 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p80 G) → (p324 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1658 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p81 G) → (p323 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1659 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p81 G) → (p285 G) → (¬p287 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1661 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p81 G) → (p324 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1664 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p81 G) → (p325 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1670 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p82 G) → (p291 G) → (¬p293 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1673 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p82 G) → (p293 G) → (¬p295 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1676 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p82 G) → (p295 G) → (¬p297 G) → (p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1684 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p83 G) → (p327 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1685 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p83 G) → (p287 G) → (¬p289 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1696 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p84 G) → (p293 G) → (¬p295 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1699 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p84 G) → (p295 G) → (¬p297 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1702 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p84 G) → (p297 G) → (p329 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1710 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p85 G) → (p295 G) → (¬p297 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1713 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p85 G) → (p297 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1727 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p87 G) → (p243 G) → (¬p245 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1738 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p88 G) → (¬p251 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1741 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p88 G) → (p251 G) → (¬p253 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1744 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p88 G) → (p253 G) → (¬p255 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1747 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p88 G) → (p255 G) → (¬p257 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1752 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p89 G) → (¬p259 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1755 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p89 G) → (p259 G) → (¬p261 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1758 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p89 G) → (p261 G) → (¬p263 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1765 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p90 G) → (¬p267 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1768 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p90 G) → (p267 G) → (¬p269 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1777 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p91 G) → (¬p275 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1788 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p92 G) → (¬p283 G) → (p341 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=3) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1802 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p94 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1803 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p94 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1806 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p94 G) → (p342 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1809 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p94 G) → (p343 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1811 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p94 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1813 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p95 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1816 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p95 G) → (p342 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p95 G) → (p253 G) → (¬p255 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1819 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p95 G) → (p343 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1822 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p95 G) → (p344 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1827 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p96 G) → (p342 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1828 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p96 G) → (p259 G) → (¬p261 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p96 G) → (p261 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1830 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p96 G) → (p343 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p96 G) → (p261 G) → (¬p263 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1833 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p96 G) → (p344 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1834 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p96 G) → (p263 G) → (¬p265 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1841 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p97 G) → (p343 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1842 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p97 G) → (p267 G) → (¬p269 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1843 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p97 G) → (p269 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1844 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p97 G) → (p344 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1845 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p97 G) → (p269 G) → (¬p271 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1855 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p98 G) → (p275 G) → (¬p277 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1856 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p98 G) → (p277 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1865 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p99 G) → (p283 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1880 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p101 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1881 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p101 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1884 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p101 G) → (p346 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1887 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p101 G) → (p347 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1891 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p102 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1894 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p102 G) → (p346 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1895 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p102 G) → (p261 G) → (¬p263 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1897 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p102 G) → (p347 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1898 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p102 G) → (p263 G) → (¬p265 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1900 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p102 G) → (p348 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1906 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p103 G) → (p267 G) → (¬p269 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1908 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p103 G) → (p347 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1909 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p103 G) → (p269 G) → (¬p271 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1911 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p103 G) → (p348 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1912 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p103 G) → (p271 G) → (¬p273 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1920 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p104 G) → (p275 G) → (¬p277 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1921 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p104 G) → (p277 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1922 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p104 G) → (p348 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1923 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p104 G) → (p277 G) → (¬p279 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p105 G) → (p283 G) → (¬p285 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1934 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p105 G) → (p285 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1945 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p106 G) → (p291 G) → (¬p293 G) → (p349 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1949 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p107 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1950 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p107 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1953 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p107 G) → (p350 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1956 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p107 G) → (p351 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1958 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p107 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1959 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p107 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1966 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p108 G) → (p351 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1967 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p108 G) → (p271 G) → (¬p273 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1969 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p108 G) → (p352 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1971 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p108 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1978 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p109 G) → (p277 G) → (¬p279 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1980 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p109 G) → (p352 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1981 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p109 G) → (p279 G) → (¬p281 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1989 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p110 G) → (p283 G) → (¬p285 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1992 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p110 G) → (p285 G) → (¬p287 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2002 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p111 G) → (p291 G) → (¬p293 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2005 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p111 G) → (p293 G) → (¬p295 G) → (p353 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2012 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p112 G) → (p354 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2015 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p112 G) → (p355 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2017 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p112 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2018 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p112 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2022 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p113 G) → (p354 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2025 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p113 G) → (p355 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2028 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p113 G) → (p356 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2030 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p113 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2036 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p114 G) → (p355 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2037 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p114 G) → (p285 G) → (¬p287 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2039 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p114 G) → (p356 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2040 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p114 G) → (p287 G) → (¬p289 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2042 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p114 G) → (p357 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2048 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p115 G) → (p291 G) → (¬p293 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p115 G) → (p293 G) → (¬p295 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2054 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (¬p115 G) → (p295 G) → (¬p297 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2060 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p116 G) → (p358 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2063 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p116 G) → (p359 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2065 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p116 G) → (p360 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2066 {s : Nat} (G : Grid 4 9 s) (cap : s≤16) :
    (p116 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case04x09K16

