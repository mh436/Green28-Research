import Case05x06K17Base9

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h3369 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p284 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3370 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p313 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3371 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p130 G) → (p284 G) → (¬p285 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3372 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p285 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3373 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p314 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3374 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p130 G) → (p285 G) → (¬p286 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3375 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p286 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3376 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p315 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3377 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p130 G) → (p286 G) → (¬p287 G) → (p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3378 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p130 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3380 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p281 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3383 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p282 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3384 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p317 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3385 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p131 G) → (p282 G) → (¬p283 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3386 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p283 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3387 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p318 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3388 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p131 G) → (p283 G) → (¬p284 G) → (p318 G) → (¬p319 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3389 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p284 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3390 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p319 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3391 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p131 G) → (p284 G) → (¬p285 G) → (p319 G) → (¬p320 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3392 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p285 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3393 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p320 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3394 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p131 G) → (p285 G) → (¬p286 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3395 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p286 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3396 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p321 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3397 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p131 G) → (p286 G) → (¬p287 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3398 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p287 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3399 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p131 G) → (p322 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3400 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p131 G) → (p287 G) → (p322 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3402 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p132 G) → (p253 G) → (¬p254 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3405 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p132 G) → (p254 G) → (¬p255 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3408 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p132 G) → (p255 G) → (¬p256 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3411 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p132 G) → (p256 G) → (¬p257 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3414 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p132 G) → (p257 G) → (¬p258 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3417 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p132 G) → (p258 G) → (¬p259 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3422 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (¬p260 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3425 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (p260 G) → (¬p261 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3428 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (p261 G) → (¬p262 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3431 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (p262 G) → (¬p263 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3434 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (p263 G) → (¬p264 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3437 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (p264 G) → (¬p265 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3440 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (p265 G) → (¬p266 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3443 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p133 G) → (p266 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3448 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p134 G) → (p267 G) → (¬p268 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3451 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p134 G) → (p268 G) → (¬p269 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3454 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p134 G) → (p269 G) → (¬p270 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3457 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p134 G) → (p270 G) → (¬p271 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3460 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p134 G) → (p271 G) → (¬p272 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3463 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p134 G) → (p272 G) → (¬p273 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3470 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p135 G) → (p274 G) → (¬p275 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3473 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p135 G) → (p275 G) → (¬p276 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3476 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p135 G) → (p276 G) → (¬p277 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3479 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p135 G) → (p277 G) → (¬p278 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3482 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p135 G) → (p278 G) → (¬p279 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3497 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p136 G) → (p283 G) → (¬p284 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3500 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p136 G) → (p284 G) → (¬p285 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3504 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (¬p260 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3507 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p337 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3509 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p262 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3510 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p338 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3511 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p137 G) → (p262 G) → (¬p263 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3512 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p263 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3513 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p339 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3514 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p137 G) → (p263 G) → (¬p264 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3515 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p264 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3516 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p340 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3517 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p137 G) → (p264 G) → (¬p265 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3518 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p265 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3519 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p341 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3520 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p137 G) → (p265 G) → (¬p266 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3521 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p266 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3522 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p342 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3523 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p137 G) → (p266 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3524 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p137 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3529 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p268 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3530 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p338 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3531 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p138 G) → (p268 G) → (¬p269 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3532 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p269 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3533 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p339 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3534 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p138 G) → (p269 G) → (¬p270 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3535 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p270 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3536 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p340 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3537 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p138 G) → (p270 G) → (¬p271 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3538 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p271 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3539 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p341 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3540 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p138 G) → (p271 G) → (¬p272 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3541 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p272 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3542 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p342 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3543 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p138 G) → (p272 G) → (¬p273 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3544 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p273 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3545 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p138 G) → (p343 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3546 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p138 G) → (p273 G) → (p343 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3549 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p274 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3552 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p275 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3553 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p339 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3554 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p139 G) → (p275 G) → (¬p276 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3555 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p276 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3556 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p340 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3557 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p139 G) → (p276 G) → (¬p277 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3558 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p277 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3559 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p341 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3560 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p139 G) → (p277 G) → (¬p278 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3561 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p278 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3562 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p342 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3563 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p139 G) → (p278 G) → (¬p279 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3564 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p279 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3565 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p343 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3566 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p139 G) → (p279 G) → (¬p280 G) → (p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3567 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p139 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3569 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (¬p338 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3571 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p281 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3574 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p282 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3576 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p140 G) → (p282 G) → (¬p283 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3577 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p283 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3578 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p341 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3579 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p140 G) → (p283 G) → (¬p284 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3580 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p284 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3581 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p342 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3582 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p140 G) → (p284 G) → (¬p285 G) → (p342 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3583 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p285 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3584 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p343 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3585 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p140 G) → (p285 G) → (¬p286 G) → (p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3586 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3587 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p140 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3591 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p344 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3594 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p345 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3595 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p141 G) → (p269 G) → (¬p270 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3596 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p270 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3597 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p346 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3598 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p141 G) → (p270 G) → (¬p271 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3599 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p271 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3600 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p347 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3601 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p141 G) → (p271 G) → (¬p272 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3602 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p272 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3603 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p348 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3604 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p141 G) → (p272 G) → (¬p273 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3605 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p273 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3606 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p349 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3607 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p141 G) → (p273 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3608 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p141 G) → (p350 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3612 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p142 G) → (p274 G) → (¬p275 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3613 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p275 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3614 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p345 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3616 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p276 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3617 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p346 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3618 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p142 G) → (p276 G) → (¬p277 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3619 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p277 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3620 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p347 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3621 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p142 G) → (p277 G) → (¬p278 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3622 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p278 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3623 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p348 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3624 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p142 G) → (p278 G) → (¬p279 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3625 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p279 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3626 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p349 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3627 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p142 G) → (p279 G) → (¬p280 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3628 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p280 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3629 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p142 G) → (p350 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3630 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p142 G) → (p280 G) → (p350 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3633 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p281 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3634 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p345 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3636 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p282 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3637 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p346 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3638 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p143 G) → (p282 G) → (¬p283 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3639 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p283 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3640 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p347 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3641 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p143 G) → (p283 G) → (¬p284 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3642 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p284 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3643 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p348 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3644 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p143 G) → (p284 G) → (¬p285 G) → (p348 G) → (¬p349 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3645 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p285 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3646 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p349 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3647 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p143 G) → (p285 G) → (¬p286 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3648 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p286 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3649 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p350 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3650 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p143 G) → (p286 G) → (¬p287 G) → (p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3651 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p143 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3655 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p351 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3657 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p276 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3658 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p352 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3659 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p144 G) → (p276 G) → (¬p277 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3660 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p277 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3661 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p353 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3662 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p144 G) → (p277 G) → (¬p278 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3663 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p278 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3664 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p354 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3665 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p144 G) → (p278 G) → (¬p279 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3666 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p279 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3667 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p355 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3668 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p144 G) → (p279 G) → (¬p280 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3669 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p280 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3670 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p356 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3671 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p144 G) → (p280 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3672 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p144 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3677 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p282 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3678 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p352 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3679 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p145 G) → (p282 G) → (¬p283 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3680 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p283 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3681 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p353 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3682 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p145 G) → (p283 G) → (¬p284 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3683 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p284 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3684 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p354 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3685 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p145 G) → (p284 G) → (¬p285 G) → (p354 G) → (¬p355 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3686 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p285 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3687 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p355 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3688 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p145 G) → (p285 G) → (¬p286 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3689 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p286 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3690 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p356 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3691 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p145 G) → (p286 G) → (¬p287 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3692 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p287 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3693 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p145 G) → (p357 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3694 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p145 G) → (p287 G) → (p357 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3698 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p358 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3701 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p359 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3703 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p284 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3704 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p360 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3706 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p285 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3707 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p361 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3709 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p286 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3710 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p362 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3712 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p287 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3713 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p363 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3714 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p146 G) → (p287 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3715 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p146 G) → (p364 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3716 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (¬p295 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3719 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (p295 G) → (¬p296 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3722 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (p296 G) → (¬p297 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3725 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (p297 G) → (¬p298 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3728 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (p298 G) → (¬p299 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3731 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (p299 G) → (¬p300 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3734 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (p300 G) → (¬p301 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3737 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p147 G) → (p301 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3739 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p148 G) → (¬p302 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3742 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p148 G) → (p302 G) → (¬p303 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3745 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p148 G) → (p303 G) → (¬p304 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3748 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p148 G) → (p304 G) → (¬p305 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3751 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p148 G) → (p305 G) → (¬p306 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3754 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p148 G) → (p306 G) → (¬p307 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3757 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p148 G) → (p307 G) → (¬p308 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3767 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p149 G) → (p310 G) → (¬p311 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3770 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p149 G) → (p311 G) → (¬p312 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x06K17

