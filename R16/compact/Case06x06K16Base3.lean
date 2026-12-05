import Case06x06K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h1277 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p31 G) → (p276 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1280 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p31 G) → (p278 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1288 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p32 G) → (¬p284 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1291 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p32 G) → (p284 G) → (¬p286 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1298 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p33 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1299 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p33 G) → (p254 G) → (¬p256 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1300 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p33 G) → (p256 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1301 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p33 G) → (p303 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1302 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p33 G) → (p256 G) → (¬p258 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1304 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p33 G) → (p304 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1307 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p33 G) → (p305 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1310 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p33 G) → (p306 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1313 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p34 G) → (¬p264 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1314 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p264 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1315 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p303 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1316 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p34 G) → (p264 G) → (¬p266 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1317 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p266 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1318 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p304 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1319 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p34 G) → (p266 G) → (¬p268 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1320 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p268 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1321 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p305 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1322 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p34 G) → (p268 G) → (¬p270 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1323 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p270 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1324 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p306 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1327 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p34 G) → (p307 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1329 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1330 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p35 G) → (¬p274 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1331 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (p274 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1332 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (p304 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1333 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p35 G) → (p274 G) → (¬p276 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1334 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (p276 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1335 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (p305 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1336 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p35 G) → (p276 G) → (¬p278 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1337 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (p278 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1338 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (p306 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1339 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p35 G) → (p278 G) → (¬p280 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1340 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p35 G) → (p280 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1346 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p36 G) → (¬p284 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1349 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p36 G) → (p284 G) → (¬p286 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1352 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p36 G) → (p286 G) → (¬p288 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1355 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p36 G) → (p288 G) → (¬p290 G) → (p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1358 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p37 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1359 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p37 G) → (p264 G) → (¬p266 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1360 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p37 G) → (p266 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1361 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p37 G) → (p308 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1362 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p37 G) → (p266 G) → (¬p268 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1363 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p37 G) → (p268 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1364 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p37 G) → (p309 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1365 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p37 G) → (p268 G) → (¬p270 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1367 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p37 G) → (p310 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1373 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p38 G) → (¬p274 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1374 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p274 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1375 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p308 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1376 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p38 G) → (p274 G) → (¬p276 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1377 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p276 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1378 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p309 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1379 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p38 G) → (p276 G) → (¬p278 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1380 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p278 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1381 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p310 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1382 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p38 G) → (p278 G) → (¬p280 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1383 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p280 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1384 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p38 G) → (p311 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1385 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p38 G) → (p280 G) → (¬p282 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1390 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p39 G) → (¬p284 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1393 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p39 G) → (p284 G) → (¬p286 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1396 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p39 G) → (p286 G) → (¬p288 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1399 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p39 G) → (p288 G) → (¬p290 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1402 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p39 G) → (p290 G) → (¬p292 G) → (p312 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1404 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p40 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1405 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p40 G) → (p274 G) → (¬p276 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1407 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p40 G) → (p313 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1408 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p40 G) → (p276 G) → (¬p278 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1410 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p40 G) → (p314 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1411 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p40 G) → (p278 G) → (¬p280 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1413 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p40 G) → (p315 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1414 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p40 G) → (p280 G) → (¬p282 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1416 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p40 G) → (p316 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1418 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p40 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1419 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p41 G) → (¬p284 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1422 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p41 G) → (p284 G) → (¬p286 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1425 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p41 G) → (p286 G) → (¬p288 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1428 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p41 G) → (p288 G) → (¬p290 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1431 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p41 G) → (p290 G) → (¬p292 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1434 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p41 G) → (p292 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1436 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p42 G) → (p284 G) → (¬p286 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1439 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p42 G) → (p286 G) → (¬p288 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1442 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p42 G) → (p288 G) → (¬p290 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1445 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p42 G) → (p290 G) → (¬p292 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1448 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p42 G) → (p292 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1450 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p43 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1451 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p43 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1454 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p43 G) → (p328 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1462 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p43 G) → (p331 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1464 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p44 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1465 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p44 G) → (p254 G) → (¬p256 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1466 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p44 G) → (p256 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1467 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p44 G) → (p328 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1468 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p44 G) → (p256 G) → (¬p258 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1470 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p44 G) → (p329 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1473 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p44 G) → (p330 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1476 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p44 G) → (p331 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1479 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p45 G) → (¬p264 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1480 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p45 G) → (p264 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1481 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p45 G) → (p328 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1482 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p45 G) → (p264 G) → (¬p266 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1483 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p45 G) → (p266 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1484 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p45 G) → (p329 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1485 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p45 G) → (p266 G) → (¬p268 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1486 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p45 G) → (p268 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1487 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p45 G) → (p330 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1489 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p45 G) → (p270 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1495 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p46 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1496 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p46 G) → (¬p274 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1497 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p46 G) → (p274 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1498 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p46 G) → (p329 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1499 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p46 G) → (p274 G) → (¬p276 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1500 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p46 G) → (p276 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1502 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p46 G) → (p276 G) → (¬p278 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1503 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p46 G) → (p278 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1505 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p46 G) → (p278 G) → (¬p280 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1512 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p47 G) → (¬p284 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1515 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p47 G) → (p284 G) → (¬p286 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1518 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p47 G) → (p286 G) → (¬p288 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1521 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p47 G) → (p288 G) → (¬p290 G) → (p332 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1524 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p48 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1525 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p48 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1528 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p48 G) → (p333 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1531 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p48 G) → (p334 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1534 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p48 G) → (p335 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1536 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p48 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1538 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p49 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1539 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p49 G) → (p264 G) → (¬p266 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1540 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p49 G) → (p266 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1541 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p49 G) → (p333 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1542 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p49 G) → (p266 G) → (¬p268 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1544 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p49 G) → (p334 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1545 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p49 G) → (p268 G) → (¬p270 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1547 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p49 G) → (p335 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1552 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p49 G) → (p337 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1553 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p50 G) → (¬p274 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1554 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p274 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1555 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p333 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1556 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p50 G) → (p274 G) → (¬p276 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1557 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p276 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1558 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p334 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1559 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p50 G) → (p276 G) → (¬p278 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1560 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p278 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1561 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p335 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1562 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p50 G) → (p278 G) → (¬p280 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1563 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p280 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1564 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p336 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1565 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p50 G) → (p280 G) → (¬p282 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1567 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p50 G) → (p337 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1570 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p51 G) → (¬p284 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1573 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p51 G) → (p284 G) → (¬p286 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1576 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p51 G) → (p286 G) → (¬p288 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1579 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p51 G) → (p288 G) → (¬p290 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1582 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p51 G) → (p290 G) → (¬p292 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1584 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p52 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1585 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p52 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1588 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p52 G) → (p338 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1591 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p52 G) → (p339 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1594 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p52 G) → (p340 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1596 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p52 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1597 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p52 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1598 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1599 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p53 G) → (p274 G) → (¬p276 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1600 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p276 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1601 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p338 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1602 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p53 G) → (p276 G) → (¬p278 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1603 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p278 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1604 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p339 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1605 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p53 G) → (p278 G) → (¬p280 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1606 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p280 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1607 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p340 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1608 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p53 G) → (p280 G) → (¬p282 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1610 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p341 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1612 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p53 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1613 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p54 G) → (¬p284 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1616 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p54 G) → (p284 G) → (¬p286 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1619 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p54 G) → (p286 G) → (¬p288 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1622 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p54 G) → (p288 G) → (¬p290 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1625 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p54 G) → (p290 G) → (¬p292 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1628 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p54 G) → (p292 G) → (p342 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1629 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p55 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1630 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p55 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1633 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p55 G) → (p343 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1634 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p55 G) → (p278 G) → (¬p280 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1636 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p55 G) → (p344 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1637 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p55 G) → (p280 G) → (¬p282 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1639 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p55 G) → (p345 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1641 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p55 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1642 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p55 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1644 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p56 G) → (p284 G) → (¬p286 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1647 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p56 G) → (p286 G) → (¬p288 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1650 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p56 G) → (p288 G) → (¬p290 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1653 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p56 G) → (p290 G) → (¬p292 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1656 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p56 G) → (p292 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1660 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p57 G) → (p286 G) → (¬p288 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h1663 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p57 G) → (p288 G) → (¬p290 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1666 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p57 G) → (p290 G) → (¬p292 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1669 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p57 G) → (p292 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1672 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p58 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=4) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1673 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p58 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1674 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p58 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1677 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p58 G) → (p358 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p58 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1685 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p59 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1686 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p59 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1689 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p59 G) → (p358 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1695 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p59 G) → (p360 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p59 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1699 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p60 G) → (¬p264 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1700 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p60 G) → (p264 G) → (¬p266 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1701 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p60 G) → (p266 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1702 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p60 G) → (p358 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1703 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p60 G) → (p266 G) → (¬p268 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p60 G) → (p268 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1705 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p60 G) → (p359 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1707 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p60 G) → (p270 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1711 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p60 G) → (p361 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1714 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p61 G) → (¬p274 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1715 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p61 G) → (p274 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1716 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p61 G) → (p358 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1717 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p61 G) → (p274 G) → (¬p276 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1718 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p61 G) → (p276 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1719 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p61 G) → (p359 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1720 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p61 G) → (p276 G) → (¬p278 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1721 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p61 G) → (p278 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1722 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p61 G) → (p360 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1725 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p61 G) → (p361 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1731 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p62 G) → (¬p284 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1734 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p62 G) → (p284 G) → (¬p286 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1737 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p62 G) → (p286 G) → (¬p288 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1740 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p62 G) → (p288 G) → (¬p290 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1745 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p63 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1746 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p63 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1747 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p63 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1750 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p63 G) → (p363 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1753 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p63 G) → (p364 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

end Green28R16.Case06x06K16

