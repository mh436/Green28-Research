import Case05x08K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h1215 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p16 G) → (¬p320 G) → (p299 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1216 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p16 G) → (p320 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1227 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p17 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1228 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p17 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1229 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p17 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1231 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p17 G) → (p330 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1234 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p17 G) → (p332 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1237 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p17 G) → (p334 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1241 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p18 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1243 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p18 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1245 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p18 G) → (p340 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1248 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p18 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1256 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p19 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1258 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p19 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1274 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p21 G) → (¬p310 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1275 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p21 G) → (p310 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1276 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p21 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1277 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p21 G) → (p310 G) → (¬p312 G) → (p309 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1278 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p21 G) → (p312 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1279 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p21 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1280 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p21 G) → (p312 G) → (¬p314 G) → (p311 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1281 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p21 G) → (p314 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1282 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p21 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p21 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1290 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p22 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1291 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p22 G) → (¬p320 G) → (p309 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1292 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p22 G) → (p320 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1293 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p22 G) → (p311 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1294 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p22 G) → (p320 G) → (¬p322 G) → (p311 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1295 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p22 G) → (p322 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1298 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p22 G) → (p324 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1305 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p23 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1306 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p23 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1307 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p23 G) → (¬p330 G) → (p311 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1308 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p23 G) → (p330 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1311 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p23 G) → (p332 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1314 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p23 G) → (p334 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1319 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p24 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1320 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p24 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1321 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p24 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1323 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p24 G) → (p340 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1326 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p24 G) → (p342 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1329 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p24 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1333 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p25 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1334 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p25 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1335 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p25 G) → (¬p315 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1337 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p25 G) → (p350 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1340 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p25 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1341 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p25 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1355 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p27 G) → (¬p320 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1356 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p27 G) → (p320 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1357 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p27 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1358 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p27 G) → (p320 G) → (¬p322 G) → (p319 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1360 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p27 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1361 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p27 G) → (p322 G) → (¬p324 G) → (p321 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1363 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p27 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1364 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p27 G) → (p324 G) → (¬p326 G) → (p323 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1371 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p28 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1372 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p28 G) → (¬p330 G) → (p319 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1373 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p28 G) → (p330 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1374 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p28 G) → (p321 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1375 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p28 G) → (p330 G) → (¬p332 G) → (p321 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1376 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p28 G) → (p332 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1377 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p28 G) → (p323 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1378 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p28 G) → (p332 G) → (¬p334 G) → (p323 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1379 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p28 G) → (p334 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1380 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p28 G) → (p325 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1386 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p29 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1387 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p29 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1388 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p29 G) → (¬p340 G) → (p321 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1389 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p29 G) → (p340 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1391 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p29 G) → (p340 G) → (¬p342 G) → (p323 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1392 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p29 G) → (p342 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1394 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p29 G) → (p342 G) → (¬p344 G) → (p325 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1395 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p29 G) → (p344 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1400 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p30 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1401 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p30 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1402 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p30 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1404 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p30 G) → (p350 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1407 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p30 G) → (p352 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1410 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p30 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1417 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p31 G) → (¬p360 G) → (p325 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1425 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p32 G) → (¬p330 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1426 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p32 G) → (p330 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1427 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p32 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1428 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p32 G) → (p330 G) → (¬p332 G) → (p329 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1429 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p32 G) → (p332 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1430 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p32 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p32 G) → (p332 G) → (¬p334 G) → (p331 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1432 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p32 G) → (p334 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1433 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p32 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1434 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p32 G) → (p334 G) → (¬p336 G) → (p333 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1436 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p32 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1441 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p33 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1442 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p33 G) → (¬p340 G) → (p329 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1443 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p33 G) → (p340 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1444 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p33 G) → (p331 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1445 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p33 G) → (p340 G) → (¬p342 G) → (p331 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1446 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p33 G) → (p342 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1447 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p33 G) → (p333 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1448 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p33 G) → (p342 G) → (¬p344 G) → (p333 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1449 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p33 G) → (p344 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1450 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p33 G) → (p335 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1451 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p33 G) → (p344 G) → (¬p346 G) → (p335 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1456 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p34 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1457 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p34 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1459 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p34 G) → (p350 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1460 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p34 G) → (p333 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1461 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p34 G) → (p350 G) → (¬p352 G) → (p333 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1462 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p34 G) → (p352 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1464 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p34 G) → (p352 G) → (¬p354 G) → (p335 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1465 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p34 G) → (p354 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1466 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p34 G) → (p337 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1473 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p35 G) → (¬p360 G) → (p333 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1476 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p35 G) → (p360 G) → (¬p362 G) → (p335 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1479 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p35 G) → (p362 G) → (¬p364 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1483 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p36 G) → (¬p340 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1484 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p340 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1485 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1486 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p36 G) → (p340 G) → (¬p342 G) → (p339 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1487 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p342 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1488 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1489 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p36 G) → (p342 G) → (¬p344 G) → (p341 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1490 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p344 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1491 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1492 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p36 G) → (p344 G) → (¬p346 G) → (p343 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1493 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p346 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1494 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p36 G) → (p346 G) → (¬p348 G) → (p345 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1497 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p36 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1499 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (¬p339 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1500 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p37 G) → (¬p350 G) → (p339 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1501 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (p350 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1502 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (p341 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1503 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p37 G) → (p350 G) → (¬p352 G) → (p341 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1504 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (p352 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1505 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (p343 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1506 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p37 G) → (p352 G) → (¬p354 G) → (p343 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1507 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (p354 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1508 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (p345 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1509 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p37 G) → (p354 G) → (¬p356 G) → (p345 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1510 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p37 G) → (p356 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1516 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p38 G) → (¬p360 G) → (p341 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1519 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p38 G) → (p360 G) → (¬p362 G) → (p343 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1522 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p38 G) → (p362 G) → (¬p364 G) → (p345 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1525 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p38 G) → (p364 G) → (¬p366 G) → (p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1528 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p39 G) → (¬p350 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1529 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p39 G) → (p350 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1531 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p39 G) → (p350 G) → (¬p352 G) → (p349 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1532 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p39 G) → (p352 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1533 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p39 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1534 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p39 G) → (p352 G) → (¬p354 G) → (p351 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1535 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p39 G) → (p354 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1536 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p39 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1537 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p39 G) → (p354 G) → (¬p356 G) → (p353 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1539 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p39 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1540 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p39 G) → (p356 G) → (¬p358 G) → (p355 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p39 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1545 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p40 G) → (¬p360 G) → (p349 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1548 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p40 G) → (p360 G) → (¬p362 G) → (p351 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1551 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p40 G) → (p362 G) → (¬p364 G) → (p353 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1554 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p40 G) → (p364 G) → (¬p366 G) → (p355 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1557 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p40 G) → (p366 G) → (¬p368 G) → (p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1559 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p41 G) → (¬p360 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1562 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p41 G) → (p360 G) → (¬p362 G) → (p359 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1565 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p41 G) → (p362 G) → (¬p364 G) → (p361 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1568 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p41 G) → (p364 G) → (¬p366 G) → (p363 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1571 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p41 G) → (p366 G) → (¬p368 G) → (p365 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1574 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p41 G) → (p368 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1575 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p42 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1576 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p42 G) → (p297 G) → (¬p300 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1578 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p42 G) → (p374 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1589 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p42 G) → (p378 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1590 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p43 G) → (¬p310 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1591 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p43 G) → (p310 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1592 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p43 G) → (p374 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1593 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p43 G) → (p310 G) → (¬p312 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1594 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p43 G) → (p312 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1595 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p43 G) → (p375 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1596 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p43 G) → (p312 G) → (¬p314 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1598 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p43 G) → (p376 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1606 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p44 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1607 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p44 G) → (¬p320 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1608 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p44 G) → (p320 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1610 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p44 G) → (p320 G) → (¬p322 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1611 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p44 G) → (p322 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1614 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p44 G) → (p324 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1621 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p45 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1622 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p45 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1623 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p45 G) → (¬p330 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1624 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p45 G) → (p330 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1627 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p45 G) → (p332 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1630 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p45 G) → (p334 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1636 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p46 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1637 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p46 G) → (¬p376 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1638 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p46 G) → (¬p340 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1639 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p46 G) → (p340 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1642 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p46 G) → (p342 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1645 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p46 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1649 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p47 G) → (¬p375 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1651 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p47 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1653 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p47 G) → (p350 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1657 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p47 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1671 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p49 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1672 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p49 G) → (p310 G) → (¬p312 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1673 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p49 G) → (p312 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1674 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p49 G) → (p379 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1675 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p49 G) → (p312 G) → (¬p314 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1677 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p49 G) → (p380 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1678 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p49 G) → (p314 G) → (¬p316 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1680 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p49 G) → (p381 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1686 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p50 G) → (¬p320 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1687 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p50 G) → (p320 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1688 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p50 G) → (p379 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1689 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p50 G) → (p320 G) → (¬p322 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1690 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p50 G) → (p322 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1691 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p50 G) → (p380 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1692 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p50 G) → (p322 G) → (¬p324 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1693 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p50 G) → (p324 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1694 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p50 G) → (p381 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1702 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1703 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p51 G) → (¬p330 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1704 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (p330 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1705 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (p380 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1706 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p51 G) → (p330 G) → (¬p332 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1707 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (p332 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1708 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (p381 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1709 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p51 G) → (p332 G) → (¬p334 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1710 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (p334 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1711 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (p382 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1713 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p51 G) → (p336 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1717 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p52 G) → (¬p379 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1718 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p52 G) → (¬p380 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1719 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p52 G) → (¬p340 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1720 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p52 G) → (p340 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1721 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p52 G) → (p381 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1722 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p52 G) → (p340 G) → (¬p342 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1723 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p52 G) → (p342 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1725 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p52 G) → (p342 G) → (¬p344 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1726 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p52 G) → (p344 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

end Green28R16.Case05x08K17

