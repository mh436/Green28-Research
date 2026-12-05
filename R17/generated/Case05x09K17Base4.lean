import Case05x09K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x09K17

theorem h4100 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p260 G) → (p538 G) → (¬p445 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4101 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p260 G) → (p445 G) → (¬p446 G) → (p538 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=8) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4102 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p260 G) → (p446 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4135 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p263 G) → (p445 G) → (¬p446 G) → (p541 G) → (¬p542 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=8) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4138 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p263 G) → (p446 G) → (p542 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=8) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4146 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p264 G) → (p544 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4161 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p265 G) → (p546 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4171 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p266 G) → (p549 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4172 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p266 G) → (p550 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4173 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p267 G) → (¬p451 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h4174 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p267 G) → (p451 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h4175 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p267 G) → (p483 G) → (¬p451 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h4176 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p267 G) → (p451 G) → (¬p452 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4177 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p267 G) → (p452 G) → (¬p484 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4178 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p267 G) → (p484 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4179 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p267 G) → (p452 G) → (¬p453 G) → (p484 G) → (¬p485 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4187 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p268 G) → (¬p455 G) → (p483 G) → (¬p484 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4222 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p271 G) → (¬p486 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4258 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p275 G) → (¬p455 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4260 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p275 G) → (p487 G) → (¬p455 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4261 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p275 G) → (p455 G) → (¬p456 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4264 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p275 G) → (p456 G) → (¬p457 G) → (p488 G) → (¬p489 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4267 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p275 G) → (p457 G) → (¬p458 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4272 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p276 G) → (¬p459 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4274 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p276 G) → (p488 G) → (¬p459 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4275 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p276 G) → (p459 G) → (¬p460 G) → (p488 G) → (¬p489 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4286 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p277 G) → (p463 G) → (¬p489 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4288 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p277 G) → (p463 G) → (¬p464 G) → (p489 G) → (¬p490 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4296 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p278 G) → (¬p489 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4301 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p278 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4309 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p279 G) → (p471 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=3) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4360 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p284 G) → (p467 G) → (¬p493 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4366 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p284 G) → (p469 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4399 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p288 G) → (p463 G) → (¬p464 G) → (p495 G) → (¬p496 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4400 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p288 G) → (p464 G) → (¬p496 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4401 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p288 G) → (p496 G) → (¬p464 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4402 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p288 G) → (p464 G) → (¬p465 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4403 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p288 G) → (p465 G) → (¬p497 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4404 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p288 G) → (p497 G) → (¬p465 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4405 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p288 G) → (p465 G) → (¬p466 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4407 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p288 G) → (p498 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4408 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p288 G) → (p466 G) → (p498 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4413 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p289 G) → (p467 G) → (¬p468 G) → (p496 G) → (¬p497 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4416 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p289 G) → (p468 G) → (¬p469 G) → (p497 G) → (¬p498 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4417 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p289 G) → (p469 G) → (¬p498 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4419 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p289 G) → (p469 G) → (¬p470 G) → (p498 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4454 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p293 G) → (p467 G) → (¬p468 G) → (p499 G) → (¬p500 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4457 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p293 G) → (p468 G) → (¬p469 G) → (p500 G) → (¬p501 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4460 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p293 G) → (p469 G) → (¬p470 G) → (p501 G) → (¬p502 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4461 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p293 G) → (p470 G) → (¬p502 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4462 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p293 G) → (p502 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4463 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p293 G) → (p470 G) → (p502 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4503 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p297 G) → (p472 G) → (¬p473 G) → (p504 G) → (¬p505 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4506 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p297 G) → (p473 G) → (¬p474 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4517 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p298 G) → (p476 G) → (¬p477 G) → (p505 G) → (¬p506 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4520 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p298 G) → (p477 G) → (¬p478 G) → (p506 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4539 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p300 G) → (p476 G) → (¬p477 G) → (p508 G) → (¬p509 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4540 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p300 G) → (p477 G) → (¬p509 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4542 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p300 G) → (p477 G) → (¬p478 G) → (p509 G) → (¬p510 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4543 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p300 G) → (p478 G) → (¬p510 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4545 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p300 G) → (p478 G) → (p510 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4556 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p301 G) → (p481 G) → (¬p482 G) → (p510 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4557 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p301 G) → (p482 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4565 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p302 G) → (p481 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4567 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p302 G) → (p481 G) → (¬p482 G) → (p513 G) → (¬p514 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4568 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p302 G) → (p482 G) → (¬p514 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4569 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p302 G) → (p514 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4570 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p302 G) → (p482 G) → (p514 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=8) (k:=3) (l:=7) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4572 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p303 G) → (p451 G) → (¬p452 G) → (¬p519 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h4575 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p303 G) → (p452 G) → (¬p453 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4578 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p303 G) → (p453 G) → (¬p454 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4583 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p304 G) → (¬p455 G) → (¬p519 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4586 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p304 G) → (p455 G) → (¬p456 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4589 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p304 G) → (p456 G) → (¬p457 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4592 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p304 G) → (p457 G) → (¬p458 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4597 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p305 G) → (¬p459 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4600 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p305 G) → (p459 G) → (¬p460 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4603 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p305 G) → (p460 G) → (¬p461 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4610 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p306 G) → (¬p463 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4613 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p306 G) → (p463 G) → (¬p464 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4616 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p306 G) → (p464 G) → (¬p465 G) → (p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h4622 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p307 G) → (¬p467 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4657 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p311 G) → (¬p455 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4661 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p311 G) → (p456 G) → (¬p457 G) → (p523 G) → (¬p524 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4664 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p311 G) → (p457 G) → (¬p458 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4673 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p312 G) → (p460 G) → (¬p524 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4675 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p312 G) → (p460 G) → (¬p461 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4678 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p312 G) → (p461 G) → (¬p462 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4686 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p313 G) → (p463 G) → (¬p464 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4687 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p313 G) → (p464 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4689 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p313 G) → (p464 G) → (¬p465 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4697 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p314 G) → (p467 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4702 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p314 G) → (p468 G) → (¬p469 G) → (p526 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4703 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p314 G) → (p469 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=4) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4709 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p315 G) → (p471 G) → (¬p526 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4718 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p316 G) → (¬p526 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h4736 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p318 G) → (p527 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4739 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p318 G) → (p528 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4742 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p318 G) → (p529 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4744 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p318 G) → (p530 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4750 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p319 G) → (p528 G) → (¬p464 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4751 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p319 G) → (p464 G) → (¬p465 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4753 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p319 G) → (p529 G) → (¬p465 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4756 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p319 G) → (p530 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4762 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p320 G) → (p467 G) → (¬p468 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4763 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p320 G) → (p468 G) → (¬p529 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4765 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p320 G) → (p468 G) → (¬p469 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4766 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p320 G) → (p469 G) → (¬p530 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4768 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p320 G) → (p469 G) → (¬p470 G) → (p530 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4773 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p321 G) → (p471 G) → (¬p529 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4775 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p321 G) → (p471 G) → (¬p472 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4776 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p321 G) → (p472 G) → (¬p530 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4778 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p321 G) → (p472 G) → (¬p473 G) → (p530 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4783 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p322 G) → (¬p529 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h4785 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p322 G) → (p475 G) → (¬p530 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4788 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p322 G) → (p476 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4796 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p323 G) → (p479 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4806 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p324 G) → (p532 G) → (¬p465 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4818 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p325 G) → (p468 G) → (¬p469 G) → (p532 G) → (¬p533 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4821 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p325 G) → (p469 G) → (¬p470 G) → (p533 G) → (¬p534 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4823 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p325 G) → (p534 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4824 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p325 G) → (p470 G) → (p534 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4835 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p326 G) → (p473 G) → (¬p474 G) → (p534 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4836 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p326 G) → (p474 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4847 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p327 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4855 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p328 G) → (p480 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4867 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p329 G) → (p537 G) → (¬p470 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4869 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p329 G) → (p538 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4890 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p331 G) → (p476 G) → (¬p477 G) → (p537 G) → (¬p538 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4893 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p331 G) → (p477 G) → (¬p478 G) → (p538 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4927 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p334 G) → (p477 G) → (¬p478 G) → (p541 G) → (¬p542 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4930 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p334 G) → (p478 G) → (p542 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4952 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p336 G) → (p545 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4967 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p337 G) → (p482 G) → (p546 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=8) (k:=4) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4979 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p338 G) → (p550 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4980 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p339 G) → (¬p487 G) → (¬p519 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4983 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p339 G) → (p487 G) → (¬p488 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4986 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p339 G) → (p488 G) → (¬p489 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4989 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p339 G) → (p489 G) → (¬p490 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4994 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p340 G) → (¬p491 G) → (p519 G) → (¬p520 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4997 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p340 G) → (p491 G) → (¬p492 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5000 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p340 G) → (p492 G) → (¬p493 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5007 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p341 G) → (¬p495 G) → (p520 G) → (¬p521 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h5010 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p341 G) → (p495 G) → (¬p496 G) → (p521 G) → (¬p522 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5068 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p347 G) → (p491 G) → (¬p492 G) → (p523 G) → (¬p524 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5071 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p347 G) → (p492 G) → (¬p493 G) → (p524 G) → (¬p525 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5074 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p347 G) → (p493 G) → (¬p494 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5083 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p348 G) → (p496 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5085 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p348 G) → (p496 G) → (¬p497 G) → (p525 G) → (¬p526 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5093 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p349 G) → (p499 G) → (¬p525 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h5103 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p350 G) → (¬p525 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h5114 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p351 G) → (¬p526 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h5144 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p354 G) → (p528 G) → (¬p496 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h5145 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p354 G) → (p496 G) → (¬p497 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5147 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p354 G) → (p529 G) → (¬p497 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5148 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p354 G) → (p497 G) → (¬p498 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5150 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p354 G) → (p530 G) → (¬p498 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h5151 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p354 G) → (p498 G) → (p530 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5156 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p355 G) → (p499 G) → (¬p500 G) → (p528 G) → (¬p529 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5157 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p355 G) → (p500 G) → (¬p529 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5158 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p355 G) → (p529 G) → (¬p500 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h5159 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p355 G) → (p500 G) → (¬p501 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5167 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p356 G) → (p503 G) → (¬p529 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5169 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p356 G) → (p503 G) → (¬p504 G) → (p529 G) → (¬p530 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5170 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p356 G) → (p504 G) → (¬p530 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5177 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p357 G) → (¬p529 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h5179 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p357 G) → (p507 G) → (¬p530 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5182 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p357 G) → (p508 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5187 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p358 G) → (¬p529 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h5190 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p358 G) → (p511 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h5212 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p360 G) → (p501 G) → (¬p502 G) → (p533 G) → (¬p534 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5215 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p360 G) → (p502 G) → (p534 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5223 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p361 G) → (p504 G) → (¬p505 G) → (p533 G) → (¬p534 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5227 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p361 G) → (p506 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5237 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p362 G) → (p509 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5246 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p363 G) → (p512 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5254 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p364 G) → (p515 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5264 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p365 G) → (p504 G) → (¬p505 G) → (p536 G) → (¬p537 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5265 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p365 G) → (p505 G) → (¬p537 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5266 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p365 G) → (p537 G) → (¬p505 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5267 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p365 G) → (p505 G) → (¬p506 G) → (p537 G) → (¬p538 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5269 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p365 G) → (p538 G) → (¬p506 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5270 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p365 G) → (p506 G) → (p538 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5278 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p366 G) → (p508 G) → (¬p509 G) → (p537 G) → (¬p538 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5281 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p366 G) → (p509 G) → (¬p510 G) → (p538 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5316 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p369 G) → (p510 G) → (p542 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5326 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p370 G) → (p542 G) → (¬p513 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5327 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p370 G) → (p513 G) → (¬p514 G) → (p542 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=7) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5328 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p370 G) → (p514 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5352 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p372 G) → (p514 G) → (p546 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=7) (k:=4) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5364 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p373 G) → (p518 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5376 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p374 G) → (p550 G) → (¬p518 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h5377 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p374 G) → (p518 G) → (p550 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=8) (k:=4) (l:=7) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=8) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=7) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h5378 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 4 + G.y 0)) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5379 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5380 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5381 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5383 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 0 + G.y 7 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5384 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5385 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5386 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5387 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5389 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5390 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 3 + G.y 4 = G.x 4 + G.y 3) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5391 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 4 + G.y 3) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5392 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 4 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5393 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 4 + G.y 3) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_4 := G.xStrict (i:=1) (j:=4) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_6 := G.yStrict (i:=3) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5394 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_7 := G.yStrict (i:=4) (j:=7) (by decide) (by decide)
  omega

