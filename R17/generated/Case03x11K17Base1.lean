import Case03x11K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x11K17

theorem h704 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p274 G) → (¬p273 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h705 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p273 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h707 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p274 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h708 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p275 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h710 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p276 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h712 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p277 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h714 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p278 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h715 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p279 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h717 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p280 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h719 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p281 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h721 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p282 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h722 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p283 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h726 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p285 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h728 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p286 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h729 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p287 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h733 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p289 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h735 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p290 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h736 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p291 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h740 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p293 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h741 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p295 G) → (¬p294 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h742 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p294 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h743 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p295 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h747 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p297 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h749 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p298 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h750 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p299 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h755 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p303 G) → (¬p302 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h757 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p303 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h768 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p15 G) → (¬p183 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h770 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p15 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h773 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p15 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h781 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p16 G) → (¬p182 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h783 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p16 G) → (p193 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h786 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p16 G) → (p195 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h789 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p16 G) → (p197 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h794 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p17 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h806 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p18 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h808 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p18 G) → (p209 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h817 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p19 G) → (¬p190 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h878 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p25 G) → (¬p193 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h879 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p25 G) → (p193 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h880 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p25 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h881 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p25 G) → (p193 G) → (¬p195 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h882 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p25 G) → (p195 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h883 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p25 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h885 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p25 G) → (p197 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h886 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p25 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h891 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p26 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h893 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p26 G) → (p201 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h896 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p26 G) → (p203 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h899 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p26 G) → (p205 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h904 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p27 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h906 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p27 G) → (p209 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h909 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p27 G) → (p211 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h916 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p28 G) → (¬p196 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h918 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p28 G) → (p217 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h929 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p29 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=1) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h977 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p34 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h978 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p34 G) → (p201 G) → (¬p203 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h979 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p34 G) → (p203 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h980 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p34 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h982 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p34 G) → (p205 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h983 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p34 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h990 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p35 G) → (p209 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h991 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p35 G) → (p202 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h992 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p35 G) → (p209 G) → (¬p211 G) → (p202 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h993 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p35 G) → (p211 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h994 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p35 G) → (p204 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h995 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p35 G) → (p211 G) → (¬p213 G) → (p204 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h996 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p35 G) → (p213 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1001 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p36 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1003 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p36 G) → (p217 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1006 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p36 G) → (p219 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1013 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p37 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1015 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p37 G) → (p225 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1026 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p38 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1061 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p42 G) → (p209 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1064 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p42 G) → (p211 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1065 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p42 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1075 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p43 G) → (p217 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1077 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p43 G) → (p217 G) → (¬p219 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1078 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p43 G) → (p219 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1079 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p43 G) → (p212 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1080 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p43 G) → (p219 G) → (¬p221 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1081 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p43 G) → (p221 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1086 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p44 G) → (¬p210 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1088 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p44 G) → (p225 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1091 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p44 G) → (p227 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1100 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p45 G) → (p233 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1111 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p46 G) → (p241 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1134 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p49 G) → (¬p217 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1137 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p49 G) → (p217 G) → (¬p219 G) → (p216 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1139 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p49 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1140 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p49 G) → (p219 G) → (¬p221 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1142 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p49 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1149 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p50 G) → (p225 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p50 G) → (p225 G) → (¬p227 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1152 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p50 G) → (p227 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1153 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p50 G) → (p220 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1154 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p50 G) → (p227 G) → (¬p229 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1162 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p51 G) → (p233 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1164 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p51 G) → (p233 G) → (¬p235 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1165 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p51 G) → (p235 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1174 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p52 G) → (p241 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1185 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p53 G) → (p249 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1201 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p55 G) → (p225 G) → (¬p227 G) → (p224 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1204 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p55 G) → (p227 G) → (¬p229 G) → (p226 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1206 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p55 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1207 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p55 G) → (p229 G) → (¬p231 G) → (p228 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1215 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p56 G) → (p233 G) → (¬p235 G) → (p226 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1216 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p56 G) → (p235 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1217 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p56 G) → (p228 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1218 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p56 G) → (p235 G) → (¬p237 G) → (p228 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1226 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p57 G) → (p241 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1229 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p57 G) → (p243 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1238 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p58 G) → (p249 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1256 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p60 G) → (p233 G) → (¬p235 G) → (p232 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1259 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p60 G) → (p235 G) → (¬p237 G) → (p234 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1270 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p61 G) → (p241 G) → (¬p243 G) → (p234 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1271 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p61 G) → (p243 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1284 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p62 G) → (p251 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1295 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p63 G) → (p257 G) → (¬p259 G) → (p238 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1304 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p64 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1307 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p64 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1308 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p64 G) → (p245 G) → (¬p247 G) → (p244 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1316 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p65 G) → (p249 G) → (¬p251 G) → (p242 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1317 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p65 G) → (p251 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1318 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p65 G) → (p244 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1319 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p65 G) → (p251 G) → (¬p253 G) → (p244 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1329 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p66 G) → (p257 G) → (¬p259 G) → (p244 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1332 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p66 G) → (p259 G) → (¬p261 G) → (p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1340 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p67 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1341 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p67 G) → (p251 G) → (¬p253 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1343 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p67 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1344 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p67 G) → (p253 G) → (¬p255 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1346 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p67 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1352 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p68 G) → (p257 G) → (¬p259 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1355 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p68 G) → (p259 G) → (¬p261 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=8) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1358 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p68 G) → (p261 G) → (¬p263 G) → (p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1363 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p69 G) → (p257 G) → (¬p259 G) → (p256 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1366 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p69 G) → (p259 G) → (¬p261 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1369 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p69 G) → (p261 G) → (¬p263 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1372 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p69 G) → (p263 G) → (p262 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=10) (k:=1) (l:=9) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1374 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p70 G) → (p183 G) → (¬p186 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1385 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p71 G) → (¬p193 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1388 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p71 G) → (p193 G) → (¬p195 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1399 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p72 G) → (¬p201 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1402 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p72 G) → (p201 G) → (¬p203 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1412 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p73 G) → (¬p209 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1415 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p73 G) → (p209 G) → (¬p211 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1424 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p74 G) → (¬p217 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1435 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p75 G) → (¬p225 G) → (p271 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=2) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1482 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p80 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1485 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p80 G) → (p272 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1488 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p80 G) → (p273 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p80 G) → (p274 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1496 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p81 G) → (p272 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1497 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p81 G) → (p201 G) → (¬p203 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1498 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p81 G) → (p203 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1499 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p81 G) → (p273 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1501 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p81 G) → (p205 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1502 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p81 G) → (p274 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1507 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p82 G) → (¬p272 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1509 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p82 G) → (p209 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1511 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p82 G) → (p209 G) → (¬p211 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1512 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p82 G) → (p211 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1513 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p82 G) → (p274 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1522 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p83 G) → (p217 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1523 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p83 G) → (p274 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1524 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p83 G) → (p217 G) → (¬p219 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1532 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p84 G) → (¬p274 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1534 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p84 G) → (p225 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1545 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p85 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1582 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p89 G) → (p276 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1585 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p89 G) → (p277 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1588 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p89 G) → (p278 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1596 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p90 G) → (p277 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1599 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p90 G) → (p278 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1606 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p91 G) → (p217 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1608 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p91 G) → (p217 G) → (¬p219 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1609 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p91 G) → (p219 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1610 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p91 G) → (p278 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1611 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p91 G) → (p219 G) → (¬p221 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1619 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p92 G) → (p225 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1621 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p92 G) → (p225 G) → (¬p227 G) → (p278 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1622 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p92 G) → (p227 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1631 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p93 G) → (p233 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1642 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p94 G) → (p241 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1668 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p97 G) → (p280 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1671 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p97 G) → (p281 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1682 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p98 G) → (p281 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p98 G) → (p219 G) → (¬p221 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1685 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p98 G) → (p282 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1686 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p98 G) → (p221 G) → (¬p223 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1694 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p99 G) → (p225 G) → (¬p227 G) → (p281 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p99 G) → (p227 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1696 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p99 G) → (p282 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p99 G) → (p227 G) → (¬p229 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1705 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p100 G) → (p233 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1707 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p100 G) → (p233 G) → (¬p235 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1708 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p100 G) → (p235 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1717 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p101 G) → (p241 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1728 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p102 G) → (p249 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1744 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p104 G) → (p284 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1747 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p104 G) → (p285 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1750 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p104 G) → (p286 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1770 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p106 G) → (p233 G) → (¬p235 G) → (p285 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1771 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p106 G) → (p235 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1773 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p106 G) → (p235 G) → (¬p237 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1781 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p107 G) → (p241 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1783 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p107 G) → (p241 G) → (¬p243 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1793 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p108 G) → (p249 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1826 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p111 G) → (p235 G) → (¬p237 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1829 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p111 G) → (p237 G) → (¬p239 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1837 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p112 G) → (p241 G) → (¬p243 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1840 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p112 G) → (p243 G) → (¬p245 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1848 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p113 G) → (p249 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1850 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p113 G) → (p249 G) → (¬p251 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1862 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p114 G) → (p257 G) → (¬p259 G) → (p291 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1877 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p115 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1884 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p116 G) → (p243 G) → (¬p245 G) → (p293 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1889 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p116 G) → (p295 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1898 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p117 G) → (p251 G) → (¬p253 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1900 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p117 G) → (p295 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1908 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p118 G) → (p257 G) → (¬p259 G) → (p294 G) → (¬p295 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1911 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p118 G) → (p259 G) → (¬p261 G) → (p295 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1925 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p119 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=8) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1935 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p120 G) → (p253 G) → (¬p255 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1937 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p120 G) → (p299 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1946 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p121 G) → (p259 G) → (¬p261 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1949 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p121 G) → (p261 G) → (¬p263 G) → (p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1957 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p122 G) → (p301 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1960 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p122 G) → (p302 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1962 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (p122 G) → (p303 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=9) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1972 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p123 G) → (p261 G) → (¬p263 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1975 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p123 G) → (p263 G) → (p303 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=8) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1986 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p124 G) → (p263 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=10) (k:=2) (l:=9) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=10) (n:=15) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1988 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p125 G) → (¬p192 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1991 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p125 G) → (p192 G) → (¬p194 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2002 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p126 G) → (¬p200 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2005 {s : Nat} (G : Grid 3 11 s) (cap : s≤17) :
    (¬p126 G) → (p200 G) → (¬p202 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case03x11K17

