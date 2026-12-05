import Case05x08K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h2212 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p86 G) → (¬p424 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2213 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p86 G) → (¬p350 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2214 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p86 G) → (p350 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2215 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p86 G) → (p425 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2216 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p86 G) → (p350 G) → (¬p352 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2217 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p86 G) → (p352 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2219 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p86 G) → (p352 G) → (¬p354 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2220 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p86 G) → (p354 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2221 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p86 G) → (p427 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2222 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p86 G) → (p354 G) → (¬p356 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2223 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p86 G) → (p356 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2229 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p87 G) → (¬p360 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2232 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p87 G) → (p360 G) → (¬p362 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2235 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p87 G) → (p362 G) → (¬p364 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2238 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p87 G) → (p364 G) → (¬p366 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2241 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p88 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2242 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p88 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2245 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p88 G) → (p429 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2246 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p88 G) → (p334 G) → (¬p336 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2248 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p88 G) → (p430 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2251 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p88 G) → (p431 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2253 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p88 G) → (p432 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2255 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p89 G) → (¬p340 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2256 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p89 G) → (p340 G) → (¬p342 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h2258 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p89 G) → (p429 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2259 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p89 G) → (p342 G) → (¬p344 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2261 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p89 G) → (p430 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2262 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p89 G) → (p344 G) → (¬p346 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2264 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p89 G) → (p431 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2265 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p89 G) → (p346 G) → (¬p348 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2267 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p89 G) → (p432 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2269 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p89 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2270 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p90 G) → (¬p350 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h2272 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p429 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2273 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p90 G) → (p350 G) → (¬p352 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2274 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p352 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2275 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p430 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2276 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p90 G) → (p352 G) → (¬p354 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2277 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p354 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2278 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p431 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2279 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p90 G) → (p354 G) → (¬p356 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2280 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p356 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2281 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p432 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2282 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p90 G) → (p356 G) → (¬p358 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2284 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p90 G) → (p433 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2287 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p91 G) → (¬p360 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2290 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p91 G) → (p360 G) → (¬p362 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2293 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p91 G) → (p362 G) → (¬p364 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2296 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p91 G) → (p364 G) → (¬p366 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2299 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p91 G) → (p366 G) → (¬p368 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2301 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p92 G) → (¬p340 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2302 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p92 G) → (¬p342 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2305 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p92 G) → (p434 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2306 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p92 G) → (p344 G) → (¬p346 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2308 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p92 G) → (p435 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2311 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p92 G) → (p436 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2314 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p92 G) → (p438 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2316 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p93 G) → (p350 G) → (¬p352 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h2318 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p93 G) → (p434 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2319 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p93 G) → (p352 G) → (¬p354 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2321 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p93 G) → (p435 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2322 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p93 G) → (p354 G) → (¬p356 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2324 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p93 G) → (p436 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2325 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p93 G) → (p356 G) → (¬p358 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2327 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p93 G) → (p437 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2330 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p94 G) → (¬p360 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h2333 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p94 G) → (p360 G) → (¬p362 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2336 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p94 G) → (p362 G) → (¬p364 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2339 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p94 G) → (p364 G) → (¬p366 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2342 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p94 G) → (p366 G) → (¬p368 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2345 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p94 G) → (p368 G) → (p438 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2346 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p95 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2347 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p95 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2350 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p95 G) → (p439 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2353 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p95 G) → (p440 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2354 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p95 G) → (p356 G) → (¬p358 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2356 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p95 G) → (p441 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2358 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p95 G) → (p442 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2359 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p95 G) → (p443 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2367 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p96 G) → (p364 G) → (¬p366 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2370 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p96 G) → (p366 G) → (¬p368 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2373 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p96 G) → (p368 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2383 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p97 G) → (p366 G) → (¬p368 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2386 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p97 G) → (p368 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2404 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p99 G) → (p312 G) → (¬p314 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2407 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p99 G) → (p314 G) → (¬p316 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2417 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p100 G) → (p320 G) → (¬p322 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2420 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p100 G) → (p322 G) → (¬p324 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2423 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p100 G) → (p324 G) → (¬p326 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2426 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p100 G) → (p326 G) → (¬p328 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2431 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p101 G) → (¬p330 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2434 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p101 G) → (p330 G) → (¬p332 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2437 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p101 G) → (p332 G) → (¬p334 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2440 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p101 G) → (p334 G) → (¬p336 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2448 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p102 G) → (¬p340 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2451 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p102 G) → (p340 G) → (¬p342 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2454 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p102 G) → (p342 G) → (¬p344 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2457 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p102 G) → (p344 G) → (¬p346 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2464 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p103 G) → (¬p350 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2467 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p103 G) → (p350 G) → (¬p352 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2470 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p103 G) → (p352 G) → (¬p354 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2473 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p103 G) → (p354 G) → (¬p356 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2479 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p104 G) → (¬p360 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2482 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p104 G) → (p360 G) → (¬p362 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2485 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p104 G) → (p362 G) → (¬p364 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2489 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2490 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (¬p312 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2491 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (¬p314 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2494 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (p459 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2497 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (p460 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2499 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (p461 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2500 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (p462 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2501 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p105 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2502 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p106 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2503 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p106 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2506 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p106 G) → (p459 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2509 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p106 G) → (p460 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2512 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p106 G) → (p461 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2514 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p106 G) → (p462 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2515 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p106 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2516 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p107 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2519 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p107 G) → (p459 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2520 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p107 G) → (p332 G) → (¬p334 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2521 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p107 G) → (p334 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2522 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p107 G) → (p460 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2523 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p107 G) → (p334 G) → (¬p336 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2525 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p107 G) → (p461 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2528 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p107 G) → (p462 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2530 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p107 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2533 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p459 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2534 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p108 G) → (p340 G) → (¬p342 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2535 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p342 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2536 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p460 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2537 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p108 G) → (p342 G) → (¬p344 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2538 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p344 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2539 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p461 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2540 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p108 G) → (p344 G) → (¬p346 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2541 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p346 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2542 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p462 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2543 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p108 G) → (p346 G) → (¬p348 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2545 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p108 G) → (p463 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2549 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p109 G) → (p350 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2550 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p109 G) → (p460 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2551 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p109 G) → (p350 G) → (¬p352 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2552 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p109 G) → (p352 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2553 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p109 G) → (p461 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2554 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p109 G) → (p352 G) → (¬p354 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2555 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p109 G) → (p354 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2556 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p109 G) → (p462 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2557 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p109 G) → (p354 G) → (¬p356 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2559 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p109 G) → (p463 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2567 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p110 G) → (p360 G) → (¬p362 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2570 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p110 G) → (p362 G) → (¬p364 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2573 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p110 G) → (p364 G) → (¬p366 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2577 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p111 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2578 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p111 G) → (¬p324 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2581 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p111 G) → (p464 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2584 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p111 G) → (p465 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2586 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p111 G) → (p466 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2588 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p111 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2589 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p112 G) → (¬p330 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2593 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p112 G) → (p464 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2594 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p112 G) → (p334 G) → (¬p336 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2596 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p112 G) → (p465 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2599 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p112 G) → (p466 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2602 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p112 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2603 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p113 G) → (¬p340 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2607 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p113 G) → (p342 G) → (¬p344 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2609 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p113 G) → (p465 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2610 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p113 G) → (p344 G) → (¬p346 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2612 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p113 G) → (p466 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2613 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p113 G) → (p346 G) → (¬p348 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2615 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p113 G) → (p467 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2617 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p113 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2621 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p114 G) → (p350 G) → (¬p352 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2623 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p114 G) → (p465 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p114 G) → (p352 G) → (¬p354 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2625 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p114 G) → (p354 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2626 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p114 G) → (p466 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2627 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p114 G) → (p354 G) → (¬p356 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2628 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p114 G) → (p356 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2629 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p114 G) → (p467 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2630 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p114 G) → (p356 G) → (¬p358 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2632 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p114 G) → (p468 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2638 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p115 G) → (p360 G) → (¬p362 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2641 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p115 G) → (p362 G) → (¬p364 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2644 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p115 G) → (p364 G) → (¬p366 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2647 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p115 G) → (p366 G) → (¬p368 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2651 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p116 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2654 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p116 G) → (p469 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2657 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p116 G) → (p470 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2659 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p116 G) → (p471 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2661 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p116 G) → (p473 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2662 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p117 G) → (¬p340 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2666 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p117 G) → (p469 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2669 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p117 G) → (p470 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2672 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p117 G) → (p471 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2674 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p117 G) → (p472 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2675 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p117 G) → (p473 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2679 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p118 G) → (p469 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2682 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p118 G) → (p470 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2683 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p118 G) → (p354 G) → (¬p356 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2685 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p118 G) → (p471 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2686 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p118 G) → (p356 G) → (¬p358 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2688 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p118 G) → (p472 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2690 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p118 G) → (p473 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2697 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p119 G) → (p362 G) → (¬p364 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2700 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p119 G) → (p364 G) → (¬p366 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2703 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p119 G) → (p366 G) → (¬p368 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2706 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p119 G) → (p368 G) → (p473 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2709 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p120 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2712 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p120 G) → (p474 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2715 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p120 G) → (p475 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2717 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p120 G) → (p476 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2718 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p120 G) → (p477 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2719 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p120 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2724 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p121 G) → (p474 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2727 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p121 G) → (p475 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2730 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p121 G) → (p476 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2732 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p121 G) → (p477 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2733 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p121 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2741 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p122 G) → (p364 G) → (¬p366 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2744 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p122 G) → (p366 G) → (¬p368 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2747 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p122 G) → (p368 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2751 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p123 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm (level_lo (i:=4) (j:=5) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h2754 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p123 G) → (p479 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2757 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p123 G) → (p480 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2759 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p123 G) → (p481 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2761 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p123 G) → (p483 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2770 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p124 G) → (p366 G) → (¬p368 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2773 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p124 G) → (p368 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2789 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p126 G) → (¬p309 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2790 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p126 G) → (p309 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2791 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p126 G) → (p374 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2792 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p126 G) → (p309 G) → (¬p311 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2793 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p126 G) → (p311 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2794 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p126 G) → (p375 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2796 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p126 G) → (p313 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2805 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p127 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2806 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p127 G) → (¬p319 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

end Green28R16.Case05x08K17

