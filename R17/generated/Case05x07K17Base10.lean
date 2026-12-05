import Case05x07K17Base9

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h3595 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p157 G) → (p420 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3599 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p415 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3601 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p303 G) → (¬p416 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3602 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p416 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3604 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p304 G) → (¬p417 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3605 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p417 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3606 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p158 G) → (p304 G) → (¬p305 G) → (p417 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3607 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p305 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3608 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p418 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3609 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p158 G) → (p305 G) → (¬p306 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3610 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p306 G) → (¬p419 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3611 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p419 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3612 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p158 G) → (p306 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3613 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p158 G) → (p420 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3621 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p159 G) → (p422 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3624 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p159 G) → (p423 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3625 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p159 G) → (p305 G) → (¬p306 G) → (p423 G) → (¬p424 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3627 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p159 G) → (p424 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3628 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p159 G) → (p306 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3629 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p159 G) → (p425 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3630 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p159 G) → (p426 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h3631 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p160 G) → (¬p313 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h3632 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p313 G) → (¬p349 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h3633 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p349 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h3634 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p160 G) → (p313 G) → (¬p314 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3635 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p314 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3636 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p350 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3637 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p160 G) → (p314 G) → (¬p315 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3638 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p315 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3639 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p351 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3640 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p160 G) → (p315 G) → (¬p316 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3641 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p316 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3642 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p352 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3643 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p160 G) → (p316 G) → (¬p317 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3644 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p317 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3645 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p353 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3646 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p160 G) → (p317 G) → (¬p318 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3648 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p160 G) → (p354 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3650 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3651 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p161 G) → (¬p319 G) → (p349 G) → (¬p350 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3652 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p319 G) → (¬p350 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3653 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p350 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3654 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p161 G) → (p319 G) → (¬p320 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3655 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p320 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3656 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p351 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3657 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p161 G) → (p320 G) → (¬p321 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3658 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p321 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3659 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p352 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3660 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p161 G) → (p321 G) → (¬p322 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3661 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p322 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3662 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p353 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3663 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p161 G) → (p322 G) → (¬p323 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3664 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p161 G) → (p323 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3668 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3669 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3670 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p162 G) → (¬p325 G) → (p350 G) → (¬p351 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3671 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p325 G) → (¬p351 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3673 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p162 G) → (p325 G) → (¬p326 G) → (p351 G) → (¬p352 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3674 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p326 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3675 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p352 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3676 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p162 G) → (p326 G) → (¬p327 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3677 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p327 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3678 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p353 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3680 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p328 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3683 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p329 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3684 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p162 G) → (p330 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3685 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (¬p349 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=2) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3686 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3687 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (¬p351 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3689 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (p331 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3691 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p163 G) → (p331 G) → (¬p332 G) → (p352 G) → (¬p353 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3692 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (p332 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3694 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p163 G) → (p332 G) → (¬p333 G) → (p353 G) → (¬p354 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3695 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (p333 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3698 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (p334 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3699 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (p335 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3700 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p163 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3702 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3703 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (¬p351 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3704 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3706 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (p337 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3709 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (p338 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3712 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (p339 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3713 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (p340 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3714 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3715 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p164 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3717 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (¬p350 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3719 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (¬p352 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3720 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (¬p353 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3722 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (p343 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3725 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h3726 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3727 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3728 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3729 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p165 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=0) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3730 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p166 G) → (¬p319 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3731 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p319 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3732 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p355 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3733 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p166 G) → (p319 G) → (¬p320 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3734 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p320 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3735 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p356 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3736 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p166 G) → (p320 G) → (¬p321 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3737 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p321 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3738 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p357 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3739 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p166 G) → (p321 G) → (¬p322 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3740 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p322 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3741 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p358 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3742 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p166 G) → (p322 G) → (¬p323 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3743 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p323 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3744 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p359 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3745 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p166 G) → (p323 G) → (¬p324 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3746 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p324 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3747 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p166 G) → (p360 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3748 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p166 G) → (p324 G) → (p360 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3749 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3750 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p167 G) → (¬p325 G) → (p355 G) → (¬p356 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3751 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p325 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3752 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p356 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3753 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p167 G) → (p325 G) → (¬p326 G) → (p356 G) → (¬p357 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3754 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p326 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3755 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p357 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3756 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p167 G) → (p326 G) → (¬p327 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3757 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p327 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3758 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p358 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3759 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p167 G) → (p327 G) → (¬p328 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3760 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p328 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3761 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p359 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3762 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p167 G) → (p328 G) → (¬p329 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3763 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p329 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3764 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p360 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3765 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p167 G) → (p329 G) → (¬p330 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3766 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p167 G) → (p330 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3767 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (¬p355 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3768 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3770 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p331 G) → (¬p357 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3772 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p168 G) → (p331 G) → (¬p332 G) → (p357 G) → (¬p358 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3773 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p332 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3774 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p358 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3775 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p168 G) → (p332 G) → (¬p333 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3776 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p333 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3777 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p359 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3778 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p168 G) → (p333 G) → (¬p334 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3779 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p334 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3780 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p360 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3781 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p168 G) → (p334 G) → (¬p335 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3782 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p335 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3783 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p168 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3785 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3786 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3788 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (p337 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3790 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p169 G) → (p337 G) → (¬p338 G) → (p358 G) → (¬p359 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3791 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (p338 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3792 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (p359 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3793 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p169 G) → (p338 G) → (¬p339 G) → (p359 G) → (¬p360 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3794 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (p339 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3796 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p169 G) → (p339 G) → (¬p340 G) → (p360 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3797 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (p340 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3798 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3799 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p169 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3801 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (¬p356 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3802 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (¬p357 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3803 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (¬p358 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3805 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (p343 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3808 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (p344 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3811 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3812 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3813 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3814 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p170 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3815 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p171 G) → (¬p325 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h3816 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p325 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3817 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p361 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3818 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p171 G) → (p325 G) → (¬p326 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3819 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p326 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3820 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p362 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3821 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p171 G) → (p326 G) → (¬p327 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3822 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p327 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3823 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p363 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3824 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p171 G) → (p327 G) → (¬p328 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3825 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p328 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3826 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p364 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3827 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p171 G) → (p328 G) → (¬p329 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3828 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p329 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3829 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p365 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3830 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p171 G) → (p329 G) → (¬p330 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3831 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p330 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3832 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p171 G) → (p366 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3833 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p171 G) → (p330 G) → (p366 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3834 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (¬p361 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3835 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p172 G) → (¬p331 G) → (p361 G) → (¬p362 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3836 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p331 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3838 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p172 G) → (p331 G) → (¬p332 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3839 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p332 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3840 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p363 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3841 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p172 G) → (p332 G) → (¬p333 G) → (p363 G) → (¬p364 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3842 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p333 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3843 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p364 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3844 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p172 G) → (p333 G) → (¬p334 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3845 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p334 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3846 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p365 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3847 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p172 G) → (p334 G) → (¬p335 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3848 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p335 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3849 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p366 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3850 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p172 G) → (p335 G) → (¬p336 G) → (p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3851 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p172 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3852 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (¬p361 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3853 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (¬p362 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3855 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p337 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3858 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p338 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3859 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p364 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3860 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p173 G) → (p338 G) → (¬p339 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3861 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p339 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3862 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p365 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3863 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p173 G) → (p339 G) → (¬p340 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3864 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p340 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3865 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p366 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3866 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p173 G) → (p340 G) → (¬p341 G) → (p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3867 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3868 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p173 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3871 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p174 G) → (¬p363 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h3873 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p174 G) → (p343 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3876 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p174 G) → (p344 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3879 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p174 G) → (p345 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3881 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p174 G) → (p345 G) → (¬p346 G) → (p366 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3882 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p174 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3883 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p174 G) → (p347 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3884 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p174 G) → (p348 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3886 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p331 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3887 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p367 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3888 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p175 G) → (p331 G) → (¬p332 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3889 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p332 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3890 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p368 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3891 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p175 G) → (p332 G) → (¬p333 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3892 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p333 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3893 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p369 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3894 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p175 G) → (p333 G) → (¬p334 G) → (p369 G) → (¬p370 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3895 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p334 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3896 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p370 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3897 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p175 G) → (p334 G) → (¬p335 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3898 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p335 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3899 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p175 G) → (p371 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

end Green28R16.Case05x07K17