theorem h5395 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5396 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5397 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 3 + G.y 7 = G.x 4 + G.y 6) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5398 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (¬ (G.x 1 + G.y 4 = G.x 4 + G.y 0)) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5399 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 3 + G.y 8 = G.x 4 + G.y 7) → (G.x 2 + G.y 8 = G.x 4 + G.y 6) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h5400 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 4 + G.y 4) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (¬ (G.x 0 + G.y 8 = G.x 2 + G.y 6)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h5401 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 3 + G.y 8 = G.x 4 + G.y 7) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h5402 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 3 + G.y 8 = G.x 4 + G.y 7) → (G.x 0 + G.y 7 = G.x 4 + G.y 2) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (¬ (G.x 0 + G.y 8 = G.x 2 + G.y 5)) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h5403 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5404 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5405 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 6 = G.x 3 + G.y 4)) → (G.x 0 + G.y 6 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h5406 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬ (G.x 2 + G.y 2 = G.x 4 + G.y 0)) → (G.x 0 + G.y 5 = G.x 4 + G.y 1) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5408 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (¬ (G.x 0 + G.y 3 = G.x 4 + G.y 0)) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → (G.x 0 + G.y 2 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_7 := G.yStrict (i:=4) (j:=7) (by decide) (by decide)
  omega

theorem h5409 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 3 = G.x 3 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5410 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h5411 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 2 + G.y 3 = G.x 4 + G.y 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → (G.x 0 + G.y 3 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5413 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 2 = G.x 3 + G.y 0) → (G.x 2 + G.y 5 = G.x 4 + G.y 3) → (¬ (G.x 2 + G.y 2 = G.x 4 + G.y 0)) → (G.x 0 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_2 := G.yStrict (i:=0) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5414 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 4 + G.y 3) → (G.x 0 + G.y 4 = G.x 4 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5415 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 3) → (G.x 0 + G.y 4 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5416 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (G.x 0 + G.y 7 = G.x 4 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_7 := G.yStrict (i:=4) (j:=7) (by decide) (by decide)
  omega

theorem h5417 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (¬ (G.x 2 + G.y 2 = G.x 4 + G.y 0)) → (G.x 2 + G.y 6 = G.x 3 + G.y 5) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 7 = G.x 1 + G.y 6) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h5418 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 2 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5420 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 2 = G.x 3 + G.y 1) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (¬ (G.x 0 + G.y 5 = G.x 1 + G.y 4)) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5421 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 5 = G.x 3 + G.y 3) → False := by
  intro v0 v1 v2
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5422 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 2 + G.y 5 = G.x 3 + G.y 4) → (G.x 1 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 7 = G.x 3 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5423 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 3 + G.y 2) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h5424 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 3 + G.y 5) → (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_3 := G.xStrict (i:=1) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5425 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 4 + G.y 1) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 3 + G.y 8 = G.x 4 + G.y 7) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h5426 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 0 + G.y 7 = G.x 4 + G.y 3) → (G.x 0 + G.y 5 = G.x 3 + G.y 3) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have x0_2 := G.xStrict (i:=0) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5427 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_4 := G.xStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  omega

theorem h5428 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (G.x 1 + G.y 7 = G.x 4 + G.y 4) → (G.x 1 + G.y 8 = G.x 2 + G.y 7) → (G.x 2 + G.y 8 = G.x 3 + G.y 7) → (G.x 2 + G.y 7 = G.x 4 + G.y 5) → (G.x 0 + G.y 4 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_7 := G.yStrict (i:=5) (j:=7) (by decide) (by decide)
  have y7_8 := G.yStrict (i:=7) (j:=8) (by decide) (by decide)
  omega

theorem h5435 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 4 + G.y 0)) → (G.x 0 + G.y 4 = G.x 3 + G.y 1) → (G.x 0 + G.y 3 = G.x 3 + G.y 0) → (G.x 0 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have x2_3 := G.xStrict (i:=2) (j:=3) (by decide) (by decide)
  have x3_4 := G.xStrict (i:=3) (j:=4) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case05x09K17

