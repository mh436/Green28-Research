import Case03x08K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x08K16

theorem h1314 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p55 G) → (p151 G) → (¬p153 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1315 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p153 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1316 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p206 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1317 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p55 G) → (p153 G) → (¬p155 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1318 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p155 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1319 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p207 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1320 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p55 G) → (p155 G) → (¬p157 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1321 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p157 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1322 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p208 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1325 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p55 G) → (p209 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1328 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1329 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1330 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p56 G) → (¬p163 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1331 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p163 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1332 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p206 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1333 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p56 G) → (p163 G) → (¬p165 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1334 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p165 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1335 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p207 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1336 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p56 G) → (p165 G) → (¬p167 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1337 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p167 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1338 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p208 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1339 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p56 G) → (p167 G) → (¬p169 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1340 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p169 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1341 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p56 G) → (p209 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1354 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p57 G) → (p177 G) → (¬p179 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1357 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p57 G) → (p179 G) → (¬p181 G) → (p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1361 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p58 G) → (¬p139 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1364 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p58 G) → (p210 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1367 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p58 G) → (p211 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1368 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p58 G) → (p143 G) → (¬p145 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1370 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p58 G) → (p212 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1373 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p58 G) → (p213 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1376 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p58 G) → (p214 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1378 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p58 G) → (p215 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1381 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p210 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1384 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p211 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1385 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p59 G) → (p153 G) → (¬p155 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1386 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p155 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1387 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p212 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1388 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p59 G) → (p155 G) → (¬p157 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1389 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p157 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1390 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p213 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1392 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p159 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1393 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p214 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1394 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p59 G) → (p159 G) → (¬p161 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1396 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p59 G) → (p215 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1399 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p60 G) → (¬p163 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1402 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p60 G) → (p163 G) → (¬p165 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1403 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p165 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1404 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p212 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1406 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p167 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1407 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p213 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1408 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p60 G) → (p167 G) → (¬p169 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1409 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p169 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1410 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p214 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1411 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p60 G) → (p169 G) → (¬p171 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1412 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p171 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1413 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p60 G) → (p215 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1427 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p61 G) → (p179 G) → (¬p181 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1430 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p61 G) → (p181 G) → (¬p183 G) → (p215 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1433 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p62 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1436 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p62 G) → (p216 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1439 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p62 G) → (p217 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1442 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p62 G) → (p218 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1445 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p62 G) → (p219 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1448 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p62 G) → (p220 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1450 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p62 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1458 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p63 G) → (p167 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1459 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p63 G) → (p218 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1461 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p63 G) → (p169 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1462 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p63 G) → (p219 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1464 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p63 G) → (p171 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1465 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p63 G) → (p220 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1468 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p63 G) → (p221 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1469 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p63 G) → (p173 G) → (p221 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1486 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p64 G) → (p183 G) → (¬p185 G) → (p221 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1491 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p65 G) → (p222 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1494 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p65 G) → (p223 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1497 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p65 G) → (p224 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1500 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p65 G) → (p225 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1503 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p65 G) → (p226 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1505 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p65 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1524 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p66 G) → (p185 G) → (p227 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1549 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p68 G) → (p116 G) → (¬p118 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1552 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p68 G) → (p118 G) → (¬p120 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1555 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p68 G) → (p120 G) → (¬p122 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1558 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p68 G) → (p122 G) → (¬p124 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1561 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p68 G) → (p124 G) → (p197 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1563 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p69 G) → (¬p126 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1566 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p69 G) → (p126 G) → (¬p128 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1569 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p69 G) → (p128 G) → (¬p130 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1572 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p69 G) → (p130 G) → (¬p132 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1575 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p69 G) → (p132 G) → (¬p134 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1578 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p69 G) → (p134 G) → (¬p136 G) → (p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1585 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p70 G) → (p138 G) → (¬p140 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1588 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p70 G) → (p140 G) → (¬p142 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1591 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p70 G) → (p142 G) → (¬p144 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1594 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p70 G) → (p144 G) → (¬p146 G) → (p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1600 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p71 G) → (¬p150 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1603 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p71 G) → (p150 G) → (¬p152 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1606 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p71 G) → (p152 G) → (¬p154 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1609 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p71 G) → (p154 G) → (¬p156 G) → (p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1620 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p72 G) → (p162 G) → (¬p164 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1623 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p72 G) → (p164 G) → (¬p166 G) → (p197 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1656 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p126 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1657 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p198 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1658 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p75 G) → (p126 G) → (¬p128 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1659 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p128 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1660 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p199 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1661 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p75 G) → (p128 G) → (¬p130 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1662 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p130 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1663 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p200 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1664 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p75 G) → (p130 G) → (¬p132 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1665 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p132 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1666 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p201 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1667 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p75 G) → (p132 G) → (¬p134 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1668 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p134 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1669 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p202 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1670 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p75 G) → (p134 G) → (¬p136 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1672 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p75 G) → (p203 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1674 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1676 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p138 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1677 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p199 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1679 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p140 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1680 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p200 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1681 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p76 G) → (p140 G) → (¬p142 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1682 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p142 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1683 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p201 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1684 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p76 G) → (p142 G) → (¬p144 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1685 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p144 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1686 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p202 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1687 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p76 G) → (p144 G) → (¬p146 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1688 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p146 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1689 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p76 G) → (p203 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1692 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1693 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1695 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p150 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1696 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p200 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p77 G) → (p150 G) → (¬p152 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1698 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p152 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1699 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p201 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1700 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p77 G) → (p152 G) → (¬p154 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1701 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p154 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1702 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p202 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1703 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p77 G) → (p154 G) → (¬p156 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p156 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1705 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p203 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1706 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p77 G) → (p156 G) → (¬p158 G) → (p203 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1707 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p77 G) → (p158 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1709 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1710 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1711 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1713 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (p162 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1716 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (p164 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1718 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p78 G) → (p164 G) → (¬p166 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1719 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (p166 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1722 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (p168 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1723 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p78 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1726 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p79 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1727 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p79 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1728 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p79 G) → (¬p201 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1730 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p79 G) → (p174 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1733 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p79 G) → (p176 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1736 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p79 G) → (p178 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1737 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p79 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1742 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p80 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1744 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p80 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1746 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p80 G) → (p186 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1749 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p80 G) → (p187 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1750 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p80 G) → (p188 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1751 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p80 G) → (p189 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1756 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p204 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1757 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p81 G) → (p138 G) → (¬p140 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1758 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p140 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1759 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p205 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1760 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p81 G) → (p140 G) → (¬p142 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1761 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p142 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1762 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p206 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p81 G) → (p142 G) → (¬p144 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1764 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p144 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1765 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p207 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1766 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p81 G) → (p144 G) → (¬p146 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1768 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p208 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1769 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p81 G) → (p146 G) → (¬p148 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1771 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p81 G) → (p209 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1772 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p81 G) → (p148 G) → (p209 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1773 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1775 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p150 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1776 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p205 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1778 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p152 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1779 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p206 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1780 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p82 G) → (p152 G) → (¬p154 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1781 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p154 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1782 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p207 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1783 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p82 G) → (p154 G) → (¬p156 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1784 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p156 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1785 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p208 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1786 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p82 G) → (p156 G) → (¬p158 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1787 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p158 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1788 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p209 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1789 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p82 G) → (p158 G) → (¬p160 G) → (p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1790 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p82 G) → (p160 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1792 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p83 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1794 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p83 G) → (p162 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1796 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p83 G) → (p162 G) → (¬p164 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1797 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p83 G) → (p164 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1799 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p83 G) → (p164 G) → (¬p166 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1800 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p83 G) → (p166 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1802 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p83 G) → (p166 G) → (¬p168 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1803 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p83 G) → (p168 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1805 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p83 G) → (p168 G) → (¬p170 G) → (p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1806 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p83 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1807 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p83 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1809 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1810 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (¬p206 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1812 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (p174 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1815 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (p176 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1818 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (p178 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1821 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1822 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1823 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p84 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1827 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p85 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1829 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p85 G) → (p186 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1832 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p85 G) → (p187 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1835 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p85 G) → (p188 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1836 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p85 G) → (p189 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1838 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p85 G) → (p191 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1840 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p150 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1841 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p210 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1843 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p152 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1844 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p211 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1845 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p86 G) → (p152 G) → (¬p154 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1846 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p154 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1847 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p212 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1848 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p86 G) → (p154 G) → (¬p156 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1849 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p156 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1850 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p213 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1851 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p86 G) → (p156 G) → (¬p158 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1852 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p158 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1853 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p86 G) → (p214 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

end Green28R16.Case03x08K16

