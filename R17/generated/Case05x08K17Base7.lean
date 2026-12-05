import Case05x08K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h3243 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p158 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3244 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p158 G) → (¬p416 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3246 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p158 G) → (p349 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3249 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p158 G) → (p351 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3253 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p158 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3255 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p159 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3256 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p159 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3257 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p159 G) → (¬p416 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3258 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p159 G) → (¬p417 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3260 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p159 G) → (p359 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3273 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p160 G) → (p369 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3278 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p161 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3279 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p161 G) → (p319 G) → (¬p321 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3281 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p161 G) → (p419 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3282 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p161 G) → (p321 G) → (¬p323 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3283 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p161 G) → (p323 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3284 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p161 G) → (p420 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3285 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p161 G) → (p323 G) → (¬p325 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3287 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p161 G) → (p421 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3288 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p161 G) → (p325 G) → (¬p327 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3290 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p161 G) → (p422 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3293 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p162 G) → (¬p329 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3294 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p329 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3295 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p419 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3296 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p162 G) → (p329 G) → (¬p331 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3297 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p331 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3298 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p420 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3299 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p162 G) → (p331 G) → (¬p333 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3300 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p333 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3301 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p421 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3302 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p162 G) → (p333 G) → (¬p335 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3303 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p335 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3304 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p162 G) → (p422 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3309 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (¬p419 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3310 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p163 G) → (¬p339 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3311 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (p339 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3312 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (p420 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3313 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p163 G) → (p339 G) → (¬p341 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3314 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (p341 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3315 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (p421 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3316 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p163 G) → (p341 G) → (¬p343 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3317 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (p343 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3318 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (p422 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3319 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p163 G) → (p343 G) → (¬p345 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3320 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p163 G) → (p345 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3322 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p163 G) → (p345 G) → (¬p347 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3325 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p164 G) → (¬p420 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3326 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p164 G) → (¬p349 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3327 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p164 G) → (p349 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3328 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p164 G) → (p421 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3329 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p164 G) → (p349 G) → (¬p351 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3330 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p164 G) → (p351 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3331 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p164 G) → (p422 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3332 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p164 G) → (p351 G) → (¬p353 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3333 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p164 G) → (p353 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3335 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p164 G) → (p353 G) → (¬p355 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3336 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p164 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3338 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p165 G) → (¬p419 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3339 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p165 G) → (¬p420 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3340 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p165 G) → (¬p421 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3341 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p165 G) → (¬p359 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3342 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p165 G) → (p359 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3344 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p165 G) → (p359 G) → (¬p361 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3345 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p165 G) → (p361 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3347 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p165 G) → (p361 G) → (¬p363 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3348 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p165 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3349 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p165 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3354 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p166 G) → (¬p422 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3356 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p166 G) → (p369 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3358 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p166 G) → (p369 G) → (¬p370 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3359 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p166 G) → (p370 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3360 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p166 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3361 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p166 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3363 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3364 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p167 G) → (p329 G) → (¬p331 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3365 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (p331 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3366 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (p424 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3367 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p167 G) → (p331 G) → (¬p333 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3368 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (p333 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3369 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (p425 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3370 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p167 G) → (p333 G) → (¬p335 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3371 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (p335 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3372 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (p426 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3373 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p167 G) → (p335 G) → (¬p337 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3375 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p167 G) → (p427 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3376 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p167 G) → (p337 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3378 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p168 G) → (¬p339 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3380 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p424 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3381 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p168 G) → (p339 G) → (¬p341 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3382 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p341 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3383 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p425 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3384 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p168 G) → (p341 G) → (¬p343 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3385 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p343 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3386 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p426 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3387 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p168 G) → (p343 G) → (¬p345 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3388 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p345 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3389 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p427 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3390 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p168 G) → (p345 G) → (¬p347 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3392 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p168 G) → (p428 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3393 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p168 G) → (p347 G) → (p428 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3396 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p349 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3398 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p169 G) → (p349 G) → (¬p351 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3399 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p351 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3400 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p426 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3401 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p169 G) → (p351 G) → (¬p353 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3402 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p353 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3403 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p427 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3404 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p169 G) → (p353 G) → (¬p355 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3405 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p355 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3406 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p428 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3407 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p169 G) → (p355 G) → (¬p357 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3408 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p169 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3409 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p170 G) → (¬p424 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3411 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p170 G) → (¬p359 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3412 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p170 G) → (p359 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3414 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p170 G) → (p359 G) → (¬p361 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3415 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p170 G) → (p361 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3417 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p170 G) → (p361 G) → (¬p363 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3418 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p170 G) → (p363 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3419 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p170 G) → (p428 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3420 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p170 G) → (p363 G) → (¬p365 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3421 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p170 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3423 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p171 G) → (¬p424 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3425 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p171 G) → (¬p426 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3427 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p171 G) → (p369 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3430 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p171 G) → (p370 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3432 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p171 G) → (p370 G) → (¬p371 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3433 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p171 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3434 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p171 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3436 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p172 G) → (¬p339 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3437 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p172 G) → (p339 G) → (¬p341 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3439 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p172 G) → (p429 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3440 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p172 G) → (p341 G) → (¬p343 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3442 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p172 G) → (p430 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3443 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p172 G) → (p343 G) → (¬p345 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3445 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p172 G) → (p431 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3446 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p172 G) → (p345 G) → (¬p347 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3448 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p172 G) → (p432 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3449 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p172 G) → (p347 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3450 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p172 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3451 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p173 G) → (¬p349 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h3454 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p173 G) → (p349 G) → (¬p351 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3455 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p351 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3456 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p430 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3457 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p173 G) → (p351 G) → (¬p353 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3458 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p353 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3459 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p431 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3460 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p173 G) → (p353 G) → (¬p355 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3461 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p355 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3462 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p432 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3463 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p173 G) → (p355 G) → (¬p357 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3464 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p357 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3465 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p173 G) → (p433 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3466 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p173 G) → (p357 G) → (p433 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3468 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p174 G) → (¬p359 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3471 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p174 G) → (p359 G) → (¬p361 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3472 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p174 G) → (p361 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3473 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p174 G) → (p431 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3474 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p174 G) → (p361 G) → (¬p363 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3475 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p174 G) → (p363 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3476 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p174 G) → (p432 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3477 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p174 G) → (p363 G) → (¬p365 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3478 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p174 G) → (p365 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3479 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p174 G) → (p433 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3480 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p174 G) → (p365 G) → (¬p367 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3481 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p174 G) → (p367 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3485 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p175 G) → (p369 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3488 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p175 G) → (p370 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3490 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p175 G) → (p370 G) → (¬p371 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3491 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p175 G) → (p371 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3493 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p175 G) → (p371 G) → (¬p372 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3494 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p175 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3495 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p175 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3497 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p176 G) → (p349 G) → (¬p351 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v3

theorem h3500 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p176 G) → (p351 G) → (¬p353 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3502 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p176 G) → (p435 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3503 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p176 G) → (p353 G) → (¬p355 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3505 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p176 G) → (p436 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3506 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p176 G) → (p355 G) → (¬p357 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3507 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p176 G) → (p357 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3508 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p176 G) → (p437 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3509 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p176 G) → (p357 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3510 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p176 G) → (p438 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3511 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p177 G) → (¬p359 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h3514 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p177 G) → (p359 G) → (¬p361 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3517 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p177 G) → (p361 G) → (¬p363 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3518 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p177 G) → (p363 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3519 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p177 G) → (p436 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3520 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p177 G) → (p363 G) → (¬p365 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3521 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p177 G) → (p365 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3522 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p177 G) → (p437 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3523 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p177 G) → (p365 G) → (¬p367 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3524 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p177 G) → (p367 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3525 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p177 G) → (p438 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3526 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p177 G) → (p367 G) → (p438 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3532 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p178 G) → (p370 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3534 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p178 G) → (p370 G) → (¬p371 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3535 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p178 G) → (p371 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3537 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p178 G) → (p371 G) → (¬p372 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3538 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p178 G) → (p372 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3539 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p178 G) → (p438 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3540 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p178 G) → (p372 G) → (¬p373 G) → (p438 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3541 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p178 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3545 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p179 G) → (p439 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3548 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p179 G) → (p440 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3549 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p179 G) → (p363 G) → (¬p365 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3551 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p179 G) → (p441 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3552 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p179 G) → (p365 G) → (¬p367 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3554 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p179 G) → (p442 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3555 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p179 G) → (p367 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3556 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p179 G) → (p443 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3566 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p180 G) → (p371 G) → (¬p372 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3567 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p180 G) → (p372 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3568 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p180 G) → (p442 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3569 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p180 G) → (p372 G) → (¬p373 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3570 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p180 G) → (p373 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3571 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p180 G) → (p443 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3572 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p180 G) → (p373 G) → (p443 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3576 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p181 G) → (p444 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3582 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p181 G) → (p446 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3583 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p181 G) → (p372 G) → (¬p373 G) → (p446 G) → (¬p447 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3584 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p181 G) → (p373 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3585 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p181 G) → (p447 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3586 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p181 G) → (p373 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3587 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p181 G) → (p448 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3590 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p182 G) → (p311 G) → (¬p313 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3593 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p182 G) → (p313 G) → (¬p315 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3596 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p182 G) → (p315 G) → (¬p317 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3603 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p183 G) → (p319 G) → (¬p321 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3606 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p183 G) → (p321 G) → (¬p323 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3609 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p183 G) → (p323 G) → (¬p325 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3617 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p184 G) → (¬p329 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3620 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p184 G) → (p329 G) → (¬p331 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3623 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p184 G) → (p331 G) → (¬p333 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3626 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p184 G) → (p333 G) → (¬p335 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3629 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p184 G) → (p335 G) → (¬p337 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3632 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p184 G) → (p337 G) → (p458 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3634 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p185 G) → (¬p339 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3637 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p185 G) → (p339 G) → (¬p341 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3640 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p185 G) → (p341 G) → (¬p343 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x08K17

