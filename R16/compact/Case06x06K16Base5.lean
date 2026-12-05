import Case06x06K16Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h2259 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p283 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2260 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p313 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2261 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p100 G) → (p283 G) → (¬p285 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2262 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p285 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2263 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p314 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2264 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p100 G) → (p285 G) → (¬p287 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2265 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p287 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2266 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p315 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2267 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p100 G) → (p287 G) → (¬p289 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2268 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p289 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2269 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p316 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2270 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p100 G) → (p289 G) → (¬p291 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2271 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p291 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2272 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p100 G) → (p317 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2273 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p100 G) → (p291 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2276 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p101 G) → (p293 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2278 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p101 G) → (p293 G) → (¬p294 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2279 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p101 G) → (p294 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p101 G) → (p315 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2281 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p101 G) → (p294 G) → (¬p295 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2282 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p101 G) → (p295 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2283 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p101 G) → (p316 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2284 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p101 G) → (p295 G) → (¬p296 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2285 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p101 G) → (p296 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p101 G) → (p296 G) → (¬p297 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2288 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p101 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2290 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p293 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2292 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p102 G) → (p293 G) → (¬p294 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2293 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p294 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2294 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p319 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2295 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p102 G) → (p294 G) → (¬p295 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2296 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p295 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2297 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p320 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2298 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p102 G) → (p295 G) → (¬p296 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2299 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p296 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2300 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p321 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2301 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p102 G) → (p296 G) → (¬p297 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2302 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p297 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2303 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p102 G) → (p322 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2304 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p102 G) → (p297 G) → (p322 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2305 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p103 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2306 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p103 G) → (p253 G) → (¬p255 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2307 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p103 G) → (p255 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2308 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p103 G) → (p328 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2309 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p103 G) → (p255 G) → (¬p257 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2310 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p103 G) → (p257 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2311 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p103 G) → (p329 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2314 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p103 G) → (p330 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2317 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p103 G) → (p331 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2320 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p104 G) → (¬p263 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2321 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p104 G) → (p263 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2322 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p104 G) → (p328 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2323 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p104 G) → (p263 G) → (¬p265 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2324 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p104 G) → (p265 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2325 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p104 G) → (p329 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2326 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p104 G) → (p265 G) → (¬p267 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2327 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p104 G) → (p267 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2328 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p104 G) → (p330 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2329 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p104 G) → (p267 G) → (¬p269 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2330 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p104 G) → (p269 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2332 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p104 G) → (p269 G) → (¬p271 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2336 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p105 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2337 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p105 G) → (¬p273 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2338 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p105 G) → (p273 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2339 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p105 G) → (p329 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2340 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p105 G) → (p273 G) → (¬p275 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2341 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p105 G) → (p275 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2343 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p105 G) → (p275 G) → (¬p277 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2344 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p105 G) → (p277 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2346 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p105 G) → (p277 G) → (¬p279 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2347 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p105 G) → (p279 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2351 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p106 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2352 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p106 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2353 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p106 G) → (¬p283 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2354 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p106 G) → (p283 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2356 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p106 G) → (p283 G) → (¬p285 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2357 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p106 G) → (p285 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2359 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p106 G) → (p285 G) → (¬p287 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2360 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p106 G) → (p287 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2364 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p106 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2365 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2366 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2367 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2369 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (p293 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2372 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (p294 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2375 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2376 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2377 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p107 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2378 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2379 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p108 G) → (p263 G) → (¬p265 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2380 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p265 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2381 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p333 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2382 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p108 G) → (p265 G) → (¬p267 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2383 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p267 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2384 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p334 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2385 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p108 G) → (p267 G) → (¬p269 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2386 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p269 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2387 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p335 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2388 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p108 G) → (p269 G) → (¬p271 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2390 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p336 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2392 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p108 G) → (p337 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2393 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p109 G) → (¬p273 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2394 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p273 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2395 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p333 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2396 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p109 G) → (p273 G) → (¬p275 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2397 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p275 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2398 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p334 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2399 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p109 G) → (p275 G) → (¬p277 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2400 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p277 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2401 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p335 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2402 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p109 G) → (p277 G) → (¬p279 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2403 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p279 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2404 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p336 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2405 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p109 G) → (p279 G) → (¬p281 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2406 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p281 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2407 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p109 G) → (p337 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2408 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p109 G) → (p281 G) → (p337 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2409 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (¬p333 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2410 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p110 G) → (¬p283 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2411 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (p283 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2413 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p110 G) → (p283 G) → (¬p285 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2414 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (p285 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2416 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p110 G) → (p285 G) → (¬p287 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2417 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (p287 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2418 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (p336 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2419 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p110 G) → (p287 G) → (¬p289 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2420 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (p289 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2421 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (p337 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2422 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p110 G) → (p289 G) → (¬p291 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2423 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p110 G) → (p291 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2424 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p111 G) → (¬p333 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2425 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p111 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2427 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p111 G) → (p293 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2429 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p111 G) → (p293 G) → (¬p294 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2430 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p111 G) → (p294 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2432 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p111 G) → (p294 G) → (¬p295 G) → (p336 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2433 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p111 G) → (p295 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2435 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p111 G) → (p295 G) → (¬p296 G) → (p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2436 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p111 G) → (p296 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2437 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p111 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2438 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (¬p273 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2439 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p112 G) → (p273 G) → (¬p275 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2440 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (p275 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2441 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (p338 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2442 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p112 G) → (p275 G) → (¬p277 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2444 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (p339 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2445 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p112 G) → (p277 G) → (¬p279 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2447 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (p340 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2448 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p112 G) → (p279 G) → (¬p281 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2449 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (p281 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2450 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (p341 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2451 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p112 G) → (p281 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2452 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p112 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2453 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p113 G) → (¬p283 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2454 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p283 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2455 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p338 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2456 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p113 G) → (p283 G) → (¬p285 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2457 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p285 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2458 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p339 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2459 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p113 G) → (p285 G) → (¬p287 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2460 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p287 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2461 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p340 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2462 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p113 G) → (p287 G) → (¬p289 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2463 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p289 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2464 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p341 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2465 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p113 G) → (p289 G) → (¬p291 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2466 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p291 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2467 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p113 G) → (p342 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2468 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p113 G) → (p291 G) → (p342 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2471 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p114 G) → (p293 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p114 G) → (p293 G) → (¬p294 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2474 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p114 G) → (p294 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2476 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p114 G) → (p294 G) → (¬p295 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2477 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p114 G) → (p295 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2478 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p114 G) → (p341 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2479 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p114 G) → (p295 G) → (¬p296 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2480 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p114 G) → (p296 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2481 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p114 G) → (p342 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2482 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p114 G) → (p296 G) → (¬p297 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2483 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p114 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2484 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2485 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p115 G) → (p283 G) → (¬p285 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2487 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (p343 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2488 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p115 G) → (p285 G) → (¬p287 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2490 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (p344 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2491 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p115 G) → (p287 G) → (¬p289 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2492 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (p289 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2493 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (p345 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2494 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p115 G) → (p289 G) → (¬p291 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2495 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (p291 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2496 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (p346 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2497 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p115 G) → (p291 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2498 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p115 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2503 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p294 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2504 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p344 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2505 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p116 G) → (p294 G) → (¬p295 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2506 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p295 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2507 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p345 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2508 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p116 G) → (p295 G) → (¬p296 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2509 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p296 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2510 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p346 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2511 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p116 G) → (p296 G) → (¬p297 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2512 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p297 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2513 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p116 G) → (p347 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2514 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p116 G) → (p297 G) → (p347 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2521 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p117 G) → (p349 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2522 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p117 G) → (p295 G) → (¬p296 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2524 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p117 G) → (p350 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2525 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p117 G) → (p296 G) → (¬p297 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2526 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p117 G) → (p297 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2527 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p117 G) → (p351 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2528 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p117 G) → (p297 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2529 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p117 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2530 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p118 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2531 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p118 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2532 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p118 G) → (p255 G) → (¬p257 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2534 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p118 G) → (p358 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2537 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p118 G) → (p359 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2540 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p118 G) → (p360 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2542 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p118 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2544 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p119 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2545 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p119 G) → (p263 G) → (¬p265 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2546 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p119 G) → (p265 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2547 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p119 G) → (p358 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2548 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p119 G) → (p265 G) → (¬p267 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2549 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p119 G) → (p267 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2550 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p119 G) → (p359 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2551 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p119 G) → (p267 G) → (¬p269 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2553 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p119 G) → (p360 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2554 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p119 G) → (p269 G) → (¬p271 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2556 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p119 G) → (p361 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2559 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p120 G) → (¬p273 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2560 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p273 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2562 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p120 G) → (p273 G) → (¬p275 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2563 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p275 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2564 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p359 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2565 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p120 G) → (p275 G) → (¬p277 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2566 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p277 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2567 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p120 G) → (p360 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2568 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p120 G) → (p277 G) → (¬p279 G) → (p360 G) → (¬p361 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case06x06K16

