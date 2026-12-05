import Case05x08K17Base9

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h4613 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p253 G) → (p468 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4614 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p253 G) → (p402 G) → (¬p403 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4615 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p253 G) → (p403 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4619 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p254 G) → (p404 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4622 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p254 G) → (p405 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4624 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p254 G) → (p405 G) → (¬p406 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4625 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p254 G) → (p406 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4626 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p254 G) → (p468 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4627 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p254 G) → (p406 G) → (¬p407 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4628 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p254 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4634 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p255 G) → (p409 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4637 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p255 G) → (p410 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4639 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p255 G) → (p410 G) → (¬p411 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4640 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p255 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4641 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p255 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4642 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p255 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4649 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p256 G) → (p470 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4650 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p256 G) → (p396 G) → (¬p397 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4652 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p256 G) → (p471 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4653 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p256 G) → (p397 G) → (¬p398 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4655 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p256 G) → (p472 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4656 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p256 G) → (p398 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4657 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p256 G) → (p473 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4664 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p257 G) → (p400 G) → (¬p401 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4665 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p257 G) → (p401 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4666 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p257 G) → (p471 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4667 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p257 G) → (p401 G) → (¬p402 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4668 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p257 G) → (p402 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4669 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p257 G) → (p472 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4670 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p257 G) → (p402 G) → (¬p403 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4671 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p257 G) → (p403 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4672 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p257 G) → (p473 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4673 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p257 G) → (p403 G) → (p473 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4681 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p258 G) → (p405 G) → (¬p406 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4682 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p258 G) → (p406 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4684 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p258 G) → (p406 G) → (¬p407 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4685 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p258 G) → (p407 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4686 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p258 G) → (p473 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4687 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p258 G) → (p407 G) → (¬p408 G) → (p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4688 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p258 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4695 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p259 G) → (p410 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4698 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p259 G) → (p411 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4700 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p259 G) → (p411 G) → (¬p412 G) → (p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4701 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p259 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4702 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p259 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4709 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p260 G) → (p475 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4710 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p260 G) → (p401 G) → (¬p402 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4711 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p260 G) → (p402 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4712 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p260 G) → (p476 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4713 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p260 G) → (p402 G) → (¬p403 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4714 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p260 G) → (p403 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4715 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p260 G) → (p477 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4716 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p260 G) → (p403 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4717 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p260 G) → (p478 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4724 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p261 G) → (p405 G) → (¬p406 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4725 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p261 G) → (p406 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4726 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p261 G) → (p476 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4727 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p261 G) → (p406 G) → (¬p407 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4728 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p261 G) → (p407 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4729 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p261 G) → (p477 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4730 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p261 G) → (p407 G) → (¬p408 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4731 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p261 G) → (p408 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4732 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p261 G) → (p478 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4733 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p261 G) → (p408 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4742 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p262 G) → (p411 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4745 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p262 G) → (p412 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4746 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p262 G) → (p478 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4747 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p262 G) → (p412 G) → (¬p413 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4748 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p262 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4755 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p263 G) → (p480 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4758 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p263 G) → (p481 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4761 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p263 G) → (p482 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4762 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p263 G) → (p408 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4763 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p263 G) → (p483 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4771 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p264 G) → (p411 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4774 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p264 G) → (p412 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4775 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p264 G) → (p482 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4776 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p264 G) → (p412 G) → (¬p413 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4777 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p264 G) → (p413 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4778 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p264 G) → (p483 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4779 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p264 G) → (p413 G) → (p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4789 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p265 G) → (p486 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4792 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p265 G) → (p487 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4793 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p265 G) → (p413 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4794 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p265 G) → (p488 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4795 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p266 G) → (¬p419 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4798 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p266 G) → (p419 G) → (¬p420 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4801 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p266 G) → (p420 G) → (¬p421 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4804 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p266 G) → (p421 G) → (¬p422 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4807 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p266 G) → (p422 G) → (¬p423 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4810 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p266 G) → (p423 G) → (p458 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4812 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p267 G) → (¬p424 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4815 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p267 G) → (p424 G) → (¬p425 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4818 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p267 G) → (p425 G) → (¬p426 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4821 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p267 G) → (p426 G) → (¬p427 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4824 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p267 G) → (p427 G) → (¬p428 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4828 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p268 G) → (¬p429 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4831 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p268 G) → (p429 G) → (¬p430 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4834 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p268 G) → (p430 G) → (¬p431 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4837 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p268 G) → (p431 G) → (¬p432 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4843 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p269 G) → (¬p434 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4846 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p269 G) → (p434 G) → (¬p435 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4849 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p269 G) → (p435 G) → (¬p436 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4860 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p270 G) → (p439 G) → (¬p440 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4889 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p459 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4890 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p273 G) → (p424 G) → (¬p425 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4891 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p425 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4892 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p460 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4893 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p273 G) → (p425 G) → (¬p426 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4894 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p426 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4895 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p461 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4896 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p273 G) → (p426 G) → (¬p427 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4897 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p427 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4898 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p462 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4899 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p273 G) → (p427 G) → (¬p428 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4901 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p273 G) → (p463 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4902 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p273 G) → (p428 G) → (p463 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4905 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p274 G) → (p429 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4907 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p274 G) → (p429 G) → (¬p430 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4908 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p274 G) → (p430 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4910 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p274 G) → (p430 G) → (¬p431 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4911 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p274 G) → (p431 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4912 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p274 G) → (p462 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4913 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p274 G) → (p431 G) → (¬p432 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4914 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p274 G) → (p432 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4915 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p274 G) → (p463 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4916 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p274 G) → (p432 G) → (¬p433 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4917 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p274 G) → (p433 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4919 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p275 G) → (¬p460 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4921 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p275 G) → (p434 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4922 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p275 G) → (p461 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4924 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p275 G) → (p435 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4926 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p275 G) → (p435 G) → (¬p436 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4927 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p275 G) → (p436 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4929 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p275 G) → (p436 G) → (¬p437 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4930 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p275 G) → (p437 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4931 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p275 G) → (p438 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4934 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p276 G) → (¬p461 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4936 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p276 G) → (p439 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4939 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p276 G) → (p440 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4942 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p276 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4943 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p276 G) → (p442 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4944 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p276 G) → (p443 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4948 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p277 G) → (¬p462 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=3) (j:=6) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h4950 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p277 G) → (p444 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4953 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p277 G) → (p445 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4955 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p277 G) → (p447 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4956 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p277 G) → (p448 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4963 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p278 G) → (p449 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4974 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p279 G) → (p430 G) → (¬p431 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4975 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p279 G) → (p431 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4977 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p279 G) → (p431 G) → (¬p432 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4979 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p279 G) → (p467 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4980 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p279 G) → (p432 G) → (¬p433 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4982 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p279 G) → (p468 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4983 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p279 G) → (p433 G) → (p468 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4989 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p280 G) → (p435 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4991 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p280 G) → (p435 G) → (¬p436 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4992 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p280 G) → (p436 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4994 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p280 G) → (p436 G) → (¬p437 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4995 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p280 G) → (p437 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4996 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p280 G) → (p468 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4997 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p280 G) → (p437 G) → (¬p438 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5002 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p281 G) → (p439 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h5005 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p281 G) → (p440 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5008 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p281 G) → (p441 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5010 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p281 G) → (p441 G) → (¬p442 G) → (p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5011 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p281 G) → (p442 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5012 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p281 G) → (p443 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5017 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p282 G) → (p444 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5020 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p282 G) → (p445 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5023 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p282 G) → (p446 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5024 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p282 G) → (p447 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5025 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p282 G) → (p448 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5031 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p283 G) → (p449 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5034 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p283 G) → (p450 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h5035 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p283 G) → (p451 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5036 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p283 G) → (p452 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5037 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p283 G) → (p453 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5044 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p284 G) → (p435 G) → (¬p436 G) → (p470 G) → (¬p471 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5047 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p284 G) → (p436 G) → (¬p437 G) → (p471 G) → (¬p472 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5048 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p284 G) → (p437 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5049 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p284 G) → (p472 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5050 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p284 G) → (p437 G) → (¬p438 G) → (p472 G) → (¬p473 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5051 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p284 G) → (p438 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5052 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p284 G) → (p473 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5053 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p284 G) → (p438 G) → (p473 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5059 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p285 G) → (p440 G) → (¬p471 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h5062 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p285 G) → (p441 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5065 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p285 G) → (p442 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5067 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p285 G) → (p442 G) → (¬p443 G) → (p473 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5068 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p285 G) → (p443 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5075 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p286 G) → (p445 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5078 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p286 G) → (p446 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5081 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p286 G) → (p447 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5087 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p287 G) → (p449 G) → (¬p472 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5090 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p287 G) → (p450 G) → (¬p473 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5093 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p287 G) → (p451 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h5094 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p287 G) → (p452 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5095 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p287 G) → (p453 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5102 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p288 G) → (p440 G) → (¬p441 G) → (p475 G) → (¬p476 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5103 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p288 G) → (p441 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5104 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p288 G) → (p476 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h5105 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p288 G) → (p441 G) → (¬p442 G) → (p476 G) → (¬p477 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5106 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p288 G) → (p442 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5107 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p288 G) → (p477 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h5108 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p288 G) → (p442 G) → (¬p443 G) → (p477 G) → (¬p478 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5109 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p288 G) → (p443 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5110 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p288 G) → (p478 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5111 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p288 G) → (p443 G) → (p478 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5117 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p289 G) → (p445 G) → (¬p476 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h5120 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p289 G) → (p446 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5123 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p289 G) → (p447 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5124 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p289 G) → (p478 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5125 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p289 G) → (p447 G) → (¬p448 G) → (p478 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5126 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p289 G) → (p448 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5133 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p290 G) → (p450 G) → (¬p477 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5136 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p290 G) → (p451 G) → (¬p478 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5139 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p290 G) → (p452 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h5140 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p290 G) → (p453 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5151 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p291 G) → (p447 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5152 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p291 G) → (p482 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h5153 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p291 G) → (p447 G) → (¬p448 G) → (p482 G) → (¬p483 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5154 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p291 G) → (p448 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5155 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p291 G) → (p483 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5156 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p291 G) → (p448 G) → (p483 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=6) (k:=4) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5162 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p292 G) → (p450 G) → (¬p481 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h5165 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p292 G) → (p451 G) → (¬p482 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5168 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p292 G) → (p452 G) → (¬p483 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5169 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p292 G) → (p483 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5170 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p292 G) → (p452 G) → (¬p453 G) → (p483 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=7) (k:=4) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5171 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p292 G) → (p453 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=4) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h5179 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p293 G) → (p451 G) → (¬p486 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h5182 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p293 G) → (p452 G) → (¬p487 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h5183 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p293 G) → (p487 G) → (¬p452 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h5184 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p293 G) → (p452 G) → (¬p453 G) → (p487 G) → (¬p488 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=7) (k:=4) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h5185 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p293 G) → (p453 G) → (¬p488 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0 v1 v2

theorem h5186 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p293 G) → (p488 G) → (¬p453 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h5187 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p293 G) → (p453 G) → (p488 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=7) (k:=4) (l:=6) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=7) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=6) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h5188 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case05x08K17

