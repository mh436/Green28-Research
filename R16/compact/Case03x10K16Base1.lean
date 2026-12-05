import Case03x10K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x10K16

theorem h603 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p235 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p236 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p237 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p238 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p239 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p240 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p242 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p243 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p244 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h622 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p246 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p247 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h625 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p248 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p250 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h630 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p252 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h631 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p251 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p252 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h636 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p254 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p256 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h644 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p260 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h646 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p260 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p14 G) → (¬p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h659 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p14 G) → (p151 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h662 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p14 G) → (p154 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h665 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p14 G) → (p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h670 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p15 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h672 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p15 G) → (p162 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h673 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p15 G) → (p154 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h675 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p15 G) → (p164 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h678 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p15 G) → (p166 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h682 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p16 G) → (¬p151 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h683 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p16 G) → (¬p154 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h685 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p16 G) → (p170 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h694 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p17 G) → (¬p154 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h695 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p17 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h697 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p17 G) → (p178 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h705 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p18 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h706 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p18 G) → (¬p159 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h754 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p23 G) → (¬p162 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h755 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p23 G) → (p162 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h756 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p23 G) → (p161 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h757 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p23 G) → (p162 G) → (¬p164 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h758 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p23 G) → (p164 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h759 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p23 G) → (p163 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h761 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p23 G) → (p166 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h762 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p23 G) → (p165 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h767 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p24 G) → (¬p161 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h769 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p24 G) → (p170 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h772 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p24 G) → (p172 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h779 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p25 G) → (¬p161 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h780 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p25 G) → (¬p163 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h782 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p25 G) → (p178 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h791 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p26 G) → (¬p163 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h792 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p26 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h794 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p26 G) → (p186 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h805 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p27 G) → (p194 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=1) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h839 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p31 G) → (¬p170 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h840 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p31 G) → (p170 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h841 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p31 G) → (p169 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h842 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p31 G) → (p170 G) → (¬p172 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h843 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p31 G) → (p172 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h844 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p31 G) → (p171 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h845 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p31 G) → (p172 G) → (¬p174 G) → (p171 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h846 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p31 G) → (p174 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h852 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p32 G) → (¬p169 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h854 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p32 G) → (p178 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h855 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p32 G) → (p171 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h856 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p32 G) → (p178 G) → (¬p180 G) → (p171 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h857 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p32 G) → (p180 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h858 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p32 G) → (p173 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h865 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p33 G) → (¬p171 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h867 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p33 G) → (p186 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h870 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p33 G) → (p188 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h877 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p34 G) → (¬p173 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h879 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p34 G) → (p194 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h890 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p35 G) → (p202 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h915 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p38 G) → (p177 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h916 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p38 G) → (p178 G) → (¬p180 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h918 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p38 G) → (p179 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h921 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p38 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h922 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p38 G) → (p182 G) → (¬p184 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h926 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p39 G) → (¬p177 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h928 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p39 G) → (p186 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h930 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p39 G) → (p186 G) → (¬p188 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h931 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p39 G) → (p188 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h932 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p39 G) → (p181 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h933 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p39 G) → (p188 G) → (¬p190 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h941 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p40 G) → (p194 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h944 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p40 G) → (p196 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h951 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p41 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h953 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p41 G) → (p202 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h964 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p42 G) → (p210 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h980 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p44 G) → (p186 G) → (¬p188 G) → (p185 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h982 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p44 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h983 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p44 G) → (p188 G) → (¬p190 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h985 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p44 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h992 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p45 G) → (p194 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h994 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p45 G) → (p194 G) → (¬p196 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h995 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p45 G) → (p196 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h996 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p45 G) → (p189 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h997 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p45 G) → (p196 G) → (¬p198 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1005 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p46 G) → (p202 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1008 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p46 G) → (p204 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1015 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p47 G) → (¬p189 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1017 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p47 G) → (p210 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1021 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p47 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1035 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p49 G) → (p194 G) → (¬p196 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1037 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p49 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1038 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p49 G) → (p196 G) → (¬p198 G) → (p195 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1040 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p49 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1049 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p50 G) → (p202 G) → (¬p204 G) → (p195 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1050 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p50 G) → (p204 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1051 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p50 G) → (p197 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1052 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p50 G) → (p204 G) → (¬p206 G) → (p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1060 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p51 G) → (p210 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1062 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p51 G) → (p210 G) → (¬p212 G) → (p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1063 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p51 G) → (p212 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1066 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p51 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1074 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p52 G) → (p218 G) → (¬p220 G) → (p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1083 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p53 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1084 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p53 G) → (p204 G) → (¬p206 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1086 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p53 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1087 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p53 G) → (p206 G) → (¬p208 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1095 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p54 G) → (p210 G) → (¬p212 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1096 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p54 G) → (p212 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1097 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p54 G) → (p205 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1098 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p54 G) → (p212 G) → (¬p214 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1099 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p54 G) → (p214 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1100 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p54 G) → (p207 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1111 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p55 G) → (p220 G) → (¬p222 G) → (p207 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1119 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p56 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1120 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p56 G) → (p212 G) → (¬p214 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1122 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p56 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1123 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p56 G) → (p214 G) → (¬p216 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1131 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p57 G) → (p218 G) → (¬p220 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1134 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p57 G) → (p220 G) → (¬p222 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1137 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p57 G) → (p222 G) → (¬p224 G) → (p215 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1142 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p58 G) → (p218 G) → (¬p220 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1148 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p58 G) → (p222 G) → (¬p224 G) → (p221 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1151 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p58 G) → (p224 G) → (p223 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1153 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p59 G) → (p152 G) → (¬p155 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1164 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p60 G) → (¬p162 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1167 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p60 G) → (p162 G) → (¬p164 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1178 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p61 G) → (¬p170 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1181 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p61 G) → (p170 G) → (¬p172 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1191 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p62 G) → (¬p178 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1194 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p62 G) → (p178 G) → (¬p180 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1203 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p63 G) → (¬p186 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1214 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p64 G) → (¬p194 G) → (p232 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=2) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1249 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p68 G) → (¬p162 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1250 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p68 G) → (p162 G) → (¬p164 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1252 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p68 G) → (p233 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1255 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p68 G) → (p234 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1258 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p68 G) → (p235 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1263 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p69 G) → (p233 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1264 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p69 G) → (p170 G) → (¬p172 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1265 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p69 G) → (p172 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1266 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p69 G) → (p234 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1267 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p69 G) → (p172 G) → (¬p174 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1268 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p69 G) → (p174 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1269 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p69 G) → (p235 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1270 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p69 G) → (p174 G) → (¬p176 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1274 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p70 G) → (¬p233 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1275 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p70 G) → (¬p178 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1276 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p70 G) → (p178 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1278 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p70 G) → (p178 G) → (¬p180 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1279 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p70 G) → (p180 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1280 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p70 G) → (p235 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1281 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p70 G) → (p180 G) → (¬p182 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1287 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p71 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1289 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p71 G) → (p186 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1291 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p71 G) → (p186 G) → (¬p188 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1292 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p71 G) → (p188 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1299 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p72 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1301 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p72 G) → (p194 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1312 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p73 G) → (p202 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1338 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p76 G) → (p237 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1341 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p76 G) → (p238 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1344 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p76 G) → (p239 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1349 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p77 G) → (p237 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1350 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p77 G) → (p178 G) → (¬p180 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1352 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p77 G) → (p238 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1353 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p77 G) → (p180 G) → (¬p182 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1355 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p77 G) → (p239 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1356 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p77 G) → (p182 G) → (¬p184 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1364 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p78 G) → (p186 G) → (¬p188 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p78 G) → (p188 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1366 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p78 G) → (p239 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1367 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p78 G) → (p188 G) → (¬p190 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1375 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p79 G) → (p194 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1377 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p79 G) → (p194 G) → (¬p196 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1378 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p79 G) → (p196 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1385 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p80 G) → (¬p239 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1387 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p80 G) → (p202 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1398 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p81 G) → (p210 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1414 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p83 G) → (p241 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1417 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p83 G) → (p242 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1420 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p83 G) → (p243 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1428 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p84 G) → (p242 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1429 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p84 G) → (p188 G) → (¬p190 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1431 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p84 G) → (p243 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1432 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p84 G) → (p190 G) → (¬p192 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1440 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p85 G) → (p194 G) → (¬p196 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1441 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p85 G) → (p196 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1442 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p85 G) → (p243 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1443 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p85 G) → (p196 G) → (¬p198 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1451 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p86 G) → (p202 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1453 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p86 G) → (p202 G) → (¬p204 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1461 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p87 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1463 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p87 G) → (p210 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1467 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p87 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1481 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p89 G) → (p245 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1484 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p89 G) → (p246 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p90 G) → (p246 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1496 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p90 G) → (p196 G) → (¬p198 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1498 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p90 G) → (p247 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1507 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p91 G) → (p202 G) → (¬p204 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1508 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p91 G) → (p204 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1509 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p91 G) → (p247 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1510 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p91 G) → (p204 G) → (¬p206 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1518 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p92 G) → (p210 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1520 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p92 G) → (p210 G) → (¬p212 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1521 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p92 G) → (p212 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1524 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p92 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1532 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p93 G) → (p218 G) → (¬p220 G) → (p248 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1545 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p94 G) → (p251 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1547 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p94 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1553 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p95 G) → (p250 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1555 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p95 G) → (p206 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1556 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p95 G) → (p251 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1559 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p95 G) → (p252 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1566 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p96 G) → (p212 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1567 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p96 G) → (p251 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1568 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p96 G) → (p212 G) → (¬p214 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1569 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p96 G) → (p214 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1570 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p96 G) → (p252 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1578 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p97 G) → (p218 G) → (¬p220 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1581 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (¬p97 G) → (p220 G) → (¬p222 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1590 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p98 G) → (p254 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1593 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p98 G) → (p255 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1595 {s : Nat} (G : Grid 3 10 s) (cap : s≤16) :
    (p98 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case03x10K16

