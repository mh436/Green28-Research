import Case05x07K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h2134 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p74 G) → (p296 G) → (¬p298 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2137 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p74 G) → (p298 G) → (¬p300 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2140 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p74 G) → (p300 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2147 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p75 G) → (p294 G) → (¬p296 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2150 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p75 G) → (p296 G) → (¬p298 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2153 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p75 G) → (p298 G) → (¬p300 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2156 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p75 G) → (p300 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2177 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p77 G) → (p244 G) → (¬p246 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2180 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p77 G) → (p246 G) → (¬p248 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2193 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p78 G) → (p254 G) → (¬p256 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2196 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p78 G) → (p256 G) → (¬p258 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2199 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p78 G) → (p258 G) → (¬p260 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2202 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p78 G) → (p260 G) → (¬p262 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2210 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p79 G) → (¬p266 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2213 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p79 G) → (p266 G) → (¬p268 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2216 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p79 G) → (p268 G) → (¬p270 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2219 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p79 G) → (p270 G) → (¬p272 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2222 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p79 G) → (p272 G) → (¬p274 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2225 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p79 G) → (p274 G) → (¬p276 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2230 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p80 G) → (¬p278 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2233 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p80 G) → (p278 G) → (¬p280 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2236 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p80 G) → (p280 G) → (¬p282 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2239 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p80 G) → (p282 G) → (¬p284 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2242 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p80 G) → (p284 G) → (¬p286 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2245 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p80 G) → (p286 G) → (¬p288 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2249 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p81 G) → (¬p290 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2252 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p81 G) → (p290 G) → (¬p292 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2255 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p81 G) → (p292 G) → (¬p294 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2258 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p81 G) → (p294 G) → (¬p296 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2261 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p81 G) → (p296 G) → (¬p298 G) → (p396 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2264 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2265 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2266 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2269 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (p397 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2272 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (p398 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2275 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (p399 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2277 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (p400 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2278 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2279 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p82 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2280 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2281 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2284 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (p397 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2285 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p83 G) → (p258 G) → (¬p260 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2286 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (p260 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (p398 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p83 G) → (p260 G) → (¬p262 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2290 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (p399 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2293 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (p400 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2295 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2296 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p83 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2297 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2298 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p84 G) → (p266 G) → (¬p268 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2300 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p397 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2301 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p84 G) → (p268 G) → (¬p270 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2302 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p270 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2303 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p398 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2304 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p84 G) → (p270 G) → (¬p272 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2305 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p272 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2306 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p399 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2307 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p84 G) → (p272 G) → (¬p274 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2309 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p400 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2312 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p401 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2314 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p84 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2317 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p397 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2318 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p85 G) → (p278 G) → (¬p280 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2319 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p280 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2320 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p398 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2321 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p85 G) → (p280 G) → (¬p282 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2322 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p282 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2323 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p399 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2324 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p85 G) → (p282 G) → (¬p284 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2325 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p284 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2326 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p400 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2327 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p85 G) → (p284 G) → (¬p286 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2328 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p286 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2329 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p401 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2330 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p85 G) → (p286 G) → (¬p288 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2332 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p85 G) → (p402 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2338 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p86 G) → (p290 G) → (¬p292 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2341 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p86 G) → (p292 G) → (¬p294 G) → (p399 G) → (¬p400 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2344 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p86 G) → (p294 G) → (¬p296 G) → (p400 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2347 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p86 G) → (p296 G) → (¬p298 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2350 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p86 G) → (p298 G) → (¬p300 G) → (p402 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2352 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2353 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2354 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2357 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (p403 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2360 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (p404 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2363 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (p405 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2365 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2366 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2367 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p87 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2368 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2369 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2372 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (p403 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2375 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (p404 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2376 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p88 G) → (p272 G) → (¬p274 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2378 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (p405 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2381 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (p406 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2383 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2384 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p88 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2385 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2388 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p403 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2389 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p89 G) → (p280 G) → (¬p282 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2390 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p282 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2391 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p404 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2392 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p89 G) → (p282 G) → (¬p284 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2393 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p284 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2394 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p405 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2395 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p89 G) → (p284 G) → (¬p286 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2396 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p286 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2397 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p406 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2398 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p89 G) → (p286 G) → (¬p288 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2400 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p407 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2402 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p89 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2409 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p90 G) → (p292 G) → (¬p294 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2412 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p90 G) → (p294 G) → (¬p296 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2415 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p90 G) → (p296 G) → (¬p298 G) → (p406 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2418 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p90 G) → (p298 G) → (¬p300 G) → (p407 G) → (¬p408 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2421 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p90 G) → (p300 G) → (p408 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2422 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (¬p266 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2423 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2424 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (¬p270 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2427 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (p409 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2430 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (p410 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2433 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (p411 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2435 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2436 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2437 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p91 G) → (p414 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2438 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2439 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2442 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (p409 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2445 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (p410 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2446 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p92 G) → (p284 G) → (¬p286 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2447 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (p286 G) → (¬p411 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2448 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (p411 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2449 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p92 G) → (p286 G) → (¬p288 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2451 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (p412 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2453 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2454 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p92 G) → (p414 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2459 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p93 G) → (p292 G) → (¬p294 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2462 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p93 G) → (p294 G) → (¬p296 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2465 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p93 G) → (p296 G) → (¬p298 G) → (p411 G) → (¬p412 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2468 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p93 G) → (p298 G) → (¬p300 G) → (p412 G) → (¬p413 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2471 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p93 G) → (p300 G) → (p413 G) → (¬p414 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2474 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2475 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (¬p282 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2478 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (p415 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2481 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (p416 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2484 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (p417 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2486 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (p418 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2487 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (p419 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2488 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p94 G) → (p420 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2494 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p95 G) → (p294 G) → (¬p296 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2497 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p95 G) → (p296 G) → (¬p298 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2500 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p95 G) → (p298 G) → (¬p300 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2503 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p95 G) → (p300 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2518 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p96 G) → (p300 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2522 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p97 G) → (¬p241 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2523 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p241 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2524 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p307 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2525 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p97 G) → (p241 G) → (¬p243 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2526 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p243 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2527 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p308 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2528 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p97 G) → (p243 G) → (¬p245 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2529 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p245 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2530 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p309 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2532 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p247 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2535 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p97 G) → (p249 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2541 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2542 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p98 G) → (¬p253 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2543 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (p253 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2544 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (p308 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2545 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p98 G) → (p253 G) → (¬p255 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2546 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (p255 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2548 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p98 G) → (p255 G) → (¬p257 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2549 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (p257 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2550 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (p310 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2552 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (p259 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2555 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p98 G) → (p261 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2559 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2560 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2561 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p99 G) → (¬p265 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2562 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (p265 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2563 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (p309 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2564 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p99 G) → (p265 G) → (¬p267 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2565 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (p267 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2568 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (p269 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2571 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (p271 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2574 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p99 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2576 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2577 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2578 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2580 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (p277 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2583 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (p279 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2586 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (p281 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2589 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (p283 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2590 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p100 G) → (p285 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2592 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2593 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2594 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2595 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2597 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (p289 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2600 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (p291 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2603 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2604 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p101 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2607 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p102 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2608 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p102 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2610 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p102 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2611 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p102 G) → (¬p311 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2613 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p102 G) → (p301 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2617 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p102 G) → (p303 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2619 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p102 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2621 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p103 G) → (¬p253 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2622 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p253 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2623 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p313 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p103 G) → (p253 G) → (¬p255 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2625 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p255 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2626 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p314 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2627 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p103 G) → (p255 G) → (¬p257 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2628 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p257 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2629 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p315 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2630 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p103 G) → (p257 G) → (¬p259 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2631 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p259 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2632 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p316 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2633 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p103 G) → (p259 G) → (¬p261 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2634 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p261 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2635 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p317 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2637 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p263 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2638 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p103 G) → (p318 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2640 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2641 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p104 G) → (¬p265 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2642 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p265 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2643 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p314 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2644 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p104 G) → (p265 G) → (¬p267 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2645 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p267 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2646 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p315 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2647 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p104 G) → (p267 G) → (¬p269 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2648 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p269 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2649 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p104 G) → (p316 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

end Green28R16.Case05x07K17

