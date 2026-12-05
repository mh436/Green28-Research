import Case05x07K16Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h3507 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p188 G) → (p310 G) → (¬p311 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3509 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p371 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3510 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p188 G) → (p311 G) → (¬p312 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3511 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p312 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3512 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p188 G) → (p372 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3513 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p188 G) → (p312 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3516 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p313 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3519 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p314 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3520 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p370 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3521 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p189 G) → (p314 G) → (¬p315 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3522 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p315 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3523 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p371 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3524 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p189 G) → (p315 G) → (¬p316 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3525 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p316 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3526 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p372 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3527 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p189 G) → (p316 G) → (¬p317 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3528 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p189 G) → (p317 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3532 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p190 G) → (p318 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3535 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p190 G) → (p319 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3537 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p190 G) → (p319 G) → (¬p320 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3538 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p190 G) → (p320 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3540 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p190 G) → (p320 G) → (¬p321 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3541 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p190 G) → (p321 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3542 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p190 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3547 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p191 G) → (p323 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3550 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p191 G) → (p324 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3553 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p191 G) → (p325 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3554 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p191 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3555 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p191 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3559 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p192 G) → (p373 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3560 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p192 G) → (p309 G) → (¬p310 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3562 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p192 G) → (p374 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3563 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p192 G) → (p310 G) → (¬p311 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3565 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p192 G) → (p375 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3566 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p192 G) → (p311 G) → (¬p312 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3568 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p192 G) → (p376 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3569 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p192 G) → (p312 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3570 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p192 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3576 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p193 G) → (p374 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3577 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p193 G) → (p314 G) → (¬p315 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3578 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p193 G) → (p315 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3579 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p193 G) → (p375 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3580 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p193 G) → (p315 G) → (¬p316 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3581 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p193 G) → (p316 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3582 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p193 G) → (p376 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3583 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p193 G) → (p316 G) → (¬p317 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3584 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p193 G) → (p317 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3585 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p193 G) → (p377 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3586 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p193 G) → (p317 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3592 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p194 G) → (p319 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3594 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p194 G) → (p319 G) → (¬p320 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3595 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p194 G) → (p320 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3596 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p194 G) → (p376 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3597 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p194 G) → (p320 G) → (¬p321 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3598 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p194 G) → (p321 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3599 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p194 G) → (p377 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3600 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p194 G) → (p321 G) → (¬p322 G) → (p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3601 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p194 G) → (p322 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3608 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p195 G) → (p324 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3611 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p195 G) → (p325 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3613 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p195 G) → (p325 G) → (¬p326 G) → (p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3614 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p195 G) → (p326 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3615 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p195 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3619 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p196 G) → (p378 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3622 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p196 G) → (p379 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3623 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p196 G) → (p315 G) → (¬p316 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3625 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p196 G) → (p380 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3626 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p196 G) → (p316 G) → (¬p317 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3628 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p196 G) → (p381 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3629 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p196 G) → (p317 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3630 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p196 G) → (p382 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3637 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p197 G) → (p319 G) → (¬p320 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3638 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p197 G) → (p320 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3639 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p197 G) → (p380 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3640 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p197 G) → (p320 G) → (¬p321 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3641 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p197 G) → (p321 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3642 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p197 G) → (p381 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3643 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p197 G) → (p321 G) → (¬p322 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3644 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p197 G) → (p322 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3645 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p197 G) → (p382 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3646 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p197 G) → (p322 G) → (p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3652 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p198 G) → (p324 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3655 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p198 G) → (p325 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3658 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p198 G) → (p326 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3659 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p198 G) → (p382 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3660 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p198 G) → (p326 G) → (¬p327 G) → (p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3661 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p198 G) → (p327 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3668 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p199 G) → (p384 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3670 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p199 G) → (p321 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3671 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p199 G) → (p385 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3672 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p199 G) → (p321 G) → (¬p322 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3673 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p199 G) → (p322 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3674 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p199 G) → (p386 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3675 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p199 G) → (p322 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3676 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p199 G) → (p387 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3684 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p200 G) → (p325 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3685 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p200 G) → (p385 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3686 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p200 G) → (p325 G) → (¬p326 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3687 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p200 G) → (p326 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3688 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p200 G) → (p386 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3689 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p200 G) → (p326 G) → (¬p327 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3690 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p200 G) → (p327 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3691 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p200 G) → (p387 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3692 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p200 G) → (p327 G) → (p387 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3702 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p201 G) → (p390 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3704 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p201 G) → (p327 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3705 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p201 G) → (p391 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3706 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p201 G) → (p327 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3707 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p201 G) → (p392 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3708 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p202 G) → (¬p333 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3711 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p202 G) → (p333 G) → (¬p334 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3714 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p202 G) → (p334 G) → (¬p335 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3717 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p202 G) → (p335 G) → (¬p336 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3720 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p202 G) → (p336 G) → (¬p337 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3723 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p202 G) → (p337 G) → (p367 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3725 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p203 G) → (¬p338 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3728 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p203 G) → (p338 G) → (¬p339 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3731 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p203 G) → (p339 G) → (¬p340 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3734 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p203 G) → (p340 G) → (¬p341 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3737 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p203 G) → (p341 G) → (¬p342 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3741 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p204 G) → (¬p343 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3744 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p204 G) → (p343 G) → (¬p344 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3747 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p204 G) → (p344 G) → (¬p345 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3750 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p204 G) → (p345 G) → (¬p346 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3756 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p205 G) → (¬p348 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3759 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p205 G) → (p348 G) → (¬p349 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3762 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p205 G) → (p349 G) → (¬p350 G) → (p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3791 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p368 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3792 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p208 G) → (p338 G) → (¬p339 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3793 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p339 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3794 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p369 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3795 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p208 G) → (p339 G) → (¬p340 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3796 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p340 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3797 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p370 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3798 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p208 G) → (p340 G) → (¬p341 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3799 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p341 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3800 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p371 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3801 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p208 G) → (p341 G) → (¬p342 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3802 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p342 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3803 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p208 G) → (p372 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3804 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p208 G) → (p342 G) → (p372 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3809 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p209 G) → (p343 G) → (¬p344 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3810 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p209 G) → (p344 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3811 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p209 G) → (p370 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3812 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p209 G) → (p344 G) → (¬p345 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3813 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p209 G) → (p345 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3814 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p209 G) → (p371 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3815 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p209 G) → (p345 G) → (¬p346 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3816 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p209 G) → (p346 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3817 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p209 G) → (p372 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3818 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p209 G) → (p346 G) → (¬p347 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3819 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p209 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3823 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p210 G) → (p348 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3826 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p210 G) → (p349 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3827 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p210 G) → (p371 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3828 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p210 G) → (p349 G) → (¬p350 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3829 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p210 G) → (p350 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3830 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p210 G) → (p372 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3831 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p210 G) → (p350 G) → (¬p351 G) → (p372 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3832 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p210 G) → (p351 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3833 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p210 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3836 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p211 G) → (¬p370 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3838 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p211 G) → (p353 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3841 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p211 G) → (p354 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3844 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p211 G) → (p355 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3845 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p211 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3846 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p211 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3850 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p212 G) → (¬p371 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h3852 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p212 G) → (p358 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3855 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p212 G) → (p359 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3856 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p212 G) → (p360 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3857 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p212 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3858 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p212 G) → (p362 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3862 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p213 G) → (p343 G) → (¬p344 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3863 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p344 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3864 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p374 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3865 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p213 G) → (p344 G) → (¬p345 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3866 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p345 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3867 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p375 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3868 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p213 G) → (p345 G) → (¬p346 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3869 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p346 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3870 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p376 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3871 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p213 G) → (p346 G) → (¬p347 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3872 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p347 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3873 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p213 G) → (p377 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3874 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p213 G) → (p347 G) → (p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3880 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p214 G) → (p349 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3882 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p214 G) → (p349 G) → (¬p350 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3883 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p214 G) → (p350 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3884 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p214 G) → (p376 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3885 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p214 G) → (p350 G) → (¬p351 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3886 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p214 G) → (p351 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3887 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p214 G) → (p377 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3888 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p214 G) → (p351 G) → (¬p352 G) → (p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3889 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p214 G) → (p352 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3893 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p215 G) → (p353 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3895 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p215 G) → (p353 G) → (¬p354 G) → (p375 G) → (¬p376 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3896 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p215 G) → (p354 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3899 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p215 G) → (p355 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3901 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p215 G) → (p355 G) → (¬p356 G) → (p377 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3902 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p215 G) → (p356 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3903 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p215 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3908 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p216 G) → (p358 G) → (¬p376 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3911 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p216 G) → (p359 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3914 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p216 G) → (p360 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3915 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p216 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3916 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p216 G) → (p362 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3922 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p217 G) → (p379 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3923 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p217 G) → (p349 G) → (¬p350 G) → (p379 G) → (¬p380 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3924 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p217 G) → (p350 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3925 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p217 G) → (p380 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3926 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p217 G) → (p350 G) → (¬p351 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3927 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p217 G) → (p351 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3928 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p217 G) → (p381 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3929 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p217 G) → (p351 G) → (¬p352 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3930 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p217 G) → (p352 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3931 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p217 G) → (p382 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3932 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p217 G) → (p352 G) → (p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3938 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p218 G) → (p354 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3939 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p218 G) → (p380 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3941 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p218 G) → (p355 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3942 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p218 G) → (p381 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3943 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p218 G) → (p355 G) → (¬p356 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3944 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p218 G) → (p356 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3945 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p218 G) → (p382 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3946 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p218 G) → (p356 G) → (¬p357 G) → (p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3947 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p218 G) → (p357 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3954 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p219 G) → (p359 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3957 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p219 G) → (p360 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3960 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p219 G) → (p361 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3961 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p219 G) → (p362 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3969 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p220 G) → (p355 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3970 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p220 G) → (p385 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3971 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p220 G) → (p355 G) → (¬p356 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3972 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p220 G) → (p356 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3973 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p220 G) → (p386 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3974 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p220 G) → (p356 G) → (¬p357 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3975 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p220 G) → (p357 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3976 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p220 G) → (p387 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3977 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p220 G) → (p357 G) → (p387 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x07K16

