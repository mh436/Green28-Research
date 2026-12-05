import Case05x06K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h1225 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p27 G) → (p165 G) → (¬p168 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1226 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p168 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1227 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p246 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p171 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1230 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p247 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1231 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p27 G) → (p171 G) → (¬p174 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1232 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p174 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1233 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p248 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1236 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p249 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1239 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p250 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1242 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p251 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1244 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1245 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p28 G) → (¬p184 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1246 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p184 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1247 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p246 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1248 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p28 G) → (p184 G) → (¬p186 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1249 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p186 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1250 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p247 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p28 G) → (p186 G) → (¬p188 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1252 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p188 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1253 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p248 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1254 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p28 G) → (p188 G) → (¬p190 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1255 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p190 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1256 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p249 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1257 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p28 G) → (p190 G) → (¬p192 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1258 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p192 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1259 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p250 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1261 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p194 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1262 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p251 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1265 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p28 G) → (p252 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1267 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1268 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p29 G) → (¬p198 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1269 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p198 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1270 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p247 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1271 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p29 G) → (p198 G) → (¬p200 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1272 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p200 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1273 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p248 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1274 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p29 G) → (p200 G) → (¬p202 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1275 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p202 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1276 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p249 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1277 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p29 G) → (p202 G) → (¬p204 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1278 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p204 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1279 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p250 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1280 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p29 G) → (p204 G) → (¬p206 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1281 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p206 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1282 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p29 G) → (p251 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1288 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1289 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1290 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p30 G) → (¬p212 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1291 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p212 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1292 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p248 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1293 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p30 G) → (p212 G) → (¬p214 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1294 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p214 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1295 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p249 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1296 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p30 G) → (p214 G) → (¬p216 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1297 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p216 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1298 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p250 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1299 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p30 G) → (p216 G) → (¬p218 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1300 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p218 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1303 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p220 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1306 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p30 G) → (p222 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1311 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p31 G) → (¬p226 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1314 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p31 G) → (p226 G) → (¬p228 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1317 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p31 G) → (p228 G) → (¬p230 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1320 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p31 G) → (p230 G) → (¬p232 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1323 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p31 G) → (p232 G) → (¬p234 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1327 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1328 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p32 G) → (p184 G) → (¬p186 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1329 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p186 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1330 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p253 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1331 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p32 G) → (p186 G) → (¬p188 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1332 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p188 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1333 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p254 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1334 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p32 G) → (p188 G) → (¬p190 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1335 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p190 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1336 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p255 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1337 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p32 G) → (p190 G) → (¬p192 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1338 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p192 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1339 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p256 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1341 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p194 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1342 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p257 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1345 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p258 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1347 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p32 G) → (p259 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1348 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p33 G) → (¬p198 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1349 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p198 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1350 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p253 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1351 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p33 G) → (p198 G) → (¬p200 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1352 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p200 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1353 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p254 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1354 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p33 G) → (p200 G) → (¬p202 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1355 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p202 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1356 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p255 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1357 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p33 G) → (p202 G) → (¬p204 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1358 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p204 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1359 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p256 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1360 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p33 G) → (p204 G) → (¬p206 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1361 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p206 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1362 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p257 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1363 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p33 G) → (p206 G) → (¬p208 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p258 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1368 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p33 G) → (p259 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1370 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1371 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p34 G) → (¬p212 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1372 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p212 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1373 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p254 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1374 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p34 G) → (p212 G) → (¬p214 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1375 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p214 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1376 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p255 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1377 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p34 G) → (p214 G) → (¬p216 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1378 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p216 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1379 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p256 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1380 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p34 G) → (p216 G) → (¬p218 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1381 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p218 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1382 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p257 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1383 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p34 G) → (p218 G) → (¬p220 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1384 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p220 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1385 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p258 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1387 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p34 G) → (p222 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1393 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p35 G) → (¬p226 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1396 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p35 G) → (p226 G) → (¬p228 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1399 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p35 G) → (p228 G) → (¬p230 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1402 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p35 G) → (p230 G) → (¬p232 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1405 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p35 G) → (p232 G) → (¬p234 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1411 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1412 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p36 G) → (p198 G) → (¬p200 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1413 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p200 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1414 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p260 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1415 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p36 G) → (p200 G) → (¬p202 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1416 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p202 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1417 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p261 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1418 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p36 G) → (p202 G) → (¬p204 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1419 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p204 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1420 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p262 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1421 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p36 G) → (p204 G) → (¬p206 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1422 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p206 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1423 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p263 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1424 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p36 G) → (p206 G) → (¬p208 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1426 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p264 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1429 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p265 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p36 G) → (p266 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1432 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p37 G) → (¬p212 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1433 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p212 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1434 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p260 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1435 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p37 G) → (p212 G) → (¬p214 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1436 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p214 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1437 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p261 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1438 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p37 G) → (p214 G) → (¬p216 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1439 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p216 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1440 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p262 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1441 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p37 G) → (p216 G) → (¬p218 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1442 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p218 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1443 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p263 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1444 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p37 G) → (p218 G) → (¬p220 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1445 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p220 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1446 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p264 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1447 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p37 G) → (p220 G) → (¬p222 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1448 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p222 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1449 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p265 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1452 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p37 G) → (p266 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1455 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p38 G) → (¬p226 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1458 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p38 G) → (p226 G) → (¬p228 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1461 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p38 G) → (p228 G) → (¬p230 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1464 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p38 G) → (p230 G) → (¬p232 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1467 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p38 G) → (p232 G) → (¬p234 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1470 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p38 G) → (p234 G) → (¬p236 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1473 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p38 G) → (p236 G) → (¬p238 G) → (p266 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1475 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1477 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p214 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1478 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p267 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1479 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p39 G) → (p214 G) → (¬p216 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1480 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p216 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1481 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p268 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1482 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p39 G) → (p216 G) → (¬p218 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1483 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p218 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1484 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p269 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1485 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p39 G) → (p218 G) → (¬p220 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1486 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p220 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1487 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p270 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1488 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p39 G) → (p220 G) → (¬p222 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1489 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p222 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1490 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p271 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p39 G) → (p222 G) → (¬p224 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1493 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p272 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p39 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1496 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (¬p226 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1499 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (p226 G) → (¬p228 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1502 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (p228 G) → (¬p230 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1505 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (p230 G) → (¬p232 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1508 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (p232 G) → (¬p234 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1511 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (p234 G) → (¬p236 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1514 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (p236 G) → (¬p238 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1517 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p40 G) → (p238 G) → (p273 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1522 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p41 G) → (p228 G) → (¬p230 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1525 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p41 G) → (p230 G) → (¬p232 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1528 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p41 G) → (p232 G) → (¬p234 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1531 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p41 G) → (p234 G) → (¬p236 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1534 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p41 G) → (p236 G) → (¬p238 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1537 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p41 G) → (p238 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1539 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1540 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1541 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p42 G) → (p168 G) → (¬p171 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1542 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p171 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1543 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p288 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1545 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p174 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1546 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p289 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1549 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p290 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1552 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p291 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1555 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p292 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1557 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p42 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1559 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1560 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p43 G) → (p184 G) → (¬p186 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1561 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p186 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1562 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p288 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1563 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p43 G) → (p186 G) → (¬p188 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1564 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p188 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1565 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p289 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1566 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p43 G) → (p188 G) → (¬p190 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1567 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p190 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1568 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p290 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1569 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p43 G) → (p190 G) → (¬p192 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1571 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p291 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1572 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p43 G) → (p192 G) → (¬p194 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1574 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p292 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1577 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p43 G) → (p293 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1580 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p44 G) → (¬p198 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1581 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p198 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1582 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p288 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1583 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p44 G) → (p198 G) → (¬p200 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1584 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p200 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1585 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p289 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1586 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p44 G) → (p200 G) → (¬p202 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1587 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p202 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1588 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p290 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1589 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p44 G) → (p202 G) → (¬p204 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1590 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p204 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1591 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p291 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1592 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p44 G) → (p204 G) → (¬p206 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1594 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p292 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1595 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p44 G) → (p206 G) → (¬p208 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1597 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p44 G) → (p293 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case05x06K17

