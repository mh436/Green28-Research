import Case04x08K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h1302 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p256 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1303 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p245 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1304 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p36 G) → (p256 G) → (¬p258 G) → (p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1308 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p37 G) → (¬p260 G) → (p237 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1311 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p37 G) → (p260 G) → (¬p262 G) → (p239 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1314 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p37 G) → (p262 G) → (¬p264 G) → (p241 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1317 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p37 G) → (p264 G) → (¬p266 G) → (p243 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1320 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p37 G) → (p266 G) → (¬p268 G) → (p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1323 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p38 G) → (¬p248 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1324 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p248 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1325 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1326 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p38 G) → (p248 G) → (¬p250 G) → (p247 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1327 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p250 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1328 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1329 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p38 G) → (p250 G) → (¬p252 G) → (p249 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1330 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p252 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1331 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1332 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p38 G) → (p252 G) → (¬p254 G) → (p251 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1333 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p254 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1334 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1335 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p38 G) → (p254 G) → (¬p256 G) → (p253 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1336 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p256 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1337 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1338 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p38 G) → (p256 G) → (¬p258 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1339 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p258 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1340 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p38 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1343 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p39 G) → (¬p260 G) → (p247 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1346 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p39 G) → (p260 G) → (¬p262 G) → (p249 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1349 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p39 G) → (p262 G) → (¬p264 G) → (p251 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1352 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p39 G) → (p264 G) → (¬p266 G) → (p253 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1355 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p39 G) → (p266 G) → (¬p268 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1358 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p39 G) → (p268 G) → (¬p270 G) → (p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1360 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p40 G) → (¬p260 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1363 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p40 G) → (p260 G) → (¬p262 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1366 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p40 G) → (p262 G) → (¬p264 G) → (p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1369 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p40 G) → (p264 G) → (¬p266 G) → (p263 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1372 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p40 G) → (p266 G) → (¬p268 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1375 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p40 G) → (p268 G) → (¬p270 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1378 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p40 G) → (p270 G) → (p269 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1379 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p41 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1380 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p41 G) → (p184 G) → (¬p187 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1382 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p41 G) → (p277 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1385 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p41 G) → (p278 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1388 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p41 G) → (p279 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1391 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p41 G) → (p280 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1397 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p42 G) → (¬p200 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1398 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p42 G) → (p200 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1399 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p42 G) → (p277 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1400 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p42 G) → (p200 G) → (¬p202 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1401 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p42 G) → (p202 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1402 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p42 G) → (p278 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1403 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p42 G) → (p202 G) → (¬p204 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1404 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p42 G) → (p204 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1405 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p42 G) → (p279 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1406 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p42 G) → (p204 G) → (¬p206 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1408 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p42 G) → (p280 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1416 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1417 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p43 G) → (¬p212 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1418 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p212 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1419 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p278 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1420 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p43 G) → (p212 G) → (¬p214 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1421 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p214 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1422 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p279 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1423 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p43 G) → (p214 G) → (¬p216 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1424 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p216 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1425 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p280 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1427 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p218 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1430 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p43 G) → (p220 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1434 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1435 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1436 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p44 G) → (¬p224 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1437 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p224 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1438 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p279 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1439 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p44 G) → (p224 G) → (¬p226 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1440 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p226 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1441 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p280 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1442 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p44 G) → (p226 G) → (¬p228 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1443 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p228 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1444 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p281 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1446 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p230 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1447 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p282 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1449 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p44 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1451 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p45 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1452 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p45 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1453 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p45 G) → (¬p279 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1454 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p45 G) → (¬p236 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1455 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p45 G) → (p236 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1458 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p45 G) → (p238 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1460 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p45 G) → (p238 G) → (¬p240 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1461 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p45 G) → (p240 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1464 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p45 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1468 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p46 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1469 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p46 G) → (¬p279 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1470 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p46 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1471 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p46 G) → (¬p248 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1472 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p46 G) → (p248 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1475 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p46 G) → (p250 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1478 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p46 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1496 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p48 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1497 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p48 G) → (p200 G) → (¬p202 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1499 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p48 G) → (p283 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1500 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p48 G) → (p202 G) → (¬p204 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1501 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p48 G) → (p204 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1502 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p48 G) → (p284 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1505 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p48 G) → (p285 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1508 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p48 G) → (p286 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1511 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p48 G) → (p287 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1514 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p49 G) → (¬p212 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1515 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p212 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1516 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p283 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1517 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p49 G) → (p212 G) → (¬p214 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1518 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p214 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1519 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p284 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1520 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p49 G) → (p214 G) → (¬p216 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1521 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p216 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1522 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p285 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1523 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p49 G) → (p216 G) → (¬p218 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1524 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p218 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1525 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p286 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1527 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p220 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1528 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p287 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1530 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p49 G) → (p222 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1533 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1534 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p50 G) → (¬p224 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1535 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p224 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1536 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p284 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1537 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p50 G) → (p224 G) → (¬p226 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1538 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p226 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1539 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p285 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1540 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p50 G) → (p226 G) → (¬p228 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1541 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p228 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1542 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p286 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1543 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p50 G) → (p228 G) → (¬p230 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1544 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p230 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1545 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p287 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1547 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p232 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1550 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p50 G) → (p234 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1551 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1552 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (¬p284 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1553 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p51 G) → (¬p236 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1554 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p236 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1555 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p285 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1556 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p51 G) → (p236 G) → (¬p238 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1557 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p238 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1558 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p286 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1559 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p51 G) → (p238 G) → (¬p240 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1560 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p240 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1561 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p287 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1562 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p51 G) → (p240 G) → (¬p242 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1563 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p242 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1564 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p288 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1566 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p51 G) → (p244 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1568 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1569 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (¬p284 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1570 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1571 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p52 G) → (¬p248 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1572 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p248 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1573 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p286 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1574 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p52 G) → (p248 G) → (¬p250 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1575 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p250 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1576 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p287 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1577 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p52 G) → (p250 G) → (¬p252 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1578 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p252 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1579 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p288 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1581 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1582 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p52 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1588 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p53 G) → (¬p260 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1591 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p53 G) → (p260 G) → (¬p262 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1594 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p53 G) → (p262 G) → (¬p264 G) → (p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1599 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1600 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p54 G) → (p212 G) → (¬p214 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1602 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (p289 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1603 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p54 G) → (p214 G) → (¬p216 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1605 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (p290 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1606 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p54 G) → (p216 G) → (¬p218 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1607 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (p218 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1608 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (p291 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1611 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (p292 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1612 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p54 G) → (p220 G) → (¬p222 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1614 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (p293 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1616 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p54 G) → (p294 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1617 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p55 G) → (¬p224 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1618 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p224 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1619 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p289 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1620 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p55 G) → (p224 G) → (¬p226 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1621 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p226 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1622 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p290 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1623 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p55 G) → (p226 G) → (¬p228 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1624 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p228 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1625 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p291 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1626 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p55 G) → (p228 G) → (¬p230 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1627 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p230 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1628 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p292 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1629 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p55 G) → (p230 G) → (¬p232 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1631 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p293 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1634 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p55 G) → (p294 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1636 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1637 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p56 G) → (¬p236 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1638 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p236 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1639 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p290 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1640 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p56 G) → (p236 G) → (¬p238 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1641 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p238 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1642 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p291 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1643 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p56 G) → (p238 G) → (¬p240 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1644 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p240 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1645 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p292 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1646 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p56 G) → (p240 G) → (¬p242 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1647 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p242 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1648 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p293 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1649 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p56 G) → (p242 G) → (¬p244 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1650 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p244 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1651 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p294 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1653 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p56 G) → (p246 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1654 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1655 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1656 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p57 G) → (¬p248 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1657 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p248 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1658 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p291 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1659 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p57 G) → (p248 G) → (¬p250 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1660 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p250 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1661 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p292 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1662 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p57 G) → (p250 G) → (¬p252 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1663 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p252 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1664 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p293 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1665 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p57 G) → (p252 G) → (¬p254 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1666 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p254 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1667 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p294 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1669 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p57 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1674 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p58 G) → (¬p260 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1677 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p58 G) → (p260 G) → (¬p262 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1680 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p58 G) → (p262 G) → (¬p264 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1683 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p58 G) → (p264 G) → (¬p266 G) → (p294 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1687 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1690 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p295 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1691 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p59 G) → (p226 G) → (¬p228 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1692 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p228 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1693 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p296 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1694 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p59 G) → (p228 G) → (¬p230 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p230 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1696 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p297 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

end Green28R16.Case04x08K17

