import Case04x07K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

theorem h2237 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p175 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2238 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p244 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2239 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p81 G) → (p175 G) → (¬p177 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2240 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p177 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2241 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p245 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2242 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p81 G) → (p177 G) → (¬p179 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2243 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p179 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2244 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p246 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2245 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p81 G) → (p179 G) → (¬p181 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2246 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p181 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2247 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p247 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2248 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p81 G) → (p181 G) → (¬p183 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2249 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p183 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2250 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p248 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2251 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p81 G) → (p183 G) → (¬p185 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2252 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p81 G) → (p185 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2255 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2256 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p82 G) → (¬p187 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2257 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p187 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2258 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p244 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2259 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p82 G) → (p187 G) → (¬p189 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2260 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p189 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2261 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p245 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2262 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p82 G) → (p189 G) → (¬p191 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2263 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p191 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2264 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p246 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2265 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p82 G) → (p191 G) → (¬p193 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2266 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p193 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2267 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p247 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2268 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p82 G) → (p193 G) → (¬p195 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2269 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p195 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2270 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p248 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2271 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p82 G) → (p195 G) → (¬p197 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2272 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p197 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2275 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p82 G) → (p199 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2276 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2277 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2279 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p201 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p245 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2281 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p83 G) → (p201 G) → (¬p203 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2282 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p203 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2283 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p246 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2284 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p83 G) → (p203 G) → (¬p205 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2285 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p205 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2286 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p247 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2287 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p83 G) → (p205 G) → (¬p207 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2288 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p207 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2289 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p248 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2290 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p83 G) → (p207 G) → (¬p209 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2291 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p209 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2294 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p211 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2295 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p83 G) → (p213 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2296 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2297 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2298 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2300 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (p215 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2302 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p84 G) → (p215 G) → (¬p217 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2303 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (p217 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2305 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p84 G) → (p217 G) → (¬p219 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2306 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (p219 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2308 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p84 G) → (p219 G) → (¬p221 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2309 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (p221 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2312 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (p223 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2313 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2314 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p84 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2316 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (¬p244 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2317 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2318 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2320 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (p229 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2323 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (p230 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2326 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (p231 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2329 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (p232 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2330 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2331 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (p234 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2332 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p85 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2333 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (¬p187 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2334 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p187 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2335 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p250 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (p187 G) → (¬p189 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2337 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p189 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2338 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p251 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2339 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (p189 G) → (¬p191 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2340 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p191 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2341 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p252 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2342 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (p191 G) → (¬p193 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2343 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p193 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2344 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p253 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2345 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (p193 G) → (¬p195 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2346 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p195 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2347 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p254 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2348 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (p195 G) → (¬p197 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2349 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p197 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p255 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2351 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (p197 G) → (¬p199 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2352 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p199 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2353 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p86 G) → (p256 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2354 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p86 G) → (p199 G) → (p256 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2355 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (¬p250 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2357 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p201 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2358 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p251 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2359 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p87 G) → (p201 G) → (¬p203 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2360 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p203 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2361 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p252 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2362 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p87 G) → (p203 G) → (¬p205 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2363 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p205 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2364 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p253 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2365 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p87 G) → (p205 G) → (¬p207 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2366 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p207 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2367 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p254 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2368 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p87 G) → (p207 G) → (¬p209 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2369 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p209 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2370 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p255 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2371 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p87 G) → (p209 G) → (¬p211 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2372 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p211 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2373 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p256 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2374 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p87 G) → (p211 G) → (¬p213 G) → (p256 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2375 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p87 G) → (p213 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2376 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (¬p250 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2377 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2379 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p215 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2381 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p88 G) → (p215 G) → (¬p217 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2382 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p217 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2383 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p253 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2384 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p88 G) → (p217 G) → (¬p219 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2385 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p219 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2386 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p254 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2387 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p88 G) → (p219 G) → (¬p221 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2388 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p221 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2389 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p255 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2390 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p88 G) → (p221 G) → (¬p223 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2391 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p223 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2392 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p256 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2393 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p88 G) → (p223 G) → (¬p225 G) → (p256 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2394 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2395 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p88 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2397 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2398 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (¬p252 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2400 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p229 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2403 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p230 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2404 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p254 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2406 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p231 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2407 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p255 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2408 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p89 G) → (p231 G) → (¬p232 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2409 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p232 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2412 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2413 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p234 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2414 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p89 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2415 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (¬p201 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h2416 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p201 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2417 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p257 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2418 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (p201 G) → (¬p203 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2419 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p203 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2420 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p258 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2421 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (p203 G) → (¬p205 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2422 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p205 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2423 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p259 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2424 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (p205 G) → (¬p207 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2425 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p207 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2426 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p260 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2427 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (p207 G) → (¬p209 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2428 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p209 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2429 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p261 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2430 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (p209 G) → (¬p211 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2431 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p211 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2432 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p262 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2433 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (p211 G) → (¬p213 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2434 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p213 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2435 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p90 G) → (p263 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2436 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p90 G) → (p213 G) → (p263 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2437 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2439 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p215 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2441 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p91 G) → (p215 G) → (¬p217 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2442 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p217 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2443 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p259 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2444 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p91 G) → (p217 G) → (¬p219 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2445 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p219 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2446 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p260 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2447 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p91 G) → (p219 G) → (¬p221 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2448 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p221 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2449 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p261 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2450 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p91 G) → (p221 G) → (¬p223 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2451 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p223 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2452 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p262 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2453 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p91 G) → (p223 G) → (¬p225 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2454 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p225 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2455 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p263 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2456 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p91 G) → (p225 G) → (¬p227 G) → (p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2457 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p91 G) → (p227 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2458 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2459 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2460 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p92 G) → (¬p229 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2461 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p229 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2462 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p259 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2464 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p230 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2465 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p260 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2466 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p92 G) → (p230 G) → (¬p231 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2467 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p231 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2468 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p261 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2469 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p92 G) → (p231 G) → (¬p232 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2470 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p232 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2471 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p262 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2472 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p92 G) → (p232 G) → (¬p233 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2473 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p233 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2474 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p263 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2475 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p92 G) → (p233 G) → (¬p234 G) → (p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2476 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p234 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2477 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p92 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2479 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p215 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2480 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p264 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2481 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p93 G) → (p215 G) → (¬p217 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2482 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p217 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2483 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p265 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2484 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p93 G) → (p217 G) → (¬p219 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2485 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p219 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2486 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p266 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2487 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p93 G) → (p219 G) → (¬p221 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2488 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p221 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2489 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p267 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2490 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p93 G) → (p221 G) → (¬p223 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2491 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p223 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2492 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p268 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2493 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p93 G) → (p223 G) → (¬p225 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2494 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p225 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2495 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p269 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2496 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p93 G) → (p225 G) → (¬p227 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2497 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p227 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2498 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p93 G) → (p270 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2499 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p93 G) → (p227 G) → (p270 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2502 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p229 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2503 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p265 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2505 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p230 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2506 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p266 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2507 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p94 G) → (p230 G) → (¬p231 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2508 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p231 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2509 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p267 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2510 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p94 G) → (p231 G) → (¬p232 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2511 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p232 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2512 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p268 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2513 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p94 G) → (p232 G) → (¬p233 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2514 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p94 G) → (p233 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

end Green28R16.Case04x07K17

