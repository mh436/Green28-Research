import Case04x08K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h2174 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p86 G) → (p262 G) → (¬p264 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2177 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p86 G) → (p264 G) → (¬p266 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2180 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p86 G) → (p266 G) → (¬p268 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2183 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2184 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (¬p226 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2187 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (p343 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2190 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (p344 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2193 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (p345 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2196 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (p346 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2198 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2199 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p87 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2200 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2203 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (p343 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2206 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (p344 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2207 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p88 G) → (p240 G) → (¬p242 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2209 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (p345 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2210 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p88 G) → (p242 G) → (¬p244 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2211 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (p244 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2212 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (p346 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2213 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p88 G) → (p244 G) → (¬p246 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2215 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (p347 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2217 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p88 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2220 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p343 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2223 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p344 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2224 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p89 G) → (p250 G) → (¬p252 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2225 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p252 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2226 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p345 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2227 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p89 G) → (p252 G) → (¬p254 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2228 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p254 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2229 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p346 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2230 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p89 G) → (p254 G) → (¬p256 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2231 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p256 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2232 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p347 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2233 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p89 G) → (p256 G) → (¬p258 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2235 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p89 G) → (p348 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2238 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p90 G) → (¬p260 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2244 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p90 G) → (p262 G) → (¬p264 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2247 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p90 G) → (p264 G) → (¬p266 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2250 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p90 G) → (p266 G) → (¬p268 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2253 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p90 G) → (p268 G) → (¬p270 G) → (p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2255 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2256 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2259 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (p349 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2262 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (p350 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2265 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (p351 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2268 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (p352 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2270 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2271 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p91 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2272 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2275 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p349 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2278 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p350 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2279 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p92 G) → (p252 G) → (¬p254 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2281 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p351 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2282 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p92 G) → (p254 G) → (¬p256 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2283 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p256 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2284 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p352 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2285 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p92 G) → (p256 G) → (¬p258 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2286 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p258 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p353 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p92 G) → (p258 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2289 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p92 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2299 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p93 G) → (p264 G) → (¬p266 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2302 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p93 G) → (p266 G) → (¬p268 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2305 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p93 G) → (p268 G) → (¬p270 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2308 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p93 G) → (p270 G) → (p354 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2309 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=3) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2310 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (¬p250 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2313 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (p355 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2316 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (p356 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2319 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (p357 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2322 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (p358 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2324 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2325 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p94 G) → (p360 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2336 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p95 G) → (p266 G) → (¬p268 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2342 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p95 G) → (p270 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2358 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p96 G) → (p270 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2361 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p97 G) → (¬p199 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2362 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p199 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2363 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p277 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2364 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p97 G) → (p199 G) → (¬p201 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2365 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p201 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2366 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p278 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2367 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p97 G) → (p201 G) → (¬p203 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2368 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p203 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2369 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p279 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2370 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p97 G) → (p203 G) → (¬p205 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2371 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p205 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2372 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p280 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2375 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p97 G) → (p281 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2380 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2381 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p98 G) → (¬p211 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2382 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p211 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2383 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p278 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2384 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p98 G) → (p211 G) → (¬p213 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2385 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p213 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2386 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p279 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2387 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p98 G) → (p213 G) → (¬p215 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2388 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p215 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2389 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p280 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2390 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p98 G) → (p215 G) → (¬p217 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2391 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p217 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2392 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p281 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2394 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p219 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2395 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p282 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2397 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p98 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2398 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2399 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2400 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p99 G) → (¬p223 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2401 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (p223 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2402 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (p279 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2403 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p99 G) → (p223 G) → (¬p225 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2404 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (p225 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2405 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (p280 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2406 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p99 G) → (p225 G) → (¬p227 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2407 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (p227 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2410 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (p229 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2413 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p99 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2415 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p100 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2416 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p100 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2417 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p100 G) → (¬p279 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2418 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p100 G) → (¬p235 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2419 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p100 G) → (p235 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2421 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p100 G) → (p235 G) → (¬p237 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2422 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p100 G) → (p237 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2425 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p100 G) → (p239 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2428 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p100 G) → (p241 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2431 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2432 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (¬p278 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2433 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (¬p279 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2434 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2436 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (p247 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2439 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (p249 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2442 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (p251 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2443 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p101 G) → (p253 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2446 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2448 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (¬p279 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2449 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2450 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2452 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (p259 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2455 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (p261 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2456 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2457 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p102 G) → (p265 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2463 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p103 G) → (¬p280 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2464 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p103 G) → (¬p281 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2465 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p103 G) → (¬p282 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2467 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p103 G) → (p271 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2468 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p103 G) → (p272 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2469 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p103 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2470 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p103 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2473 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p104 G) → (¬p211 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2474 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p211 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2475 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p283 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2476 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p104 G) → (p211 G) → (¬p213 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2477 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p213 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2478 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p284 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2479 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p104 G) → (p213 G) → (¬p215 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2480 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p215 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2481 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p285 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2482 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p104 G) → (p215 G) → (¬p217 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2483 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p217 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2484 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p286 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2485 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p104 G) → (p217 G) → (¬p219 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2486 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p219 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2487 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p287 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2489 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p104 G) → (p221 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2492 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2493 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p105 G) → (¬p223 G) → (p283 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2494 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p223 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2495 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p284 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2496 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p105 G) → (p223 G) → (¬p225 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2497 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p225 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2498 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p285 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2499 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p105 G) → (p225 G) → (¬p227 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2500 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p227 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2501 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p286 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2502 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p105 G) → (p227 G) → (¬p229 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2503 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p229 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2504 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p287 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2506 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p231 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2509 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p105 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2510 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (¬p283 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2511 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (¬p284 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2512 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p106 G) → (¬p235 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2513 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p235 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2514 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p285 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2515 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p106 G) → (p235 G) → (¬p237 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2516 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p237 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2517 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p286 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2518 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p106 G) → (p237 G) → (¬p239 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2519 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p239 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2520 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p287 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2521 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p106 G) → (p239 G) → (¬p241 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2522 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p241 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2523 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p288 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2525 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p106 G) → (p243 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2528 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (¬p284 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2529 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2530 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p107 G) → (¬p247 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2531 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (p247 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2532 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (p286 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2533 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p107 G) → (p247 G) → (¬p249 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2534 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (p249 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2535 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (p287 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2536 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p107 G) → (p249 G) → (¬p251 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2537 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (p251 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2540 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p107 G) → (p253 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2544 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p108 G) → (¬p284 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2545 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p108 G) → (¬p285 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2546 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p108 G) → (¬p286 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2548 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p108 G) → (p259 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2551 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p108 G) → (p261 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2554 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p108 G) → (p263 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2555 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p108 G) → (p265 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2561 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p109 G) → (¬p286 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2562 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p109 G) → (¬p287 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2564 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p109 G) → (p271 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2567 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p109 G) → (p272 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2568 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p109 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2569 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p109 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2572 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p110 G) → (¬p223 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h2573 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p223 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2574 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p289 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2575 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p110 G) → (p223 G) → (¬p225 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2576 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p225 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2577 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p290 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2578 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p110 G) → (p225 G) → (¬p227 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2579 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p227 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2580 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p291 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2581 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p110 G) → (p227 G) → (¬p229 G) → (p291 G) → (¬p292 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2582 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p229 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2583 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p292 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2584 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p110 G) → (p229 G) → (¬p231 G) → (p292 G) → (¬p293 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2585 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p231 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2586 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p293 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2587 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p110 G) → (p231 G) → (¬p233 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2588 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p233 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2589 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p110 G) → (p294 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2591 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (¬p289 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2592 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p111 G) → (¬p235 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2593 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p111 G) → (p235 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

end Green28R16.Case04x08K17

