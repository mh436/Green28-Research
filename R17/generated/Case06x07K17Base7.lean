import Case06x07K17Base6

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h3379 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p159 G) → (p397 G) → (¬p457 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3380 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p159 G) → (p457 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3381 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p159 G) → (p397 G) → (¬p398 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3382 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p159 G) → (p398 G) → (¬p458 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3384 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p159 G) → (p398 G) → (p458 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3395 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p160 G) → (p397 G) → (¬p398 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3397 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p160 G) → (p462 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3398 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p160 G) → (p398 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3399 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p160 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3400 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p161 G) → (¬p344 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=4) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h3401 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p161 G) → (¬p346 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3402 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p161 G) → (p346 G) → (¬p348 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3404 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p161 G) → (p469 G) → (¬p348 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3412 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p161 G) → (p472 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h3414 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p162 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3415 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p162 G) → (p354 G) → (¬p356 G) → (¬p469 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3416 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p162 G) → (p356 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3417 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p162 G) → (p469 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3418 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p162 G) → (p356 G) → (¬p358 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3419 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p162 G) → (p358 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3420 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p162 G) → (p470 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3421 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p162 G) → (p358 G) → (¬p360 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3422 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p162 G) → (p360 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3429 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p163 G) → (¬p364 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3430 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p163 G) → (p364 G) → (¬p469 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3431 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p163 G) → (p469 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3432 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p163 G) → (p364 G) → (¬p366 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3433 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p163 G) → (p366 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3434 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p163 G) → (p470 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3435 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p163 G) → (p366 G) → (¬p368 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3436 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p163 G) → (p368 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3437 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p163 G) → (p471 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3438 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p163 G) → (p368 G) → (¬p370 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3439 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p163 G) → (p370 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3445 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p164 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3446 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p164 G) → (¬p374 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3447 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p164 G) → (p374 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3448 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p164 G) → (p470 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3449 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p164 G) → (p374 G) → (¬p376 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3450 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p164 G) → (p376 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3452 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p164 G) → (p376 G) → (¬p378 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3453 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p164 G) → (p378 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3455 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p164 G) → (p378 G) → (¬p380 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3456 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p164 G) → (p380 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3460 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p165 G) → (¬p469 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3461 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p165 G) → (¬p470 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3462 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p165 G) → (¬p384 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3463 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p165 G) → (p384 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3465 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p165 G) → (p384 G) → (¬p386 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3466 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p165 G) → (p386 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3468 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p165 G) → (p386 G) → (¬p388 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3469 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p165 G) → (p388 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3472 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p165 G) → (p390 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3475 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p166 G) → (¬p470 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3476 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p166 G) → (¬p471 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3478 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p166 G) → (p394 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3480 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p166 G) → (p394 G) → (¬p395 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3481 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p166 G) → (p395 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3485 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p166 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3487 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p167 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3488 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p167 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3491 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p167 G) → (p474 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3494 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p167 G) → (p475 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3497 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p167 G) → (p476 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3499 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p167 G) → (p477 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3500 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p167 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3501 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (¬p364 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3502 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p168 G) → (p364 G) → (¬p366 G) → (¬p474 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3503 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p366 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3504 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p474 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3505 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p168 G) → (p366 G) → (¬p368 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3506 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p368 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3507 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p475 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3508 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p168 G) → (p368 G) → (¬p370 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3509 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p370 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3510 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p476 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3511 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p168 G) → (p370 G) → (¬p372 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3512 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p372 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3513 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p477 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3514 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p168 G) → (p372 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3515 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p168 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3516 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p169 G) → (¬p374 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3517 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p374 G) → (¬p474 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3518 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p474 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3519 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p169 G) → (p374 G) → (¬p376 G) → (p474 G) → (¬p475 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3520 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p376 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3521 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p475 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3522 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p169 G) → (p376 G) → (¬p378 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3523 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p378 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3524 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p476 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3525 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p169 G) → (p378 G) → (¬p380 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3526 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p380 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3527 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p477 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3528 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p169 G) → (p380 G) → (¬p382 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3529 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p382 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3530 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p169 G) → (p478 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3531 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p169 G) → (p382 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3532 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (¬p474 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3534 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p384 G) → (¬p475 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3536 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p170 G) → (p384 G) → (¬p386 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3537 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p386 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3538 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p476 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3539 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p170 G) → (p386 G) → (¬p388 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3540 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p388 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3541 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p477 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3542 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p170 G) → (p388 G) → (¬p390 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3543 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p390 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3544 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p478 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3545 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p170 G) → (p390 G) → (¬p392 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3546 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p170 G) → (p392 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3550 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p171 G) → (p394 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3553 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p171 G) → (p395 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3555 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p171 G) → (p395 G) → (¬p396 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3556 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p171 G) → (p396 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3558 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p171 G) → (p396 G) → (¬p397 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3559 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p171 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3560 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p171 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3562 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p172 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3563 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p172 G) → (p366 G) → (¬p368 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3565 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p172 G) → (p479 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3566 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p172 G) → (p368 G) → (¬p370 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3567 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p172 G) → (p370 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3568 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p172 G) → (p480 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3569 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p172 G) → (p370 G) → (¬p372 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3571 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p172 G) → (p481 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3573 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p172 G) → (p482 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3575 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (¬p374 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3576 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p173 G) → (p374 G) → (¬p376 G) → (¬p479 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h3577 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p376 G) → (¬p479 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3578 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p479 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3579 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p173 G) → (p376 G) → (¬p378 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3580 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p378 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3581 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p480 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3582 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p173 G) → (p378 G) → (¬p380 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3583 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p380 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3584 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p481 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3585 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p173 G) → (p380 G) → (¬p382 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3586 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p382 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3587 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p482 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3588 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p173 G) → (p382 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3589 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p173 G) → (p483 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3593 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p174 G) → (p384 G) → (¬p386 G) → (p479 G) → (¬p480 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3594 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p386 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3595 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p480 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3596 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p174 G) → (p386 G) → (¬p388 G) → (p480 G) → (¬p481 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3597 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p388 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3598 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p481 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3599 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p174 G) → (p388 G) → (¬p390 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3600 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p390 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3601 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p482 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3602 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p174 G) → (p390 G) → (¬p392 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3603 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p392 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3604 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p174 G) → (p483 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3605 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p174 G) → (p392 G) → (p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3608 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p175 G) → (p394 G) → (¬p480 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3611 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p175 G) → (p395 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3613 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p175 G) → (p395 G) → (¬p396 G) → (p481 G) → (¬p482 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3614 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p175 G) → (p396 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3615 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p175 G) → (p482 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3616 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p175 G) → (p396 G) → (¬p397 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3617 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p175 G) → (p397 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3618 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p175 G) → (p483 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3619 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p175 G) → (p397 G) → (¬p398 G) → (p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3620 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p175 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3622 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p176 G) → (¬p376 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3625 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p176 G) → (p484 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3628 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p176 G) → (p485 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3631 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p176 G) → (p486 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3633 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p176 G) → (p487 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3634 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p176 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3638 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p177 G) → (p484 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3639 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p177 G) → (p386 G) → (¬p388 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3641 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p177 G) → (p485 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3642 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p177 G) → (p388 G) → (¬p390 G) → (p485 G) → (¬p486 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3643 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p177 G) → (p390 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3644 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p177 G) → (p486 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3645 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p177 G) → (p390 G) → (¬p392 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3646 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p177 G) → (p392 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3647 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p177 G) → (p487 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3648 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p177 G) → (p392 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3649 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p177 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3656 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p178 G) → (p395 G) → (¬p396 G) → (p485 G) → (¬p486 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3659 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p178 G) → (p396 G) → (¬p397 G) → (p486 G) → (¬p487 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3660 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p178 G) → (p397 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3661 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p178 G) → (p487 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3662 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p178 G) → (p397 G) → (¬p398 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3663 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p178 G) → (p398 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3664 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p178 G) → (p488 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3665 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p178 G) → (p398 G) → (p488 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3667 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p179 G) → (¬p386 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=4) (j:=4) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3670 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p179 G) → (p489 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3673 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p179 G) → (p490 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3674 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p179 G) → (p390 G) → (¬p392 G) → (p490 G) → (¬p491 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3676 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p179 G) → (p491 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3677 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p179 G) → (p392 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3678 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p179 G) → (p492 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3679 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p179 G) → (p493 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3689 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p180 G) → (p491 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3690 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p180 G) → (p397 G) → (¬p398 G) → (p491 G) → (¬p492 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3692 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p180 G) → (p492 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3693 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p180 G) → (p398 G) → (p492 G) → (¬p493 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3694 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p180 G) → (p493 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3702 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p181 G) → (p495 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3706 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p181 G) → (p398 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3707 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p181 G) → (p497 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3712 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p182 G) → (p348 G) → (¬p350 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3724 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p183 G) → (p356 G) → (¬p358 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3727 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p183 G) → (p358 G) → (¬p360 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3730 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p183 G) → (p360 G) → (¬p362 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3737 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p184 G) → (p364 G) → (¬p366 G) → (¬p504 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3740 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p184 G) → (p366 G) → (¬p368 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3743 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p184 G) → (p368 G) → (¬p370 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3746 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p184 G) → (p370 G) → (¬p372 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3749 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p184 G) → (p372 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3751 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p185 G) → (¬p374 G) → (¬p504 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3754 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p185 G) → (p374 G) → (¬p376 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3757 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p185 G) → (p376 G) → (¬p378 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3760 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p185 G) → (p378 G) → (¬p380 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3763 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p185 G) → (p380 G) → (¬p382 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3766 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p185 G) → (p382 G) → (p508 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3768 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p186 G) → (¬p384 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3771 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p186 G) → (p384 G) → (¬p386 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3774 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p186 G) → (p386 G) → (¬p388 G) → (p506 G) → (¬p507 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3777 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p186 G) → (p388 G) → (¬p390 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3780 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p186 G) → (p390 G) → (¬p392 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3790 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p187 G) → (p395 G) → (¬p396 G) → (p507 G) → (¬p508 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3793 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p187 G) → (p396 G) → (¬p397 G) → (p508 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3796 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (¬p354 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=5) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3797 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3798 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3801 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (p509 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3804 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (p510 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3806 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (p511 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3807 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (p512 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3808 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p188 G) → (p513 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3809 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (¬p364 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3810 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (¬p366 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3813 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (p509 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3814 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p189 G) → (p368 G) → (¬p370 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3815 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p189 G) → (p370 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

end Green28R16.Case06x07K17

