import Case06x06K17Base9

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h3657 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p158 G) → (p339 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3661 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p159 G) → (p340 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3664 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p159 G) → (p341 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3667 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p159 G) → (p342 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3669 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p159 G) → (p342 G) → (¬p343 G) → (p362 G) → (¬p363 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3670 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p159 G) → (p343 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3671 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p159 G) → (p363 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3672 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p159 G) → (p343 G) → (¬p344 G) → (p363 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3673 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p159 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3674 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p159 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3678 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p160 G) → (p334 G) → (¬p335 G) → (p364 G) → (¬p365 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3679 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p335 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3680 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p365 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3681 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p160 G) → (p335 G) → (¬p336 G) → (p365 G) → (¬p366 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3682 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p336 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3683 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p366 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3684 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p160 G) → (p336 G) → (¬p337 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3685 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p337 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3686 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p367 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3687 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p160 G) → (p337 G) → (¬p338 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3688 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p338 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3689 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p368 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3690 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p160 G) → (p338 G) → (¬p339 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3691 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p339 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3692 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p160 G) → (p369 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3693 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p160 G) → (p339 G) → (p369 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3696 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p161 G) → (p340 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3701 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p161 G) → (p341 G) → (¬p342 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3702 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p161 G) → (p342 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3704 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p161 G) → (p342 G) → (¬p343 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3705 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p161 G) → (p343 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3706 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p161 G) → (p368 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3707 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p161 G) → (p343 G) → (¬p344 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3708 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p161 G) → (p344 G) → (¬p369 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3709 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p161 G) → (p369 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3710 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p161 G) → (p344 G) → (¬p345 G) → (p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3711 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p161 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3713 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p340 G) → (¬p370 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3716 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p341 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3719 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p342 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3720 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p372 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3721 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p162 G) → (p342 G) → (¬p343 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3722 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p343 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3723 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p373 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3724 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p162 G) → (p343 G) → (¬p344 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3725 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p344 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3726 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p374 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3727 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p162 G) → (p344 G) → (¬p345 G) → (p374 G) → (¬p375 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3728 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p345 G) → (¬p375 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3729 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p162 G) → (p375 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3730 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p162 G) → (p345 G) → (p375 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3731 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (¬p316 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h3732 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p163 G) → (p316 G) → (¬p317 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h3733 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p317 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3734 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p382 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3735 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p163 G) → (p317 G) → (¬p318 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3736 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p318 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3737 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p383 G) → (¬p318 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3738 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p163 G) → (p318 G) → (¬p319 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3739 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p319 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3740 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p384 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3741 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p163 G) → (p319 G) → (¬p320 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3742 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p320 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3743 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p385 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3745 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p321 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3746 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p163 G) → (p386 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3749 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p164 G) → (¬p322 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h3750 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p322 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h3751 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p382 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h3752 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p164 G) → (p322 G) → (¬p323 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3753 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p323 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3754 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p383 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3755 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p164 G) → (p323 G) → (¬p324 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3756 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p324 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3757 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p384 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3758 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p164 G) → (p324 G) → (¬p325 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3759 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p325 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3760 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p385 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3761 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p164 G) → (p325 G) → (¬p326 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3762 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p326 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3763 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p164 G) → (p386 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3764 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p164 G) → (p326 G) → (¬p327 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3768 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3769 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p165 G) → (¬p328 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3770 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p328 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3772 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p165 G) → (p328 G) → (¬p329 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3773 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p329 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3774 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p384 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3775 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p165 G) → (p329 G) → (¬p330 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3776 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p330 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3777 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p385 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3778 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p165 G) → (p330 G) → (¬p331 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3779 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p331 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3780 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p386 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3781 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p165 G) → (p331 G) → (¬p332 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3782 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p165 G) → (p332 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3786 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3787 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (¬p383 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3788 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p166 G) → (¬p334 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h3789 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p334 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3791 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p166 G) → (p334 G) → (¬p335 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3792 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p335 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3793 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p385 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3794 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p166 G) → (p335 G) → (¬p336 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3795 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p336 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3796 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p386 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3797 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p166 G) → (p336 G) → (¬p337 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3798 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p337 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3801 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p338 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3802 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p166 G) → (p339 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3805 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p167 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h3807 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p167 G) → (p340 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3810 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p167 G) → (p341 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3813 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p167 G) → (p342 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3816 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p167 G) → (p343 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3817 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p167 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3818 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p167 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3819 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h3820 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p168 G) → (p322 G) → (¬p323 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h3821 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p323 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3822 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p388 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3823 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p168 G) → (p323 G) → (¬p324 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3824 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p324 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3825 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p389 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3826 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p168 G) → (p324 G) → (¬p325 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3827 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p325 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3828 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p390 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3829 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p168 G) → (p325 G) → (¬p326 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3830 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p326 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3831 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p391 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3832 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p168 G) → (p326 G) → (¬p327 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3833 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p327 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3834 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p392 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3835 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p168 G) → (p327 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3836 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p168 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h3838 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p328 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h3839 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p388 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h3840 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p169 G) → (p328 G) → (¬p329 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3841 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p329 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3842 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p389 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3843 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p169 G) → (p329 G) → (¬p330 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3844 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p330 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3845 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p390 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3846 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p169 G) → (p330 G) → (¬p331 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3847 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p331 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3848 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p391 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3849 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p169 G) → (p331 G) → (¬p332 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3850 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p332 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3851 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p392 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3852 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p169 G) → (p332 G) → (¬p333 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3853 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p333 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3854 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p169 G) → (p393 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3855 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p169 G) → (p333 G) → (p393 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3858 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p334 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h3860 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p170 G) → (p334 G) → (¬p335 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3861 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p335 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3862 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p390 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3863 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p170 G) → (p335 G) → (¬p336 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3864 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p336 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3865 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p391 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3866 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p170 G) → (p336 G) → (¬p337 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3867 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p337 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3868 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p392 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3869 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p170 G) → (p337 G) → (¬p338 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3870 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p338 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3871 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p393 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3872 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p170 G) → (p338 G) → (¬p339 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3873 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p170 G) → (p339 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3877 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p340 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3880 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p341 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3882 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p171 G) → (p341 G) → (¬p342 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3883 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p342 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3884 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p392 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3885 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p171 G) → (p342 G) → (¬p343 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3886 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p343 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3887 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p393 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3888 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p171 G) → (p343 G) → (¬p344 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3889 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p344 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3890 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p171 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3891 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=4) (j:=2) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h3894 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p394 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h3895 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p172 G) → (p329 G) → (¬p330 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3896 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p330 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3897 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p395 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3898 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p172 G) → (p330 G) → (¬p331 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3899 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p331 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3900 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p396 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3901 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p172 G) → (p331 G) → (¬p332 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3902 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p332 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3903 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p397 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3904 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p172 G) → (p332 G) → (¬p333 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3905 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p333 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3906 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p398 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3907 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p172 G) → (p333 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3908 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p172 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h3912 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p173 G) → (p334 G) → (¬p335 G) → (p394 G) → (¬p395 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3913 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p335 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h3914 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p395 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h3915 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p173 G) → (p335 G) → (¬p336 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3916 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p336 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3917 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p396 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h3918 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p173 G) → (p336 G) → (¬p337 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3919 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p337 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3920 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p397 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3921 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p173 G) → (p337 G) → (¬p338 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3922 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p338 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3923 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p398 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3924 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p173 G) → (p338 G) → (¬p339 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3925 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p339 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3926 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p173 G) → (p399 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3927 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p173 G) → (p339 G) → (p399 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3933 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p174 G) → (p341 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h3935 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p174 G) → (p341 G) → (¬p342 G) → (p396 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3936 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p174 G) → (p342 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h3937 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p174 G) → (p397 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3938 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p174 G) → (p342 G) → (¬p343 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3939 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p174 G) → (p343 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3941 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p174 G) → (p343 G) → (¬p344 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3942 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p174 G) → (p344 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3943 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p174 G) → (p399 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3944 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p174 G) → (p344 G) → (¬p345 G) → (p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3945 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p174 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3953 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p175 G) → (p336 G) → (¬p337 G) → (p401 G) → (¬p402 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3955 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p175 G) → (p402 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h3956 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p175 G) → (p337 G) → (¬p338 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3957 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p175 G) → (p338 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3958 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p175 G) → (p403 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3959 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p175 G) → (p338 G) → (¬p339 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3960 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p175 G) → (p339 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3961 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p175 G) → (p404 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3962 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p175 G) → (p339 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h3963 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p175 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h3974 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p176 G) → (p343 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h3975 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p176 G) → (p403 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3976 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p176 G) → (p343 G) → (¬p344 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3977 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p176 G) → (p344 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h3978 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p176 G) → (p404 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3979 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p176 G) → (p344 G) → (¬p345 G) → (p404 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3980 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p176 G) → (p345 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3981 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p176 G) → (p405 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

end Green28R16.Case06x06K17

