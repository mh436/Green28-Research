import Case04x08K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K16

theorem h763 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p305 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h765 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p306 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h766 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p308 G) → (¬p307 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h767 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p307 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p309 G) → (¬p308 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h769 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p308 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h770 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p310 G) → (¬p309 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h771 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p309 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h772 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p310 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h774 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p311 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h775 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p313 G) → (¬p312 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h776 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p312 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h777 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p314 G) → (¬p313 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h778 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p313 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h779 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p315 G) → (¬p314 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h780 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p314 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h781 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p315 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h783 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p316 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h784 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p318 G) → (¬p317 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h785 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p317 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h786 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p319 G) → (¬p318 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h787 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p318 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h788 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p320 G) → (¬p319 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h789 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p319 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h790 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p320 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h791 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p322 G) → (¬p321 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h792 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p321 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h793 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p323 G) → (¬p322 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h794 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p322 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h795 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p324 G) → (¬p323 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h796 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p323 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h797 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p325 G) → (¬p324 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h798 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p324 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h799 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p325 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h805 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p328 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h806 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p330 G) → (¬p329 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h807 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p329 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h808 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p330 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h822 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p13 G) → (¬p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h823 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p13 G) → (p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h824 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p13 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h826 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p13 G) → (p187 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h827 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p13 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h830 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p13 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h838 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p14 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h839 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p14 G) → (¬p197 G) → (p183 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h840 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p14 G) → (p197 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h841 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p14 G) → (p186 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h843 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p14 G) → (p199 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h846 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p14 G) → (p201 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h853 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p15 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h854 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p15 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h855 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p15 G) → (¬p207 G) → (p186 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h856 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p15 G) → (p207 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h867 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p16 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h868 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p16 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h869 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p16 G) → (¬p189 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h870 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p16 G) → (¬p217 G) → (p189 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h871 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p16 G) → (p217 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h877 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p16 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h881 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p17 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h882 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p17 G) → (¬p189 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h883 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p17 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h884 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p17 G) → (¬p227 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h885 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p17 G) → (p227 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h888 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p17 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h893 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p18 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h896 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p18 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h900 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p18 G) → (p241 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h914 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p20 G) → (¬p197 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h915 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p20 G) → (p197 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h916 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p20 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h917 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p20 G) → (p197 G) → (¬p199 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h918 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p20 G) → (p199 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h919 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p20 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h921 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p20 G) → (p201 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h922 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p20 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h925 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p20 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h930 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p21 G) → (¬p196 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h931 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p21 G) → (¬p207 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h932 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p21 G) → (p207 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h933 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p21 G) → (p198 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h934 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p21 G) → (p207 G) → (¬p209 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h935 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p21 G) → (p209 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h936 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p21 G) → (p200 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h938 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p21 G) → (p211 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h945 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p22 G) → (¬p196 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h946 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p22 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h947 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p22 G) → (¬p217 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h948 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p22 G) → (p217 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h950 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p22 G) → (p217 G) → (¬p219 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h951 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p22 G) → (p219 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h954 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p22 G) → (p221 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h959 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p23 G) → (¬p196 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h960 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p23 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h961 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p23 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h963 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p23 G) → (p227 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h966 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p23 G) → (p229 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h969 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p23 G) → (p231 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h973 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p24 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h974 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p24 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h975 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p24 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h977 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p24 G) → (p237 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h980 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p24 G) → (p239 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h995 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p26 G) → (¬p207 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h996 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p207 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h997 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h998 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p26 G) → (p207 G) → (¬p209 G) → (p206 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h999 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p209 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1000 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1001 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p26 G) → (p209 G) → (¬p211 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1002 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p211 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1003 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1004 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p26 G) → (p211 G) → (¬p213 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1005 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p213 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1006 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p26 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1011 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (¬p206 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1012 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p27 G) → (¬p217 G) → (p206 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1013 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (p217 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1014 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (p208 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1015 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p27 G) → (p217 G) → (¬p219 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1016 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (p219 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1017 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (p210 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1018 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p27 G) → (p219 G) → (¬p221 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1019 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (p221 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1020 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (p212 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1021 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p27 G) → (p221 G) → (¬p223 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1022 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p27 G) → (p223 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1026 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p28 G) → (¬p206 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1027 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p28 G) → (¬p208 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1028 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p28 G) → (¬p227 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1029 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p28 G) → (p227 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1031 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p28 G) → (p227 G) → (¬p229 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1032 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p28 G) → (p229 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1033 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p28 G) → (p212 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1034 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p28 G) → (p229 G) → (¬p231 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1035 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p28 G) → (p231 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1041 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p29 G) → (¬p208 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1042 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p29 G) → (¬p210 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1044 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p29 G) → (p237 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1046 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p29 G) → (p237 G) → (¬p239 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1047 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p29 G) → (p239 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1050 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p29 G) → (p241 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1057 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p30 G) → (¬p247 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1065 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p31 G) → (¬p217 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1066 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p217 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1067 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1068 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p31 G) → (p217 G) → (¬p219 G) → (p216 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1069 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p219 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1070 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1071 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p31 G) → (p219 G) → (¬p221 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1072 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p221 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1073 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1074 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p31 G) → (p221 G) → (¬p223 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1075 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p223 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1076 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p31 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1077 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p31 G) → (p223 G) → (¬p225 G) → (p222 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1081 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1082 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p32 G) → (¬p227 G) → (p216 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1083 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p227 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1084 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p218 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1085 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p32 G) → (p227 G) → (¬p229 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1086 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p229 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1087 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p220 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1088 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p32 G) → (p229 G) → (¬p231 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1089 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p231 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1090 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p222 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1091 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p32 G) → (p231 G) → (¬p233 G) → (p222 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1092 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p233 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1095 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p32 G) → (p235 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1097 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p33 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1098 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p33 G) → (¬p237 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1099 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p33 G) → (p237 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1100 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p33 G) → (p220 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1101 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p33 G) → (p237 G) → (¬p239 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1102 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p33 G) → (p239 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1103 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p33 G) → (p222 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1105 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p33 G) → (p241 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1106 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p33 G) → (p224 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1113 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p34 G) → (¬p247 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1116 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p34 G) → (p247 G) → (¬p249 G) → (p222 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1119 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p34 G) → (p249 G) → (¬p251 G) → (p224 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1123 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p35 G) → (¬p227 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1124 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p35 G) → (p227 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1125 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p35 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1126 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p35 G) → (p227 G) → (¬p229 G) → (p226 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1127 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p35 G) → (p229 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1128 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p35 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1129 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p35 G) → (p229 G) → (¬p231 G) → (p228 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1130 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p35 G) → (p231 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1131 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p35 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1132 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p35 G) → (p231 G) → (¬p233 G) → (p230 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1135 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p35 G) → (p233 G) → (¬p235 G) → (p232 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1139 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (¬p226 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1140 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p36 G) → (¬p237 G) → (p226 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1141 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (p237 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1143 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p36 G) → (p237 G) → (¬p239 G) → (p228 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1144 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (p239 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1145 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (p230 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1146 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p36 G) → (p239 G) → (¬p241 G) → (p230 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1147 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (p241 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1148 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (p232 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1149 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p36 G) → (p241 G) → (¬p243 G) → (p232 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1150 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (p243 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p36 G) → (p234 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1156 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p37 G) → (¬p247 G) → (p228 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1159 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p37 G) → (p247 G) → (¬p249 G) → (p230 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1162 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p37 G) → (p249 G) → (¬p251 G) → (p232 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1165 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p37 G) → (p251 G) → (¬p253 G) → (p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1168 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p38 G) → (¬p237 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1170 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1171 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p38 G) → (p237 G) → (¬p239 G) → (p236 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1172 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p239 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1173 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1174 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p38 G) → (p239 G) → (¬p241 G) → (p238 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1175 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p241 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1176 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1177 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p38 G) → (p241 G) → (¬p243 G) → (p240 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1178 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p243 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1179 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1180 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p38 G) → (p243 G) → (¬p245 G) → (p242 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1181 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p245 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1182 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p38 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1185 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p39 G) → (¬p247 G) → (p236 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1188 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p39 G) → (p247 G) → (¬p249 G) → (p238 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1191 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p39 G) → (p249 G) → (¬p251 G) → (p240 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1194 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p39 G) → (p251 G) → (¬p253 G) → (p242 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1197 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p39 G) → (p253 G) → (¬p255 G) → (p244 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1199 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p40 G) → (¬p247 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1202 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p40 G) → (p247 G) → (¬p249 G) → (p246 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1205 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p40 G) → (p249 G) → (¬p251 G) → (p248 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1208 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p40 G) → (p251 G) → (¬p253 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1211 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p40 G) → (p253 G) → (¬p255 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1214 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p40 G) → (p255 G) → (p254 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1215 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p41 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1218 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p41 G) → (p261 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1221 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p41 G) → (p262 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1230 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (¬p42 G) → (¬p197 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1231 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p42 G) → (p197 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1232 {s : Nat} (G : Grid 4 8 s) (cap : s≤16) :
    (p42 G) → (p261 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

end Green28R16.Case04x08K16

