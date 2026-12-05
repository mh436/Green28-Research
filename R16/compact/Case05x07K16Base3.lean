import Case05x07K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h1273 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p35 G) → (¬p239 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1274 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p35 G) → (p239 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1275 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p35 G) → (p293 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1276 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p35 G) → (p239 G) → (¬p241 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1277 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p35 G) → (p241 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1278 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p35 G) → (p294 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1281 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p35 G) → (p295 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1289 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p36 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1290 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p36 G) → (¬p249 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1291 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p36 G) → (p249 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1292 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p36 G) → (p294 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1294 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p36 G) → (p251 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1295 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p36 G) → (p295 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1297 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p36 G) → (p253 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1304 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p37 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1305 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p37 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1306 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p37 G) → (¬p259 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1307 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p37 G) → (p259 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1308 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p37 G) → (p295 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1310 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p37 G) → (p261 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1318 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p38 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1319 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p38 G) → (¬p294 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1320 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p38 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1321 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p38 G) → (¬p269 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1322 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p38 G) → (p269 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1325 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p38 G) → (p271 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1335 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p39 G) → (¬p279 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1343 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p40 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1344 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p40 G) → (p239 G) → (¬p241 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1346 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p40 G) → (p298 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1349 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p40 G) → (p299 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1352 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p40 G) → (p300 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1358 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p41 G) → (¬p249 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1359 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p41 G) → (p249 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1360 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p41 G) → (p298 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1361 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p41 G) → (p249 G) → (¬p251 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p41 G) → (p251 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1363 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p41 G) → (p299 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1364 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p41 G) → (p251 G) → (¬p253 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p41 G) → (p253 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1366 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p41 G) → (p300 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1369 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p41 G) → (p301 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1374 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p42 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1375 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p42 G) → (¬p259 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1376 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p42 G) → (p259 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1377 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p42 G) → (p299 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1378 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p42 G) → (p259 G) → (¬p261 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1379 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p42 G) → (p261 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1380 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p42 G) → (p300 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1381 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p42 G) → (p261 G) → (¬p263 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1382 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p42 G) → (p263 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1383 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p42 G) → (p301 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1384 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p42 G) → (p263 G) → (¬p265 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1389 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p43 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1390 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p43 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1391 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p43 G) → (¬p269 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1392 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p43 G) → (p269 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1393 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p43 G) → (p300 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1394 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p43 G) → (p269 G) → (¬p271 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1395 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p43 G) → (p271 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1396 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p43 G) → (p301 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1397 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p43 G) → (p271 G) → (¬p273 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1398 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p43 G) → (p273 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1406 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p44 G) → (¬p279 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1409 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p44 G) → (p279 G) → (¬p281 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1412 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p44 G) → (p281 G) → (¬p283 G) → (p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1416 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p45 G) → (¬p249 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1417 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p45 G) → (p249 G) → (¬p251 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1418 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p45 G) → (p251 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1419 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p45 G) → (p303 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1420 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p45 G) → (p251 G) → (¬p253 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1421 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p45 G) → (p253 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1422 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p45 G) → (p304 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1423 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p45 G) → (p253 G) → (¬p255 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1425 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p45 G) → (p305 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p46 G) → (¬p259 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1432 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p46 G) → (p259 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1433 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p46 G) → (p303 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1434 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p46 G) → (p259 G) → (¬p261 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1435 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p46 G) → (p261 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p46 G) → (p304 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1437 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p46 G) → (p261 G) → (¬p263 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1438 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p46 G) → (p263 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1439 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p46 G) → (p305 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1440 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p46 G) → (p263 G) → (¬p265 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1442 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p46 G) → (p306 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1447 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1448 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p47 G) → (¬p269 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1449 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p269 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1450 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p304 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1451 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p47 G) → (p269 G) → (¬p271 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1452 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p271 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1453 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p305 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1454 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p47 G) → (p271 G) → (¬p273 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1455 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p273 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1456 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p306 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1457 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p47 G) → (p273 G) → (¬p275 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1458 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p275 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1459 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p47 G) → (p307 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1460 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p47 G) → (p275 G) → (¬p277 G) → (p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1464 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p48 G) → (¬p279 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1467 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p48 G) → (p279 G) → (¬p281 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1470 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p48 G) → (p281 G) → (¬p283 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1473 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p48 G) → (p283 G) → (¬p285 G) → (p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1476 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p49 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1477 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p49 G) → (p259 G) → (¬p261 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1478 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p49 G) → (p261 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1479 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p49 G) → (p308 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1480 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p49 G) → (p261 G) → (¬p263 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1481 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p49 G) → (p263 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1482 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p49 G) → (p309 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1483 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p49 G) → (p263 G) → (¬p265 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1485 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p49 G) → (p310 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1488 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p49 G) → (p311 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p50 G) → (¬p269 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1492 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p269 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1493 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p308 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1494 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p50 G) → (p269 G) → (¬p271 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1495 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p271 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1496 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p309 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1497 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p50 G) → (p271 G) → (¬p273 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1498 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p273 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1499 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p310 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1500 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p50 G) → (p273 G) → (¬p275 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1501 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p275 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1502 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p311 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1503 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p50 G) → (p275 G) → (¬p277 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1505 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p50 G) → (p312 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1508 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p51 G) → (¬p279 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1511 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p51 G) → (p279 G) → (¬p281 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1514 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p51 G) → (p281 G) → (¬p283 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p51 G) → (p283 G) → (¬p285 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1520 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p51 G) → (p285 G) → (¬p287 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1522 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p52 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1523 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p52 G) → (p269 G) → (¬p271 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1525 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p52 G) → (p313 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1526 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p52 G) → (p271 G) → (¬p273 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1528 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p52 G) → (p314 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1529 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p52 G) → (p273 G) → (¬p275 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1531 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p52 G) → (p315 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1532 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p52 G) → (p275 G) → (¬p277 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1534 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p52 G) → (p316 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1537 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p53 G) → (¬p279 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1540 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p53 G) → (p279 G) → (¬p281 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1543 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p53 G) → (p281 G) → (¬p283 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1546 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p53 G) → (p283 G) → (¬p285 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1549 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p53 G) → (p285 G) → (¬p287 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1552 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p53 G) → (p287 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1557 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p54 G) → (p281 G) → (¬p283 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1560 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p54 G) → (p283 G) → (¬p285 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1563 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p54 G) → (p285 G) → (¬p287 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1566 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p54 G) → (p287 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1568 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p55 G) → (¬p226 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1569 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p55 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1582 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p56 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1583 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p56 G) → (p239 G) → (¬p241 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1585 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p56 G) → (p328 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1588 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p56 G) → (p329 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p56 G) → (p331 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1597 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p57 G) → (¬p249 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1598 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p57 G) → (p249 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1599 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p57 G) → (p328 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1600 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p57 G) → (p249 G) → (¬p251 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1601 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p57 G) → (p251 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1602 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p57 G) → (p329 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1604 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p57 G) → (p253 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1605 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p57 G) → (p330 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1608 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p57 G) → (p331 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1613 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p58 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1614 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p58 G) → (¬p259 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1615 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p58 G) → (p259 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1616 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p58 G) → (p329 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1617 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p58 G) → (p259 G) → (¬p261 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1618 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p58 G) → (p261 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1620 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p58 G) → (p261 G) → (¬p263 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1621 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p58 G) → (p263 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1623 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p58 G) → (p263 G) → (¬p265 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1628 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p59 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1629 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p59 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1630 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p59 G) → (¬p269 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1631 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p59 G) → (p269 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1632 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p59 G) → (p330 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1633 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p59 G) → (p269 G) → (¬p271 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1634 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p59 G) → (p271 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1635 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p59 G) → (p331 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1637 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p59 G) → (p273 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1645 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p60 G) → (¬p279 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1648 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p60 G) → (p279 G) → (¬p281 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1651 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p60 G) → (p281 G) → (¬p283 G) → (p332 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1655 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p61 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1656 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p61 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1659 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p61 G) → (p333 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1662 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p61 G) → (p334 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1665 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p61 G) → (p335 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1667 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p61 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1669 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p62 G) → (¬p249 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1670 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p62 G) → (p249 G) → (¬p251 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1671 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p62 G) → (p251 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1672 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p62 G) → (p333 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1673 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p62 G) → (p251 G) → (¬p253 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1674 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p62 G) → (p253 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1675 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p62 G) → (p334 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1676 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p62 G) → (p253 G) → (¬p255 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1678 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p62 G) → (p335 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1681 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p62 G) → (p336 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1684 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p63 G) → (¬p259 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1685 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p259 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1686 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p333 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1687 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p63 G) → (p259 G) → (¬p261 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1688 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p261 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1689 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p334 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1690 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p63 G) → (p261 G) → (¬p263 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1691 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p263 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1692 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p335 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1693 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p63 G) → (p263 G) → (¬p265 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p336 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1698 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p63 G) → (p337 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1700 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (¬p333 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1701 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p64 G) → (¬p269 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1702 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (p269 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1703 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (p334 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1704 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p64 G) → (p269 G) → (¬p271 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1705 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (p271 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1706 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (p335 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1707 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p64 G) → (p271 G) → (¬p273 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1708 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (p273 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1709 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (p336 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1710 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p64 G) → (p273 G) → (¬p275 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1711 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p64 G) → (p275 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1717 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p65 G) → (¬p279 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1720 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p65 G) → (p279 G) → (¬p281 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1723 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p65 G) → (p281 G) → (¬p283 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1726 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p65 G) → (p283 G) → (¬p285 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1729 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p66 G) → (¬p249 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1730 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p66 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1733 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p66 G) → (p338 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1736 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p66 G) → (p339 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1739 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p66 G) → (p340 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1741 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p66 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1742 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p66 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x07K16

