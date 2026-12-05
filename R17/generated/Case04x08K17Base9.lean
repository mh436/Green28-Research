import Case04x08K17Base8

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h3362 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p154 G) → (p293 G) → (¬p294 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3366 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p155 G) → (¬p295 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3369 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p155 G) → (p295 G) → (¬p296 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3372 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p155 G) → (p296 G) → (¬p297 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3375 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p155 G) → (p297 G) → (¬p298 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3378 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p155 G) → (p298 G) → (¬p299 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3384 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p156 G) → (¬p301 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3387 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p156 G) → (p301 G) → (¬p302 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3390 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p156 G) → (p302 G) → (¬p303 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3393 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p156 G) → (p303 G) → (¬p304 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3404 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p157 G) → (p307 G) → (¬p308 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3441 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p331 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3442 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p160 G) → (p289 G) → (¬p290 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3443 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p290 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3444 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p332 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3445 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p160 G) → (p290 G) → (¬p291 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3446 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p291 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3447 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p333 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3448 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p160 G) → (p291 G) → (¬p292 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3449 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p292 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3450 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p334 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3451 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p160 G) → (p292 G) → (¬p293 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3452 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p293 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3453 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p335 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3454 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p160 G) → (p293 G) → (¬p294 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3455 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p294 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3456 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p160 G) → (p336 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3457 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p160 G) → (p294 G) → (p336 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3460 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p295 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3461 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p332 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3462 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p161 G) → (p295 G) → (¬p296 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3463 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p296 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3464 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p333 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3465 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p161 G) → (p296 G) → (¬p297 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3466 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p297 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3467 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p334 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3468 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p161 G) → (p297 G) → (¬p298 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3469 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p298 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3470 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p335 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3471 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p161 G) → (p298 G) → (¬p299 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3472 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p299 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3473 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p336 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3474 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p161 G) → (p299 G) → (¬p300 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3475 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p161 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3477 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3479 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p301 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3482 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p302 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3483 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p334 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3484 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p162 G) → (p302 G) → (¬p303 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3485 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p303 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3486 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p335 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3487 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p162 G) → (p303 G) → (¬p304 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3488 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p304 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3489 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p336 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3490 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p162 G) → (p304 G) → (¬p305 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3491 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3492 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p162 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3494 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3497 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (p307 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3500 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (p308 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3503 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (p309 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3504 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (p336 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3506 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (p310 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3507 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (p311 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3508 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p163 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3512 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p164 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3514 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p164 G) → (p313 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3517 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p164 G) → (p314 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3520 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p164 G) → (p315 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3521 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p164 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3522 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p164 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3523 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p164 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3528 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p165 G) → (¬p335 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h3530 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p165 G) → (p319 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3532 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p165 G) → (p319 G) → (¬p320 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3533 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p165 G) → (p320 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3534 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p165 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3535 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p165 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3536 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p165 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3537 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p165 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=1) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3540 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p337 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3541 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p166 G) → (p295 G) → (¬p296 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3543 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p338 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3544 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p166 G) → (p296 G) → (¬p297 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3545 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p297 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3546 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p339 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3547 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p166 G) → (p297 G) → (¬p298 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3548 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p298 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3549 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p340 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3550 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p166 G) → (p298 G) → (¬p299 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3551 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p299 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3552 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p341 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3553 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p166 G) → (p299 G) → (¬p300 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3554 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p300 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3555 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p166 G) → (p342 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3556 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p166 G) → (p300 G) → (p342 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3562 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p302 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3563 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p339 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3564 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p167 G) → (p302 G) → (¬p303 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3565 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p303 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3566 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p340 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3567 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p167 G) → (p303 G) → (¬p304 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3568 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p304 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3569 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p341 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3570 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p167 G) → (p304 G) → (¬p305 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3571 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p305 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3572 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p342 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3573 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p167 G) → (p305 G) → (¬p306 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3574 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p167 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3578 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p307 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3581 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p308 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3583 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p168 G) → (p308 G) → (¬p309 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3584 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p309 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3585 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p341 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3586 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p168 G) → (p309 G) → (¬p310 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3587 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p310 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3588 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p342 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3589 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p168 G) → (p310 G) → (¬p311 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3590 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p311 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3591 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p168 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3594 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p169 G) → (¬p339 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3599 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p169 G) → (p314 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3601 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p169 G) → (p314 G) → (¬p315 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3602 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p169 G) → (p315 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3605 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p169 G) → (p316 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3606 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p169 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3607 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p169 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3613 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p170 G) → (p319 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3616 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p170 G) → (p320 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3618 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p170 G) → (p320 G) → (¬p321 G) → (p342 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3619 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p170 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3620 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p170 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3621 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p170 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3622 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p170 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3627 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p302 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3628 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p344 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3629 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p171 G) → (p302 G) → (¬p303 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3630 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p303 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3631 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p345 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3632 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p171 G) → (p303 G) → (¬p304 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3633 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p304 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3634 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p346 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3635 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p171 G) → (p304 G) → (¬p305 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3636 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p305 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3637 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p347 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3638 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p171 G) → (p305 G) → (¬p306 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3639 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p306 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3640 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p171 G) → (p348 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3641 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p171 G) → (p306 G) → (p348 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3644 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p307 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3650 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p309 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3651 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p346 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3652 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p172 G) → (p309 G) → (¬p310 G) → (p346 G) → (¬p347 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3653 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p310 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3654 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p347 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3655 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p172 G) → (p310 G) → (¬p311 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3656 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p311 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3657 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p348 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3658 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p172 G) → (p311 G) → (¬p312 G) → (p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3659 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p172 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3663 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p313 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3666 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p314 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3669 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p315 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3670 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p347 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3671 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p173 G) → (p315 G) → (¬p316 G) → (p347 G) → (¬p348 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3672 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p316 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3673 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p348 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3674 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p173 G) → (p316 G) → (¬p317 G) → (p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3675 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3676 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p173 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3681 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p174 G) → (p319 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3684 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p174 G) → (p320 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3687 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p174 G) → (p321 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3689 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p174 G) → (p321 G) → (¬p322 G) → (p348 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3690 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p174 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3691 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p174 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3692 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p174 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3698 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p350 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3701 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p351 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3702 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p175 G) → (p309 G) → (¬p310 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3703 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p310 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3704 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p352 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3705 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p175 G) → (p310 G) → (¬p311 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3706 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p311 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3707 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p353 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3708 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p175 G) → (p311 G) → (¬p312 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3709 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p312 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3710 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p175 G) → (p354 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3711 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p175 G) → (p312 G) → (p354 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3717 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p314 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3720 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p315 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3721 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p352 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3723 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p316 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3724 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p353 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3725 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p176 G) → (p316 G) → (¬p317 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3726 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p317 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3727 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p354 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3728 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p176 G) → (p317 G) → (¬p318 G) → (p354 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3729 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p176 G) → (p318 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3733 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p177 G) → (p319 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3736 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p177 G) → (p320 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3739 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p177 G) → (p321 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3742 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p177 G) → (p322 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3744 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p177 G) → (p322 G) → (¬p323 G) → (p354 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3745 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p177 G) → (p323 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3746 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p177 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3751 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p314 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3752 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p356 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3754 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p315 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3755 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p357 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3756 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p178 G) → (p315 G) → (¬p316 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3757 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p316 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3758 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p358 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3759 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p178 G) → (p316 G) → (¬p317 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3760 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p317 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3761 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p359 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3762 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p178 G) → (p317 G) → (¬p318 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3763 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p318 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3764 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p178 G) → (p360 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3765 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p178 G) → (p318 G) → (p360 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3768 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p319 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3771 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p320 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3772 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p357 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3774 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p321 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3775 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p358 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3777 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p322 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3778 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p359 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3779 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p179 G) → (p322 G) → (¬p323 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3780 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p323 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3781 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p360 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h3782 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p179 G) → (p323 G) → (¬p324 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3783 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p179 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=3) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3788 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p320 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3789 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p362 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3791 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p321 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3792 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p363 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3794 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p322 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3795 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p364 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3797 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p323 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h3798 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p180 G) → (p365 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

end Green28R16.Case04x08K17

