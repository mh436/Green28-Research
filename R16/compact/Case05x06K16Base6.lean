import Case05x06K16Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h2247 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p91 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2248 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2249 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p92 G) → (p192 G) → (¬p194 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2250 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p194 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2251 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p276 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2252 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p92 G) → (p194 G) → (¬p196 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2253 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p196 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2254 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p277 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2255 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p92 G) → (p196 G) → (¬p198 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2256 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p198 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2257 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p278 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2258 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p92 G) → (p198 G) → (¬p200 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2259 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p200 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2260 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p279 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2261 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p92 G) → (p200 G) → (¬p202 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2262 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p202 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2263 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p280 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2265 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p92 G) → (p281 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2266 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p93 G) → (¬p204 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2267 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p204 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2268 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p276 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2269 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p93 G) → (p204 G) → (¬p206 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2270 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p206 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2271 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p277 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2272 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p93 G) → (p206 G) → (¬p208 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2273 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p208 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2274 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p278 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2275 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p93 G) → (p208 G) → (¬p210 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2276 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p210 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2277 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p279 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2278 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p93 G) → (p210 G) → (¬p212 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2279 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p212 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p280 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2281 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p93 G) → (p212 G) → (¬p214 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2282 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p214 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2283 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p93 G) → (p281 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2284 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p93 G) → (p214 G) → (p281 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2285 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (¬p276 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2286 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p94 G) → (¬p216 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2287 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p216 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2288 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p277 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2289 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p94 G) → (p216 G) → (¬p218 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2290 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p218 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2291 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p278 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2292 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p94 G) → (p218 G) → (¬p220 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2293 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p220 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2294 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p279 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2295 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p94 G) → (p220 G) → (¬p222 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2296 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p222 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2297 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p280 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2298 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p94 G) → (p222 G) → (¬p224 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2299 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p224 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2300 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p281 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2301 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p94 G) → (p224 G) → (¬p226 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2302 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p94 G) → (p226 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2304 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2306 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p228 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2308 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p95 G) → (p228 G) → (¬p229 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2309 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p229 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2310 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p279 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2311 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p95 G) → (p229 G) → (¬p230 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2312 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p230 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2313 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p280 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2314 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p95 G) → (p230 G) → (¬p231 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2315 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p231 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2316 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p281 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2317 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p95 G) → (p231 G) → (¬p232 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2318 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2319 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p95 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2320 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2321 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p96 G) → (p204 G) → (¬p206 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h2322 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p206 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2323 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p282 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2324 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p96 G) → (p206 G) → (¬p208 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2325 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p208 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2326 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p283 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2327 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p96 G) → (p208 G) → (¬p210 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2328 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p210 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2329 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p284 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2330 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p96 G) → (p210 G) → (¬p212 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2331 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p212 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2332 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p285 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2333 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p96 G) → (p212 G) → (¬p214 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2335 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p286 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p96 G) → (p214 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2337 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p96 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2339 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p216 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2340 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p282 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2341 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p97 G) → (p216 G) → (¬p218 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2342 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p218 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2343 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p283 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2344 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p97 G) → (p218 G) → (¬p220 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2345 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p220 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2346 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p284 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2347 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p97 G) → (p220 G) → (¬p222 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2348 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p222 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2349 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p285 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2350 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p97 G) → (p222 G) → (¬p224 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2351 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p224 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2352 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p286 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2353 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p97 G) → (p224 G) → (¬p226 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2354 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p226 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2355 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p97 G) → (p287 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2356 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p97 G) → (p226 G) → (p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2357 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (¬p282 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2359 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p228 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2362 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p229 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2363 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p284 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2364 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p98 G) → (p229 G) → (¬p230 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2365 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p230 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2366 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p285 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2367 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p98 G) → (p230 G) → (¬p231 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2368 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p231 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2369 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p286 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2370 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p98 G) → (p231 G) → (¬p232 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2371 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p232 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2372 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p287 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2373 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p98 G) → (p232 G) → (¬p233 G) → (p287 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2374 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p98 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2378 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p288 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2380 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p220 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2381 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p289 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2382 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p99 G) → (p220 G) → (¬p222 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2383 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p222 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2384 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p290 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2385 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p99 G) → (p222 G) → (¬p224 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2386 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p224 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2387 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p291 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2388 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p99 G) → (p224 G) → (¬p226 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2389 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p226 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2390 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p292 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2391 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p99 G) → (p226 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2392 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p99 G) → (p293 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2398 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p289 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2400 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p230 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2401 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p290 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2402 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p100 G) → (p230 G) → (¬p231 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2403 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p231 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2404 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p291 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2405 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p100 G) → (p231 G) → (¬p232 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2406 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p232 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2407 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p292 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2408 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p100 G) → (p232 G) → (¬p233 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2409 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p233 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2410 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p100 G) → (p293 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2411 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p100 G) → (p233 G) → (p293 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2418 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p295 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2419 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p101 G) → (p230 G) → (¬p231 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2420 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p231 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2421 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p296 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2422 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p101 G) → (p231 G) → (¬p232 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2423 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p232 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2424 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p297 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2425 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p101 G) → (p232 G) → (¬p233 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2426 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p233 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2427 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p298 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2428 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p101 G) → (p233 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2429 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p101 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2432 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p102 G) → (p182 G) → (¬p184 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2435 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p102 G) → (p184 G) → (¬p186 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2438 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p102 G) → (p186 G) → (¬p188 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2448 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p103 G) → (p192 G) → (¬p194 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2451 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p103 G) → (p194 G) → (¬p196 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2454 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p103 G) → (p196 G) → (¬p198 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2457 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p103 G) → (p198 G) → (¬p200 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2460 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p103 G) → (p200 G) → (¬p202 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2465 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p104 G) → (¬p204 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2468 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p104 G) → (p204 G) → (¬p206 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2471 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p104 G) → (p206 G) → (¬p208 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2474 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p104 G) → (p208 G) → (¬p210 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2477 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p104 G) → (p210 G) → (¬p212 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2480 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p104 G) → (p212 G) → (¬p214 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2483 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p104 G) → (p214 G) → (p311 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2488 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p105 G) → (p216 G) → (¬p218 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2491 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p105 G) → (p218 G) → (¬p220 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2494 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p105 G) → (p220 G) → (¬p222 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2497 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p105 G) → (p222 G) → (¬p224 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2500 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p105 G) → (p224 G) → (¬p226 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2507 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p106 G) → (p228 G) → (¬p229 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2510 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p106 G) → (p229 G) → (¬p230 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2513 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p106 G) → (p230 G) → (¬p231 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2516 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p106 G) → (p231 G) → (¬p232 G) → (p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2520 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2523 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p312 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2524 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p107 G) → (p196 G) → (¬p198 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2525 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p198 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2526 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p313 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2527 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p107 G) → (p198 G) → (¬p200 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2528 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p200 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2529 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p314 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2532 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p315 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2534 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2535 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p107 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2536 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2539 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p312 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2541 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p208 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2542 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p313 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2543 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p108 G) → (p208 G) → (¬p210 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2544 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p210 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2545 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p314 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2546 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p108 G) → (p210 G) → (¬p212 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2547 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p212 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2548 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p315 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2549 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p108 G) → (p212 G) → (¬p214 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2551 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p316 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2552 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p108 G) → (p214 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2553 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p108 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2556 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p312 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2558 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p218 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2559 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p313 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2560 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p109 G) → (p218 G) → (¬p220 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2561 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p220 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2562 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p314 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2563 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p109 G) → (p220 G) → (¬p222 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2564 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p222 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2565 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p315 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2566 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p109 G) → (p222 G) → (¬p224 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2567 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p224 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2568 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p316 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2569 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p109 G) → (p224 G) → (¬p226 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2570 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p226 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2571 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p109 G) → (p317 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2572 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p109 G) → (p226 G) → (p317 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2575 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p228 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2578 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p229 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2579 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p314 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2580 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p110 G) → (p229 G) → (¬p230 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2581 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p230 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2582 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p315 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2583 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p110 G) → (p230 G) → (¬p231 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2584 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p231 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2585 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p316 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2586 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p110 G) → (p231 G) → (¬p232 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2587 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p232 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2588 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p317 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2589 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p110 G) → (p232 G) → (¬p233 G) → (p317 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2590 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p110 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2591 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2592 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (¬p206 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2595 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p111 G) → (p318 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

end Green28R16.Case05x06K16

