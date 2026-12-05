import Case05x08K17Base7

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h3643 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p185 G) → (p343 G) → (¬p345 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3646 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p185 G) → (p345 G) → (¬p347 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3650 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p186 G) → (¬p349 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3653 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p186 G) → (p349 G) → (¬p351 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3656 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p186 G) → (p351 G) → (¬p353 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3659 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p186 G) → (p353 G) → (¬p355 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3665 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p187 G) → (¬p359 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3668 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p187 G) → (p359 G) → (¬p361 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3671 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p187 G) → (p361 G) → (¬p363 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3682 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p188 G) → (p369 G) → (¬p370 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3687 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p189 G) → (¬p319 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3688 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p189 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3691 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p189 G) → (p459 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3692 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p189 G) → (p323 G) → (¬p325 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3694 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p189 G) → (p460 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3695 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p189 G) → (p325 G) → (¬p327 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3697 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p189 G) → (p461 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3699 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p189 G) → (p462 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h3700 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p189 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3701 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3704 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (p459 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3705 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p190 G) → (p331 G) → (¬p333 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3706 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (p333 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3707 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (p460 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3708 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p190 G) → (p333 G) → (¬p335 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3709 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (p335 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3710 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (p461 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3711 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p190 G) → (p335 G) → (¬p337 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3713 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (p462 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3714 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p190 G) → (p337 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3715 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p190 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3718 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p191 G) → (p459 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3719 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p191 G) → (p339 G) → (¬p341 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3722 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p191 G) → (p341 G) → (¬p343 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3725 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p191 G) → (p343 G) → (¬p345 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3728 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p191 G) → (p345 G) → (¬p347 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3730 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p191 G) → (p463 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3731 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p191 G) → (p347 G) → (p463 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3735 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p192 G) → (p460 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3736 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p192 G) → (p349 G) → (¬p351 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3737 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p192 G) → (p351 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3739 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p192 G) → (p351 G) → (¬p353 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3742 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p192 G) → (p353 G) → (¬p355 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3744 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p192 G) → (p463 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3745 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p192 G) → (p355 G) → (¬p357 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3751 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p193 G) → (p461 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3752 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p193 G) → (p359 G) → (¬p361 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3753 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p193 G) → (p361 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3755 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p193 G) → (p361 G) → (¬p363 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3757 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p193 G) → (p463 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3758 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p193 G) → (p363 G) → (¬p365 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3759 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p193 G) → (p365 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3767 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p194 G) → (p369 G) → (¬p370 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3770 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p194 G) → (p370 G) → (¬p371 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3771 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p194 G) → (p371 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3775 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p195 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3778 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p195 G) → (p464 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3779 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p195 G) → (p333 G) → (¬p335 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3781 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p195 G) → (p465 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3782 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p195 G) → (p335 G) → (¬p337 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3784 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p195 G) → (p466 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3786 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p195 G) → (p467 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3787 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p195 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3788 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p196 G) → (¬p339 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3791 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p196 G) → (p464 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3792 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p196 G) → (p341 G) → (¬p343 G) → (p464 G) → (¬p465 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3793 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p196 G) → (p343 G) → (¬p465 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3794 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p196 G) → (p465 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3795 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p196 G) → (p343 G) → (¬p345 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3797 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p196 G) → (p466 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3798 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p196 G) → (p345 G) → (¬p347 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3800 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p196 G) → (p467 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3801 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p196 G) → (p347 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3802 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p196 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3805 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p197 G) → (p464 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3808 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p197 G) → (p465 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3809 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p197 G) → (p351 G) → (¬p353 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3810 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p197 G) → (p353 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3811 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p197 G) → (p466 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3812 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p197 G) → (p353 G) → (¬p355 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3813 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p197 G) → (p355 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3814 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p197 G) → (p467 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3815 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p197 G) → (p355 G) → (¬p357 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3817 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p197 G) → (p468 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3818 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p197 G) → (p357 G) → (p468 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3822 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p465 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3824 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p361 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3825 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p466 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3826 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p198 G) → (p361 G) → (¬p363 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3827 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p363 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3828 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p467 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3829 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p198 G) → (p363 G) → (¬p365 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3830 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p365 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3831 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p468 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3832 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p198 G) → (p365 G) → (¬p367 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3833 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p198 G) → (p367 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3837 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p199 G) → (p369 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3840 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p199 G) → (p370 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3842 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p199 G) → (p370 G) → (¬p371 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3843 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p199 G) → (p371 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3845 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p199 G) → (p371 G) → (¬p372 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3846 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p199 G) → (p372 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3847 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p199 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3849 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p200 G) → (¬p341 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=4) (j:=3) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3852 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p200 G) → (p469 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3853 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p200 G) → (p343 G) → (¬p345 G) → (p469 G) → (¬p470 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3855 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p200 G) → (p470 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3856 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p200 G) → (p345 G) → (¬p347 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3858 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p200 G) → (p471 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3860 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p200 G) → (p472 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3861 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p200 G) → (p473 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3868 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p201 G) → (p470 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3869 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p201 G) → (p353 G) → (¬p355 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3871 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p201 G) → (p471 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3872 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p201 G) → (p355 G) → (¬p357 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3874 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p201 G) → (p472 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3875 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p201 G) → (p357 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3876 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p201 G) → (p473 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3883 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p202 G) → (p361 G) → (¬p363 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3884 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p202 G) → (p363 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3885 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p202 G) → (p471 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3886 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p202 G) → (p363 G) → (¬p365 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3887 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p202 G) → (p365 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3888 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p202 G) → (p472 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3889 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p202 G) → (p365 G) → (¬p367 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3890 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p202 G) → (p367 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3891 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p202 G) → (p473 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3892 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p202 G) → (p367 G) → (p473 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3898 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p203 G) → (p370 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3899 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p203 G) → (p471 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3900 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p203 G) → (p370 G) → (¬p371 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3901 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p203 G) → (p371 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3902 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p203 G) → (p472 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3903 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p203 G) → (p371 G) → (¬p372 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3904 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p203 G) → (p372 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3905 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p203 G) → (p473 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3906 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p203 G) → (p372 G) → (¬p373 G) → (p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3907 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p203 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3912 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p204 G) → (p474 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3915 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p204 G) → (p475 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3918 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p204 G) → (p476 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3920 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p204 G) → (p477 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3921 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p204 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3925 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p205 G) → (p474 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3928 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p205 G) → (p475 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3929 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p205 G) → (p363 G) → (¬p365 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3931 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p205 G) → (p476 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3932 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p205 G) → (p365 G) → (¬p367 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3933 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p205 G) → (p367 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3934 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p205 G) → (p477 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3935 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p205 G) → (p367 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3936 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p205 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3944 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p206 G) → (p371 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3946 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p206 G) → (p371 G) → (¬p372 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3947 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p206 G) → (p372 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3948 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p206 G) → (p477 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3949 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p206 G) → (p372 G) → (¬p373 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3950 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p206 G) → (p373 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3951 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p206 G) → (p478 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3952 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p206 G) → (p373 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3960 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p207 G) → (p480 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3963 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p207 G) → (p481 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3965 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p207 G) → (p482 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3966 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p207 G) → (p483 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3970 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p208 G) → (p479 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3973 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p208 G) → (p480 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3976 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p208 G) → (p481 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3978 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p208 G) → (p373 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3979 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p208 G) → (p482 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3980 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p208 G) → (p373 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3981 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p208 G) → (p483 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3992 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p209 G) → (p486 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3994 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p209 G) → (p487 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3995 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p209 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3996 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p210 G) → (¬p379 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3997 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p210 G) → (p379 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3999 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p210 G) → (p379 G) → (¬p380 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4000 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p210 G) → (p380 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4001 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p210 G) → (p415 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4002 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p210 G) → (p380 G) → (¬p381 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4003 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p210 G) → (p381 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4012 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p211 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h4013 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p211 G) → (¬p384 G) → (p414 G) → (¬p415 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4014 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p211 G) → (p384 G) → (¬p415 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4016 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p211 G) → (p384 G) → (¬p385 G) → (p415 G) → (¬p416 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4017 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p211 G) → (p385 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4019 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p211 G) → (p385 G) → (¬p386 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4027 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p212 G) → (¬p414 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h4028 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p212 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4030 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p212 G) → (p389 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4032 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p212 G) → (p389 G) → (¬p390 G) → (p416 G) → (¬p417 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4033 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p212 G) → (p390 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4036 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p212 G) → (p391 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4042 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p213 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4043 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p213 G) → (¬p416 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4045 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p213 G) → (p394 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4048 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p213 G) → (p395 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4052 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p213 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4055 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p214 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4057 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p214 G) → (¬p417 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4067 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p215 G) → (¬p415 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4069 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p215 G) → (¬p417 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4070 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p215 G) → (¬p418 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4088 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p217 G) → (¬p384 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4089 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p384 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4090 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p419 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4091 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p217 G) → (p384 G) → (¬p385 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4092 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p385 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4093 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p420 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4094 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p217 G) → (p385 G) → (¬p386 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4095 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p386 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4096 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p421 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4097 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p217 G) → (p386 G) → (¬p387 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4098 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p387 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4099 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p217 G) → (p422 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4100 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p217 G) → (p387 G) → (¬p388 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4103 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p217 G) → (p388 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4104 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (¬p419 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4105 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p218 G) → (¬p389 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4106 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (p389 G) → (¬p420 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4107 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (p420 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4108 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p218 G) → (p389 G) → (¬p390 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4109 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (p390 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4111 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p218 G) → (p390 G) → (¬p391 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4112 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (p391 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4113 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (p422 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4115 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (p392 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4118 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p218 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4120 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p219 G) → (¬p420 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4122 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p219 G) → (p394 G) → (¬p421 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4125 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p219 G) → (p395 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4127 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p219 G) → (p395 G) → (¬p396 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4128 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p219 G) → (p396 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4131 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p219 G) → (p397 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4132 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p219 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4134 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p220 G) → (¬p420 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4135 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p220 G) → (¬p421 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4137 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p220 G) → (p399 G) → (¬p422 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4140 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p220 G) → (p400 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4142 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p220 G) → (p400 G) → (¬p401 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x08K17

