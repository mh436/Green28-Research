import Case05x08K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K16

theorem h1230 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p27 G) → (p317 G) → (¬p319 G) → (p316 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1237 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p28 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1238 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p28 G) → (¬p323 G) → (p314 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1239 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p28 G) → (p323 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1240 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p28 G) → (p316 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1241 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p28 G) → (p323 G) → (¬p325 G) → (p316 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1242 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p28 G) → (p325 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1243 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p28 G) → (p318 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1244 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p28 G) → (p325 G) → (¬p327 G) → (p318 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1245 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p28 G) → (p327 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1248 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p28 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1250 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p29 G) → (¬p316 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1251 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p29 G) → (¬p331 G) → (p316 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1252 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p29 G) → (p331 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1254 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p29 G) → (p331 G) → (¬p333 G) → (p318 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1262 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p30 G) → (¬p318 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1264 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p30 G) → (p339 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1279 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p32 G) → (¬p323 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1280 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p32 G) → (p323 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1281 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p32 G) → (p322 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p32 G) → (p323 G) → (¬p325 G) → (p322 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1283 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p32 G) → (p325 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1284 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p32 G) → (p324 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p32 G) → (p325 G) → (¬p327 G) → (p324 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1286 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p32 G) → (p327 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1287 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p32 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1290 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p32 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1292 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p33 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1293 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p33 G) → (¬p331 G) → (p322 G) → (¬p324 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1294 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p33 G) → (p331 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1296 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p33 G) → (p331 G) → (¬p333 G) → (p324 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1297 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p33 G) → (p333 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1299 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p33 G) → (p333 G) → (¬p335 G) → (p326 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1318 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p35 G) → (¬p347 G) → (p326 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1321 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p35 G) → (p347 G) → (¬p349 G) → (p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1325 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p36 G) → (¬p331 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1326 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p36 G) → (p331 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1327 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p36 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1328 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p36 G) → (p331 G) → (¬p333 G) → (p330 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1329 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p36 G) → (p333 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1330 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p36 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1331 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p36 G) → (p333 G) → (¬p335 G) → (p332 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1333 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p36 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1334 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p36 G) → (p335 G) → (¬p337 G) → (p334 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1337 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p36 G) → (p337 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1339 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p37 G) → (¬p339 G) → (p330 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1341 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p37 G) → (p332 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1342 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p37 G) → (p339 G) → (¬p341 G) → (p332 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1343 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p37 G) → (p341 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1345 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p37 G) → (p341 G) → (¬p343 G) → (p334 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1346 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p37 G) → (p343 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1352 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p38 G) → (¬p347 G) → (p332 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1355 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p38 G) → (p347 G) → (¬p349 G) → (p334 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1358 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p38 G) → (p349 G) → (¬p351 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1361 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p39 G) → (¬p339 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1363 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p39 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1364 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p39 G) → (p339 G) → (¬p341 G) → (p338 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1366 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p39 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1367 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p39 G) → (p341 G) → (¬p343 G) → (p340 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1369 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p39 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1375 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p40 G) → (¬p347 G) → (p338 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1378 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p40 G) → (p347 G) → (¬p349 G) → (p340 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1381 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p40 G) → (p349 G) → (¬p351 G) → (p342 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1384 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p40 G) → (p351 G) → (¬p353 G) → (p344 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1386 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p41 G) → (¬p347 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1389 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p41 G) → (p347 G) → (¬p349 G) → (p346 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1392 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p41 G) → (p349 G) → (¬p351 G) → (p348 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1395 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p41 G) → (p351 G) → (¬p353 G) → (p350 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1398 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p41 G) → (p353 G) → (p352 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1399 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p42 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1411 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p43 G) → (¬p307 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1412 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p43 G) → (p307 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1413 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p43 G) → (p358 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1424 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p44 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1426 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p44 G) → (p315 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p45 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1437 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p45 G) → (¬p359 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1439 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p45 G) → (p323 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1449 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p46 G) → (¬p360 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1475 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p49 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1476 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p49 G) → (p307 G) → (¬p309 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1478 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p49 G) → (p362 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1481 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p49 G) → (p363 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1487 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p50 G) → (¬p315 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1488 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p50 G) → (p315 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1489 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p50 G) → (p362 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1490 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p50 G) → (p315 G) → (¬p317 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1491 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p50 G) → (p317 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1492 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p50 G) → (p363 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1493 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p50 G) → (p317 G) → (¬p319 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1495 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p50 G) → (p364 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1500 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p51 G) → (¬p362 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1501 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p51 G) → (¬p323 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1502 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p51 G) → (p323 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1503 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p51 G) → (p363 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1504 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p51 G) → (p323 G) → (¬p325 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1505 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p51 G) → (p325 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1506 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p51 G) → (p364 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1513 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p52 G) → (¬p363 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1514 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p52 G) → (¬p331 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1517 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p52 G) → (p331 G) → (¬p333 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1518 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p52 G) → (p333 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1527 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p53 G) → (p339 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1542 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p55 G) → (¬p315 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1543 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p55 G) → (p315 G) → (¬p317 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1545 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p55 G) → (p366 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1548 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p55 G) → (p367 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1554 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p56 G) → (¬p323 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1555 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p56 G) → (p323 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1556 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p56 G) → (p366 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1557 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p56 G) → (p323 G) → (¬p325 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1558 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p56 G) → (p325 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1559 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p56 G) → (p367 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1560 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p56 G) → (p325 G) → (¬p327 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1562 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p56 G) → (p368 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1568 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p57 G) → (¬p331 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1569 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p57 G) → (p331 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1570 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p57 G) → (p367 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1571 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p57 G) → (p331 G) → (¬p333 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1572 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p57 G) → (p333 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1573 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p57 G) → (p368 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1574 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p57 G) → (p333 G) → (¬p335 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1580 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p58 G) → (¬p367 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1581 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p58 G) → (¬p339 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1582 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p58 G) → (p339 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1584 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p58 G) → (p339 G) → (¬p341 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1585 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p58 G) → (p341 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1593 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p59 G) → (¬p347 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1596 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p59 G) → (p347 G) → (¬p349 G) → (p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1600 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p60 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1601 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p60 G) → (p323 G) → (¬p325 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1603 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p60 G) → (p370 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1604 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p60 G) → (p325 G) → (¬p327 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1606 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p60 G) → (p371 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1612 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p61 G) → (¬p331 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1614 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p61 G) → (p370 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1615 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p61 G) → (p331 G) → (¬p333 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1616 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p61 G) → (p333 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1618 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p61 G) → (p333 G) → (¬p335 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1621 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p61 G) → (p335 G) → (¬p337 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1626 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p62 G) → (¬p339 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1629 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p62 G) → (p339 G) → (¬p341 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1630 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p62 G) → (p341 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1639 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p63 G) → (¬p347 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1642 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p63 G) → (p347 G) → (¬p349 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1645 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p63 G) → (p349 G) → (¬p351 G) → (p373 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1649 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p64 G) → (p331 G) → (¬p333 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1652 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p64 G) → (p333 G) → (¬p335 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1655 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p64 G) → (p335 G) → (¬p337 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1660 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p65 G) → (¬p339 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1663 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p65 G) → (p339 G) → (¬p341 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1666 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p65 G) → (p341 G) → (¬p343 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1674 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p66 G) → (¬p347 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1677 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p66 G) → (p347 G) → (¬p349 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1680 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p66 G) → (p349 G) → (¬p351 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1683 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p66 G) → (p351 G) → (¬p353 G) → (p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1689 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p67 G) → (p341 G) → (¬p343 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1691 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p67 G) → (p379 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p68 G) → (¬p347 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1700 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p68 G) → (p347 G) → (¬p349 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1703 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p68 G) → (p349 G) → (¬p351 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1706 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p68 G) → (p351 G) → (¬p353 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1709 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p68 G) → (p353 G) → (p381 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1711 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p69 G) → (p347 G) → (¬p349 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v3

theorem h1714 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p69 G) → (p349 G) → (¬p351 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1717 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p69 G) → (p351 G) → (¬p353 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1720 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p69 G) → (p353 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1722 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p70 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1723 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p70 G) → (¬p300 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1733 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p71 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1734 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p71 G) → (p307 G) → (¬p309 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1736 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p71 G) → (p390 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1745 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p72 G) → (¬p315 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1746 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p72 G) → (p315 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1747 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p72 G) → (p390 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1748 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p72 G) → (p315 G) → (¬p317 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p72 G) → (p391 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1758 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p73 G) → (¬p390 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1759 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p73 G) → (¬p323 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1760 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p73 G) → (p323 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1761 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p73 G) → (p391 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1762 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p73 G) → (p323 G) → (¬p325 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1763 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p73 G) → (p325 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p74 G) → (¬p391 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1772 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p74 G) → (¬p331 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1773 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p74 G) → (p331 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p77 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1801 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p77 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1804 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p77 G) → (p394 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1807 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p77 G) → (p395 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1811 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p78 G) → (¬p315 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1812 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p78 G) → (p315 G) → (¬p317 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1814 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p78 G) → (p394 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1815 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p78 G) → (p317 G) → (¬p319 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1817 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p78 G) → (p395 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1820 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p78 G) → (p396 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1823 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p79 G) → (¬p323 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1824 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p79 G) → (p323 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1825 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p79 G) → (p394 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1826 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p79 G) → (p323 G) → (¬p325 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1827 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p79 G) → (p325 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1828 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p79 G) → (p395 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1829 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p79 G) → (p325 G) → (¬p327 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1831 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p79 G) → (p396 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1836 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p80 G) → (¬p394 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1837 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p80 G) → (¬p331 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1838 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p80 G) → (p331 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1839 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p80 G) → (p395 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1840 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p80 G) → (p331 G) → (¬p333 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1841 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p80 G) → (p333 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1842 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p80 G) → (p396 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1843 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p80 G) → (p333 G) → (¬p335 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1849 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p81 G) → (¬p395 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1850 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p81 G) → (¬p339 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1851 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p81 G) → (p339 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1853 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p81 G) → (p339 G) → (¬p341 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1854 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p81 G) → (p341 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1862 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p82 G) → (¬p347 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1865 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p82 G) → (p347 G) → (¬p349 G) → (p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1869 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p83 G) → (¬p315 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1870 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p83 G) → (¬p317 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1873 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p83 G) → (p398 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1876 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p83 G) → (p399 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1878 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p83 G) → (p400 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1880 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p84 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1881 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p84 G) → (p323 G) → (¬p325 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1882 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p84 G) → (p325 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1883 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p84 G) → (p398 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1884 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p84 G) → (p325 G) → (¬p327 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1886 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p84 G) → (p399 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1889 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p84 G) → (p400 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1892 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p85 G) → (¬p331 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1893 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p85 G) → (p331 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1894 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p85 G) → (p398 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1895 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p85 G) → (p331 G) → (¬p333 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1896 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p85 G) → (p333 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1897 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p85 G) → (p399 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1898 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p85 G) → (p333 G) → (¬p335 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1900 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p85 G) → (p400 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1901 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p85 G) → (p335 G) → (¬p337 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x08K16

