import Case04x07K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

theorem h1314 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p36 G) → (p188 G) → (¬p190 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1315 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p190 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1316 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p239 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1318 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p192 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1319 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p240 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1320 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p36 G) → (p192 G) → (¬p194 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1321 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p194 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1324 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p196 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1327 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p198 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1329 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1330 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1331 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1332 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p37 G) → (¬p202 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1333 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (p202 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1334 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (p239 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1335 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p37 G) → (p202 G) → (¬p204 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1336 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (p204 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1338 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p37 G) → (p204 G) → (¬p206 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1339 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (p206 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1342 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (p208 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1345 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (p210 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1346 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p37 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1352 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p38 G) → (¬p216 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1355 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p38 G) → (p216 G) → (¬p218 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1366 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1369 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p243 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1370 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p39 G) → (p162 G) → (¬p164 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1371 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p164 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1372 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p244 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1374 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p166 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1375 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p245 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1377 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p168 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1378 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p246 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1381 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p247 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1384 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p39 G) → (p248 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1387 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p40 G) → (¬p174 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1388 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p174 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1389 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p243 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1390 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p40 G) → (p174 G) → (¬p176 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1391 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p176 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1392 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p244 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1393 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p40 G) → (p176 G) → (¬p178 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1394 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p178 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1395 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p245 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1396 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p40 G) → (p178 G) → (¬p180 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1397 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p180 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1398 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p246 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1399 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p40 G) → (p180 G) → (¬p182 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1400 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p182 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1401 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p247 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1402 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p40 G) → (p182 G) → (¬p184 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1403 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p184 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1404 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p40 G) → (p248 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1409 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1410 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p41 G) → (¬p188 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1411 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p188 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1412 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p244 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1413 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p41 G) → (p188 G) → (¬p190 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1414 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p190 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1415 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p245 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1416 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p41 G) → (p190 G) → (¬p192 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1417 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p192 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1418 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p246 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1419 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p41 G) → (p192 G) → (¬p194 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1420 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p194 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1421 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p247 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1422 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p41 G) → (p194 G) → (¬p196 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1423 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p196 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1424 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p248 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1425 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p41 G) → (p196 G) → (¬p198 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1426 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p41 G) → (p198 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1430 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1431 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1432 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p42 G) → (¬p202 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1433 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p202 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1434 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p245 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1435 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p42 G) → (p202 G) → (¬p204 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1436 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p204 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1437 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p246 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1438 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p42 G) → (p204 G) → (¬p206 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1439 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p206 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1440 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p247 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1441 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p42 G) → (p206 G) → (¬p208 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1442 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p208 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1443 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p248 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1445 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p210 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1446 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p249 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1448 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p42 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1453 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p43 G) → (¬p216 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1456 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p43 G) → (p216 G) → (¬p218 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1459 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p43 G) → (p218 G) → (¬p220 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1462 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p43 G) → (p220 G) → (¬p222 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1469 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (¬p174 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1470 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p44 G) → (p174 G) → (¬p176 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1471 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p176 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1472 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p250 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1473 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p44 G) → (p176 G) → (¬p178 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1474 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p178 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1475 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p251 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1476 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p44 G) → (p178 G) → (¬p180 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1477 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p180 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1478 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p252 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1479 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p44 G) → (p180 G) → (¬p182 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1480 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p182 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1481 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p253 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1484 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p254 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1487 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p255 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1489 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p44 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1490 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p45 G) → (¬p188 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1491 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p188 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1492 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p250 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1493 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p45 G) → (p188 G) → (¬p190 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1494 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p190 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1495 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p251 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1496 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p45 G) → (p190 G) → (¬p192 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1497 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p192 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1498 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p252 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1499 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p45 G) → (p192 G) → (¬p194 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1500 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p194 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1501 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p253 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1502 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p45 G) → (p194 G) → (¬p196 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1503 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p196 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1504 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p254 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1505 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p45 G) → (p196 G) → (¬p198 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1506 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p198 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1507 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p255 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1508 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p45 G) → (p198 G) → (¬p200 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1510 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p45 G) → (p256 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1512 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (¬p250 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1513 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p46 G) → (¬p202 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1514 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p202 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1515 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p251 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1516 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p46 G) → (p202 G) → (¬p204 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p204 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1518 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p252 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1519 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p46 G) → (p204 G) → (¬p206 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1520 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p206 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1521 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p253 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1522 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p46 G) → (p206 G) → (¬p208 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1523 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p208 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1524 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p254 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1525 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p46 G) → (p208 G) → (¬p210 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1526 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p210 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1527 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p255 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1528 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p46 G) → (p210 G) → (¬p212 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1529 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p212 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1530 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p46 G) → (p256 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1538 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p47 G) → (p216 G) → (¬p218 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1541 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p47 G) → (p218 G) → (¬p220 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1544 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p47 G) → (p220 G) → (¬p222 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1547 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p47 G) → (p222 G) → (¬p224 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1550 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p47 G) → (p224 G) → (¬p226 G) → (p256 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1553 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1554 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p48 G) → (p188 G) → (¬p190 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1555 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p190 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1556 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p257 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1557 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p48 G) → (p190 G) → (¬p192 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1558 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p192 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1559 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p258 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1560 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p48 G) → (p192 G) → (¬p194 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1561 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p194 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1562 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p259 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1563 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p48 G) → (p194 G) → (¬p196 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1564 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p196 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1565 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p260 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1566 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p48 G) → (p196 G) → (¬p198 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1567 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p198 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1568 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p261 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1569 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p48 G) → (p198 G) → (¬p200 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1571 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p262 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1573 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p48 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1574 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p49 G) → (¬p202 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1576 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p257 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1577 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p49 G) → (p202 G) → (¬p204 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1578 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p204 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1579 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p258 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1580 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p49 G) → (p204 G) → (¬p206 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1581 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p206 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1582 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p259 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1583 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p49 G) → (p206 G) → (¬p208 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1584 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p208 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1585 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p260 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1586 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p49 G) → (p208 G) → (¬p210 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1587 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p210 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1588 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p261 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1589 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p49 G) → (p210 G) → (¬p212 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1590 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p212 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1591 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p262 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1592 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p49 G) → (p212 G) → (¬p214 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1594 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p49 G) → (p263 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1603 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p50 G) → (p218 G) → (¬p220 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1606 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p50 G) → (p220 G) → (¬p222 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1609 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p50 G) → (p222 G) → (¬p224 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1612 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p50 G) → (p224 G) → (¬p226 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1615 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p50 G) → (p226 G) → (¬p228 G) → (p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1617 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1620 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p264 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1622 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p206 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1623 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p265 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1624 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p51 G) → (p206 G) → (¬p208 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1625 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p208 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1626 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p266 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1627 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p51 G) → (p208 G) → (¬p210 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1628 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p210 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1629 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p267 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1630 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p51 G) → (p210 G) → (¬p212 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1631 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p212 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1632 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p268 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1633 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p51 G) → (p212 G) → (¬p214 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1635 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p269 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1637 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p51 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1644 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p52 G) → (p218 G) → (¬p220 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1647 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p52 G) → (p220 G) → (¬p222 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1650 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p52 G) → (p222 G) → (¬p224 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1653 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p52 G) → (p224 G) → (¬p226 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1656 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p52 G) → (p226 G) → (¬p228 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1659 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p52 G) → (p228 G) → (p270 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1670 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p53 G) → (p222 G) → (¬p224 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1673 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p53 G) → (p224 G) → (¬p226 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1676 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p53 G) → (p226 G) → (¬p228 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1679 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p53 G) → (p228 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1702 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p55 G) → (p160 G) → (¬p162 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1705 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p55 G) → (p162 G) → (¬p164 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1722 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p56 G) → (¬p174 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1725 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p56 G) → (p174 G) → (¬p176 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1728 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p56 G) → (p176 G) → (¬p178 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1731 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p56 G) → (p178 G) → (¬p180 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1734 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p56 G) → (p180 G) → (¬p182 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1737 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p56 G) → (p182 G) → (¬p184 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1745 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p57 G) → (¬p188 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1748 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p57 G) → (p188 G) → (¬p190 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1751 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p57 G) → (p190 G) → (¬p192 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1754 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p57 G) → (p192 G) → (¬p194 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1757 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p57 G) → (p194 G) → (¬p196 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1760 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p57 G) → (p196 G) → (¬p198 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1767 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p58 G) → (¬p202 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1770 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p58 G) → (p202 G) → (¬p204 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1773 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p58 G) → (p204 G) → (¬p206 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1776 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p58 G) → (p206 G) → (¬p208 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1779 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p58 G) → (p208 G) → (¬p210 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x07K17

