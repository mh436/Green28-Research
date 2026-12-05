import Case04x09K17Base5

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K17

theorem h3287 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p177 G) → (p309 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3298 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p178 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3299 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p178 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3300 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p178 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3305 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p179 G) → (p380 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3306 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p179 G) → (p277 G) → (¬p279 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3308 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p179 G) → (p381 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3309 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p179 G) → (p279 G) → (¬p281 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3311 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p179 G) → (p382 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3312 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p179 G) → (p281 G) → (¬p283 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3314 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p179 G) → (p383 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3316 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p179 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3323 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p180 G) → (p287 G) → (¬p289 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3325 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p180 G) → (p382 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3326 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p180 G) → (p289 G) → (¬p291 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3327 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p180 G) → (p291 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3328 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p180 G) → (p383 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3329 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p180 G) → (p291 G) → (¬p293 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3331 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p180 G) → (p384 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3332 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p180 G) → (p293 G) → (p384 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3340 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p181 G) → (p297 G) → (¬p299 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3341 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p181 G) → (p299 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3342 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p181 G) → (p383 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3343 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p181 G) → (p299 G) → (¬p301 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3344 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p181 G) → (p301 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3346 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p181 G) → (p301 G) → (¬p303 G) → (p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3347 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p181 G) → (p303 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3354 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p182 G) → (p307 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3356 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p182 G) → (p307 G) → (¬p309 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3357 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p182 G) → (p309 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3358 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p182 G) → (p384 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3359 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p182 G) → (p309 G) → (¬p311 G) → (p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3360 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p182 G) → (p311 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3361 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p182 G) → (p313 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3366 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p183 G) → (p315 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3372 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p183 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3373 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p183 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3374 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p183 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3381 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p184 G) → (p386 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3384 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p184 G) → (p387 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3387 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p184 G) → (p388 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3389 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p184 G) → (p389 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3398 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p185 G) → (p387 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3399 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p185 G) → (p299 G) → (¬p301 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3401 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p185 G) → (p388 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3402 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p185 G) → (p301 G) → (¬p303 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3403 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p185 G) → (p303 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3404 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p185 G) → (p389 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3405 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p185 G) → (p303 G) → (p389 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3414 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p186 G) → (p309 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3416 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p186 G) → (p309 G) → (¬p311 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3417 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p186 G) → (p311 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3419 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p186 G) → (p311 G) → (¬p313 G) → (p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3420 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p186 G) → (p313 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3432 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p187 G) → (p317 G) → (¬p318 G) → (p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3433 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p187 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3444 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p188 G) → (p392 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3447 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p188 G) → (p393 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3449 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p188 G) → (p394 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3460 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p189 G) → (p311 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3461 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p189 G) → (p393 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3462 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p189 G) → (p311 G) → (¬p313 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3463 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p189 G) → (p313 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3464 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p189 G) → (p394 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3465 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p189 G) → (p313 G) → (p394 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3474 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p190 G) → (p317 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3477 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p190 G) → (p318 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3478 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p190 G) → (p394 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3479 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p190 G) → (p318 G) → (¬p319 G) → (p394 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3480 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p190 G) → (p319 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3490 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p191 G) → (p397 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3493 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p191 G) → (p398 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3495 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p191 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3507 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p192 G) → (p398 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3508 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p192 G) → (p318 G) → (¬p319 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3509 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p192 G) → (p319 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3510 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p192 G) → (p399 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3511 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p192 G) → (p319 G) → (p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3524 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p193 G) → (p403 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3525 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p193 G) → (p319 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=3) (l:=7) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3526 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p193 G) → (p404 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3527 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p194 G) → (¬p325 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3530 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p194 G) → (p325 G) → (¬p326 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3533 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p194 G) → (p326 G) → (¬p327 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3536 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p194 G) → (p327 G) → (¬p328 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3539 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p194 G) → (p328 G) → (¬p329 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3544 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p195 G) → (¬p330 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3547 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p195 G) → (p330 G) → (¬p331 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3550 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p195 G) → (p331 G) → (¬p332 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3553 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p195 G) → (p332 G) → (¬p333 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3560 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p196 G) → (¬p335 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3563 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p196 G) → (p335 G) → (¬p336 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3566 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p196 G) → (p336 G) → (¬p337 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3575 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p197 G) → (¬p340 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3578 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p197 G) → (p340 G) → (¬p341 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3589 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p198 G) → (¬p345 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3633 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p202 G) → (p370 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3634 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p202 G) → (p330 G) → (¬p331 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3635 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p202 G) → (p331 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3636 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p202 G) → (p371 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3637 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p202 G) → (p331 G) → (¬p332 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3638 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p202 G) → (p332 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3639 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p202 G) → (p372 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3640 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p202 G) → (p332 G) → (¬p333 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3642 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p202 G) → (p373 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3643 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p202 G) → (p333 G) → (¬p334 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3649 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p203 G) → (p335 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3651 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p203 G) → (p335 G) → (¬p336 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3652 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p203 G) → (p336 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3653 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p203 G) → (p372 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3654 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p203 G) → (p336 G) → (¬p337 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3655 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p203 G) → (p337 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3656 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p203 G) → (p373 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3657 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p203 G) → (p337 G) → (¬p338 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3658 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p203 G) → (p338 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3663 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p204 G) → (¬p371 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3665 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p204 G) → (p340 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3666 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p204 G) → (p372 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3667 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p204 G) → (p340 G) → (¬p341 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3668 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p204 G) → (p341 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3669 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p204 G) → (p373 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3670 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p204 G) → (p341 G) → (¬p342 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3671 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p204 G) → (p342 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3674 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p204 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3680 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p205 G) → (p345 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3682 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p205 G) → (p345 G) → (¬p346 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3683 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p205 G) → (p346 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3686 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p205 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3687 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p205 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3692 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p206 G) → (¬p373 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3694 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p206 G) → (p350 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3697 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p206 G) → (p351 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3698 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p206 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3705 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p207 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h3707 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p207 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3729 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p209 G) → (p336 G) → (¬p337 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3730 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p209 G) → (p337 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3731 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p209 G) → (p377 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3732 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p209 G) → (p337 G) → (¬p338 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3734 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p209 G) → (p378 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3735 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p209 G) → (p338 G) → (¬p339 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3738 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p209 G) → (p339 G) → (p379 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3745 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p210 G) → (p377 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3746 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p210 G) → (p341 G) → (¬p342 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3747 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p210 G) → (p342 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3749 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p210 G) → (p342 G) → (¬p343 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3750 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p210 G) → (p343 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3752 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p210 G) → (p343 G) → (¬p344 G) → (p379 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3760 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p211 G) → (p346 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3761 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p211 G) → (p378 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3762 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p211 G) → (p346 G) → (¬p347 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3763 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p211 G) → (p347 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3766 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p211 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3775 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p212 G) → (p351 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3778 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p212 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3789 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p213 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3790 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p213 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3792 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p213 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3799 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p214 G) → (p360 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3809 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p215 G) → (p381 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3810 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p215 G) → (p341 G) → (¬p342 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3811 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p215 G) → (p342 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3812 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p215 G) → (p382 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3813 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p215 G) → (p342 G) → (¬p343 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3814 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p215 G) → (p343 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3815 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p215 G) → (p383 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3816 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p215 G) → (p343 G) → (¬p344 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3817 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p215 G) → (p344 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3818 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p215 G) → (p384 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3819 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p215 G) → (p344 G) → (p384 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3827 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p216 G) → (p346 G) → (¬p347 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3828 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p216 G) → (p347 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3829 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p216 G) → (p383 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3830 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p216 G) → (p347 G) → (¬p348 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3831 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p216 G) → (p348 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3832 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p216 G) → (p384 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3833 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p216 G) → (p348 G) → (¬p349 G) → (p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3834 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p216 G) → (p349 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3841 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p217 G) → (p351 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3843 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p217 G) → (p351 G) → (¬p352 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3844 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p217 G) → (p352 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3847 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p217 G) → (p353 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3848 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p217 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3853 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p218 G) → (p355 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3859 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p218 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3860 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p218 G) → (p358 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3861 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p218 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3867 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p219 G) → (p360 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3870 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p219 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3871 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p219 G) → (p362 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3872 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p219 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3882 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p220 G) → (p387 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3883 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p220 G) → (p347 G) → (¬p348 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3884 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p220 G) → (p348 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3885 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p220 G) → (p388 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3886 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p220 G) → (p348 G) → (¬p349 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3887 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p220 G) → (p349 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3888 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p220 G) → (p389 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3889 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p220 G) → (p349 G) → (p389 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3898 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p221 G) → (p352 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3900 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p221 G) → (p352 G) → (¬p353 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3901 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p221 G) → (p353 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3902 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p221 G) → (p389 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3903 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p221 G) → (p353 G) → (¬p354 G) → (p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3904 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p221 G) → (p354 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3911 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p222 G) → (p356 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3914 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p222 G) → (p357 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3917 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p222 G) → (p358 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3918 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p222 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3929 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p223 G) → (p362 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3930 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p223 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3931 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p223 G) → (p364 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3941 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p224 G) → (p352 G) → (¬p353 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3943 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p224 G) → (p393 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3944 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p224 G) → (p353 G) → (¬p354 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3945 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p224 G) → (p354 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3946 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p224 G) → (p394 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3947 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p224 G) → (p354 G) → (p394 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3956 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p225 G) → (p357 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3959 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p225 G) → (p358 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3960 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p225 G) → (p394 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3961 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p225 G) → (p358 G) → (¬p359 G) → (p394 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3962 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p225 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3972 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p226 G) → (p362 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3975 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p226 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3976 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p226 G) → (p364 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3987 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p227 G) → (p358 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3988 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p227 G) → (p398 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3989 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p227 G) → (p358 G) → (¬p359 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3990 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p227 G) → (p359 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3991 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p227 G) → (p399 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3992 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p227 G) → (p359 G) → (p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4004 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p228 G) → (p363 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4006 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p228 G) → (p363 G) → (¬p364 G) → (p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4007 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p228 G) → (p364 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4016 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p229 G) → (p402 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4018 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p229 G) → (p363 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4019 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p229 G) → (p403 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4021 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p229 G) → (p364 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0 v1 v2

theorem h4022 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p229 G) → (p404 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

end Green28R16.Case04x09K17

