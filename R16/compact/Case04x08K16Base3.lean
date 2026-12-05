import Case04x08K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K16

theorem h1233 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p42 G) → (p197 G) → (¬p199 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1234 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p42 G) → (p199 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1235 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p42 G) → (p262 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1238 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p42 G) → (p263 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1241 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p42 G) → (p264 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1246 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p43 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1247 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p43 G) → (¬p207 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1248 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p43 G) → (p207 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1249 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p43 G) → (p262 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p43 G) → (p209 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1261 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p44 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1262 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p44 G) → (¬p262 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1263 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p44 G) → (¬p217 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1264 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p44 G) → (p217 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1267 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p44 G) → (p219 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1270 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p44 G) → (p221 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1276 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p45 G) → (¬p262 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1277 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p45 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1279 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p45 G) → (p227 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1282 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p45 G) → (p229 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1285 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p45 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1291 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p46 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1293 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p46 G) → (p237 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1296 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p46 G) → (p239 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1311 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p48 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1314 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p48 G) → (p266 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1317 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p48 G) → (p267 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1320 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p48 G) → (p268 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1326 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p49 G) → (¬p207 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1327 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p49 G) → (p207 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1328 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p49 G) → (p266 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1329 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p49 G) → (p207 G) → (¬p209 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1330 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p49 G) → (p209 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1331 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p49 G) → (p267 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1332 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p49 G) → (p209 G) → (¬p211 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1333 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p49 G) → (p211 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1334 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p49 G) → (p268 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1342 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p50 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1343 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p50 G) → (¬p217 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1344 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p50 G) → (p217 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1345 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p50 G) → (p267 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1346 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p50 G) → (p217 G) → (¬p219 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1347 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p50 G) → (p219 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1348 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p50 G) → (p268 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1349 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p50 G) → (p219 G) → (¬p221 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1350 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p50 G) → (p221 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1351 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p50 G) → (p269 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1358 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p51 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1359 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p51 G) → (¬p227 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1360 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p51 G) → (p227 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1361 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p51 G) → (p268 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1362 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p51 G) → (p227 G) → (¬p229 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1363 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p51 G) → (p229 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1364 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p51 G) → (p269 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1365 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p51 G) → (p229 G) → (¬p231 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1366 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p51 G) → (p231 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1373 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p52 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1374 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p52 G) → (¬p237 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1375 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p52 G) → (p237 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1378 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p52 G) → (p239 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1381 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p52 G) → (p241 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1388 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p53 G) → (¬p247 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1391 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p53 G) → (p247 G) → (¬p249 G) → (p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1396 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p54 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1399 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p54 G) → (p271 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1400 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p54 G) → (p209 G) → (¬p211 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1401 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p54 G) → (p211 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1402 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p54 G) → (p272 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1405 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p54 G) → (p273 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1408 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p54 G) → (p274 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1411 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p55 G) → (¬p217 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1412 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p217 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1413 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p271 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1414 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p55 G) → (p217 G) → (¬p219 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1415 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p219 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1416 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p272 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1417 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p55 G) → (p219 G) → (¬p221 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1418 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p221 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1419 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p273 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1420 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p55 G) → (p221 G) → (¬p223 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1421 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p223 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1422 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p274 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1423 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p55 G) → (p223 G) → (¬p225 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1425 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p55 G) → (p275 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1427 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (¬p271 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1428 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p56 G) → (¬p227 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1429 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (p227 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1430 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (p272 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p56 G) → (p227 G) → (¬p229 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1432 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (p229 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1433 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (p273 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1434 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p56 G) → (p229 G) → (¬p231 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1435 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (p231 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (p274 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1437 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p56 G) → (p231 G) → (¬p233 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1438 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p56 G) → (p233 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1443 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p57 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1444 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p57 G) → (¬p237 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1445 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p57 G) → (p237 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1447 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p57 G) → (p237 G) → (¬p239 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1448 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p57 G) → (p239 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1449 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p57 G) → (p274 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1450 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p57 G) → (p239 G) → (¬p241 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1451 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p57 G) → (p241 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1452 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p57 G) → (p275 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1459 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p58 G) → (¬p247 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1462 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p58 G) → (p247 G) → (¬p249 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1465 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p58 G) → (p249 G) → (¬p251 G) → (p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1469 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1470 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p59 G) → (p217 G) → (¬p219 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1471 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p219 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1472 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p276 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1473 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p59 G) → (p219 G) → (¬p221 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1474 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p221 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1475 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p277 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1476 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p59 G) → (p221 G) → (¬p223 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1477 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p223 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1478 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p278 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1481 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p279 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1483 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p59 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1485 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p227 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1486 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p276 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1487 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p60 G) → (p227 G) → (¬p229 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1488 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p229 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1489 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p277 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1490 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p60 G) → (p229 G) → (¬p231 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1491 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p231 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1492 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p278 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1493 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p60 G) → (p231 G) → (¬p233 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1494 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p233 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1495 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p60 G) → (p279 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1496 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p60 G) → (p233 G) → (¬p235 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1501 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p61 G) → (¬p237 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1502 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p237 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1503 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p277 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1504 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p61 G) → (p237 G) → (¬p239 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1505 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p239 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1506 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p278 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1507 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p61 G) → (p239 G) → (¬p241 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1508 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p241 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1509 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p279 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1510 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p61 G) → (p241 G) → (¬p243 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1511 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p243 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1514 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p61 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1517 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p62 G) → (¬p247 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1520 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p62 G) → (p247 G) → (¬p249 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1523 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p62 G) → (p249 G) → (¬p251 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1526 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p62 G) → (p251 G) → (¬p253 G) → (p280 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1529 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (¬p227 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1530 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p63 G) → (p227 G) → (¬p229 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1531 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p229 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1532 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p281 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1533 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p63 G) → (p229 G) → (¬p231 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1534 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p231 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1535 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p282 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1536 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p63 G) → (p231 G) → (¬p233 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1537 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p233 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1538 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p283 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1539 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p63 G) → (p233 G) → (¬p235 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1540 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p235 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1541 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p63 G) → (p284 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1545 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p237 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1546 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p281 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1548 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p239 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1549 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p282 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1550 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p64 G) → (p239 G) → (¬p241 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1551 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p241 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1552 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p283 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1553 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p64 G) → (p241 G) → (¬p243 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p243 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1555 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p64 G) → (p284 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1561 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p65 G) → (¬p247 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1564 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p65 G) → (p247 G) → (¬p249 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1567 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p65 G) → (p249 G) → (¬p251 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1570 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p65 G) → (p251 G) → (¬p253 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1573 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p65 G) → (p253 G) → (¬p255 G) → (p285 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1575 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p66 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1578 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p66 G) → (p286 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1579 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p66 G) → (p239 G) → (¬p241 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1581 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p66 G) → (p287 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1582 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p66 G) → (p241 G) → (¬p243 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1583 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p66 G) → (p243 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1584 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p66 G) → (p288 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1587 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p66 G) → (p289 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1589 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p66 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1596 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p67 G) → (p249 G) → (¬p251 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1599 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p67 G) → (p251 G) → (¬p253 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1602 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p67 G) → (p253 G) → (¬p255 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1605 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p67 G) → (p255 G) → (p290 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1616 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p68 G) → (p253 G) → (¬p255 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1619 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p68 G) → (p255 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1636 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p70 G) → (p197 G) → (¬p199 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1650 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p71 G) → (¬p207 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1653 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p71 G) → (p207 G) → (¬p209 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1656 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p71 G) → (p209 G) → (¬p211 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1667 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p72 G) → (¬p217 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1670 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p72 G) → (p217 G) → (¬p219 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1673 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p72 G) → (p219 G) → (¬p221 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1676 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p72 G) → (p221 G) → (¬p223 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1683 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p73 G) → (¬p227 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1686 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p73 G) → (p227 G) → (¬p229 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1689 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p73 G) → (p229 G) → (¬p231 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1698 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p74 G) → (¬p237 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1701 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p74 G) → (p237 G) → (¬p239 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p74 G) → (p239 G) → (¬p241 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1712 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p75 G) → (¬p247 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1715 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p75 G) → (p247 G) → (¬p249 G) → (p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1720 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p76 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1721 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p76 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1724 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p76 G) → (p306 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1727 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p76 G) → (p307 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1730 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p76 G) → (p308 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1732 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p76 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1733 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p76 G) → (p310 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1734 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p77 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1737 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p77 G) → (p306 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1738 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p77 G) → (p209 G) → (¬p211 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1739 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p77 G) → (p211 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1740 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p77 G) → (p307 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1741 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p77 G) → (p211 G) → (¬p213 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1743 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p77 G) → (p308 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1746 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p77 G) → (p309 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1748 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p77 G) → (p310 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1751 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p306 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1752 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p78 G) → (p217 G) → (¬p219 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1753 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p219 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1754 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p307 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1755 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p78 G) → (p219 G) → (¬p221 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1756 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p221 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1757 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p308 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1758 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p78 G) → (p221 G) → (¬p223 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1759 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p223 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1760 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p309 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1761 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p78 G) → (p223 G) → (¬p225 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1763 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p78 G) → (p310 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1767 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p227 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p307 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1769 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p79 G) → (p227 G) → (¬p229 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p229 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p79 G) → (p308 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

end Green28R16.Case04x08K16

