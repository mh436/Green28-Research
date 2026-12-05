import Case04x06K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K17

theorem h644 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p246 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p247 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p248 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h649 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p250 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h650 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p249 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h652 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p250 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p251 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h655 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p252 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p254 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h657 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p253 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p255 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h659 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p254 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h661 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p255 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p257 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h663 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p256 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h664 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p258 G) → (¬p257 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h665 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p257 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h666 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p259 G) → (¬p258 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h667 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p258 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p260 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h669 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p259 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h670 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p260 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p261 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p263 G) → (¬p262 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h674 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p262 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h675 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p264 G) → (¬p263 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h676 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p263 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h677 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p265 G) → (¬p264 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h678 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p264 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p266 G) → (¬p265 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h680 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p265 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h681 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p267 G) → (¬p266 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h682 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p266 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h683 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p268 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h684 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p267 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p268 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h687 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p269 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p270 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h690 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p272 G) → (¬p271 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h691 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p271 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p272 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h694 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p274 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h695 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p273 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p275 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h697 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p274 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h698 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p276 G) → (¬p275 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h699 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p275 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h700 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p276 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h723 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p11 G) → (¬p104 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h724 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p104 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h725 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p103 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h727 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p107 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h728 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p106 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h730 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p110 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h731 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p109 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h733 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p113 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h734 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p112 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h736 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p116 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h737 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p115 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h739 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p119 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h740 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p118 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h742 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p122 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h743 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p11 G) → (p121 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h748 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (¬p103 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h749 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p12 G) → (¬p126 G) → (p103 G) → (¬p106 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h750 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p126 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h751 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p106 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h753 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p128 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h754 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p109 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h756 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p130 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h757 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p112 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h759 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p132 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h760 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p115 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h762 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p134 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h763 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p118 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h765 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p136 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h766 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p121 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h768 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p12 G) → (p138 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h772 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (¬p103 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h773 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (¬p106 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h775 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (p142 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h778 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (p144 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h781 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (p146 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h784 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (p148 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h787 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (p150 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h790 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p13 G) → (p152 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h795 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (¬p103 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h796 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (¬p106 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h797 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (¬p109 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h799 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (p158 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h802 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (p160 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h805 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (p162 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h808 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (p164 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h811 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (p166 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h814 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p14 G) → (p168 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h838 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p16 G) → (¬p126 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h839 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p126 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h840 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p125 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h841 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p16 G) → (p126 G) → (¬p128 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h842 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p128 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h843 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p127 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h844 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p16 G) → (p128 G) → (¬p130 G) → (p127 G) → (¬p129 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h845 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p130 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h846 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p129 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h847 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p16 G) → (p130 G) → (¬p132 G) → (p129 G) → (¬p131 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h848 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p132 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h849 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p131 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h850 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p16 G) → (p132 G) → (¬p134 G) → (p131 G) → (¬p133 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h851 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p134 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h852 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p133 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h853 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p16 G) → (p134 G) → (¬p136 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h854 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p136 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h855 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p135 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h857 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p138 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h858 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p137 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h861 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p16 G) → (p139 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h863 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (¬p125 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h864 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p17 G) → (¬p142 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h865 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p142 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h866 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p127 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h867 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p17 G) → (p142 G) → (¬p144 G) → (p127 G) → (¬p129 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h868 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p144 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h869 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p129 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h870 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p17 G) → (p144 G) → (¬p146 G) → (p129 G) → (¬p131 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h871 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p146 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h872 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p131 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h873 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p17 G) → (p146 G) → (¬p148 G) → (p131 G) → (¬p133 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h874 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p148 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h875 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p133 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h876 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p17 G) → (p148 G) → (¬p150 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h877 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p150 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h878 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p135 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h879 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p17 G) → (p150 G) → (¬p152 G) → (p135 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h880 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p152 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h881 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p137 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h882 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p17 G) → (p152 G) → (¬p154 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h883 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p17 G) → (p154 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h887 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (¬p125 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h888 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (¬p127 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h890 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p158 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h892 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p18 G) → (p158 G) → (¬p160 G) → (p129 G) → (¬p131 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h893 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p160 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h894 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p131 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h896 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p162 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h899 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p164 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h902 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p166 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h903 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p137 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h905 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p168 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h908 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p18 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h919 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p19 G) → (p176 G) → (¬p178 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h932 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p20 G) → (¬p142 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h933 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p142 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h934 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p141 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h935 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p20 G) → (p142 G) → (¬p144 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h936 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p144 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h937 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p143 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h938 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p20 G) → (p144 G) → (¬p146 G) → (p143 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h939 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p146 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h940 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p145 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h941 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p20 G) → (p146 G) → (¬p148 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h942 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p148 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h943 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p147 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h944 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p20 G) → (p148 G) → (¬p150 G) → (p147 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h945 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p150 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h946 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p149 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h947 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p20 G) → (p150 G) → (¬p152 G) → (p149 G) → (¬p151 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h948 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h949 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p151 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h950 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p20 G) → (p152 G) → (¬p154 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h951 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p154 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h952 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p153 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h955 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p20 G) → (p155 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h957 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (¬p141 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h958 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (¬p158 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h959 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p158 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h960 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p143 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h961 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (p158 G) → (¬p160 G) → (p143 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h962 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p160 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h963 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p145 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h964 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (p160 G) → (¬p162 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h965 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p162 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h966 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p147 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h967 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (p162 G) → (¬p164 G) → (p147 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h968 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p164 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h969 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p149 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h970 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (p164 G) → (¬p166 G) → (p149 G) → (¬p151 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h971 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p166 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h972 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p151 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h973 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (p166 G) → (¬p168 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h974 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p168 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h975 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p153 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h976 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (p168 G) → (¬p170 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h977 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p170 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h978 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p155 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h979 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p21 G) → (p170 G) → (¬p172 G) → (p155 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h980 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p21 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h983 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p22 G) → (¬p174 G) → (p143 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h989 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p22 G) → (p176 G) → (¬p178 G) → (p147 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h992 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p22 G) → (p178 G) → (¬p180 G) → (p149 G) → (¬p151 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h995 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p22 G) → (p180 G) → (¬p182 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h998 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p22 G) → (p182 G) → (¬p184 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1004 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (¬p158 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1005 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p158 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1006 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1007 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (p158 G) → (¬p160 G) → (p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1008 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p160 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1009 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p159 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1010 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (p160 G) → (¬p162 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1011 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p162 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1012 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p161 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1013 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (p162 G) → (¬p164 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1014 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p164 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1015 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p163 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1016 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (p164 G) → (¬p166 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1017 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p166 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1018 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p165 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1019 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (p166 G) → (¬p168 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1020 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p168 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1021 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p167 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1022 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (p168 G) → (¬p170 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1023 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p170 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1024 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p23 G) → (p169 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1025 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p23 G) → (p170 G) → (¬p172 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1030 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p24 G) → (¬p174 G) → (p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1033 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p24 G) → (p174 G) → (¬p176 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1042 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p24 G) → (p180 G) → (¬p182 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1045 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p24 G) → (p182 G) → (¬p184 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1048 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p24 G) → (p184 G) → (¬p186 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1056 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p25 G) → (p174 G) → (¬p176 G) → (p173 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1059 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p25 G) → (p176 G) → (¬p178 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1065 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p25 G) → (p180 G) → (¬p182 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1068 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p25 G) → (p182 G) → (¬p184 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1071 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p25 G) → (p184 G) → (¬p186 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1074 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p25 G) → (p186 G) → (¬p188 G) → (p185 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1077 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p25 G) → (p188 G) → (p187 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1078 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (¬p104 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1081 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (p197 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1084 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (p198 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1087 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p26 G) → (p199 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

end Green28R16.Case04x06K17

