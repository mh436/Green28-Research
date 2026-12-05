import Case05x06K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K17

theorem h820 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p319 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h821 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p319 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h822 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p321 G) → (¬p320 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h823 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p320 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h824 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p320 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p322 G) → (¬p321 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h826 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p321 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h827 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p321 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p322 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p322 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p327 G) → (¬p326 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h843 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p331 G) → (¬p330 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h844 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p330 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h845 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p332 G) → (¬p331 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h846 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p331 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h847 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p333 G) → (¬p332 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h848 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p332 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h849 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p334 G) → (¬p333 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h850 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p333 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p335 G) → (¬p334 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h852 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p334 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p336 G) → (¬p335 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h854 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p335 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p336 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p337 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h858 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p339 G) → (¬p338 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h859 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p338 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p340 G) → (¬p339 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h861 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p339 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h862 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p341 G) → (¬p340 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h863 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p340 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h864 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p342 G) → (¬p341 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h865 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p341 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p343 G) → (¬p342 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h867 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p342 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p343 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h870 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p344 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h871 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p346 G) → (¬p345 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h872 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p345 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p347 G) → (¬p346 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h874 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p346 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p348 G) → (¬p347 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h876 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p347 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h877 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p349 G) → (¬p348 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h878 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p348 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h879 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p350 G) → (¬p349 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h880 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p349 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p350 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h883 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p351 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h884 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p353 G) → (¬p352 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h885 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p352 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p354 G) → (¬p353 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h887 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p353 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p355 G) → (¬p354 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h889 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p354 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h890 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p356 G) → (¬p355 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h891 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p355 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h892 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p357 G) → (¬p356 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h893 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p356 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h894 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p357 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h901 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p362 G) → (¬p361 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h903 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p363 G) → (¬p362 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h905 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p364 G) → (¬p363 G) → False :=
  fun v0 v1 => level_nest (n:=14) v0 v1

theorem h914 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p12 G) → (¬p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h915 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p165 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h916 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p164 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h918 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p168 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h919 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p167 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h921 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p171 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h922 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p170 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h924 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p174 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h925 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h927 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p177 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h928 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p176 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h930 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p180 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h931 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p12 G) → (p179 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h936 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h937 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p13 G) → (¬p184 G) → (p164 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h938 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p184 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h939 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p167 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h941 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p186 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h942 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p170 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h944 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p188 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h945 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p173 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h947 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p190 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h948 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p176 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h950 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p192 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h951 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p179 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h952 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p13 G) → (p192 G) → (¬p194 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h953 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p13 G) → (p194 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h957 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h958 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h959 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p14 G) → (¬p198 G) → (p167 G) → (¬p170 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h960 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p198 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h961 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p170 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h963 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p200 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h964 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p173 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h966 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p202 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h967 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p176 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h969 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p204 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h975 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p14 G) → (p208 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h977 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h978 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (¬p167 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h979 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (¬p170 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h980 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p15 G) → (¬p212 G) → (p170 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h981 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (p212 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h982 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (p173 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h984 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (p214 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h986 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p15 G) → (p214 G) → (¬p216 G) → (p176 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h987 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (p216 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h990 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (p218 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h993 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (p220 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h994 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p15 G) → (p222 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1000 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p16 G) → (¬p226 G) → (p173 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1014 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p17 G) → (¬p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1015 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1016 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1017 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p17 G) → (p184 G) → (¬p186 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1018 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p186 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1019 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1020 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p17 G) → (p186 G) → (¬p188 G) → (p185 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1021 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p188 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1022 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1023 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p17 G) → (p188 G) → (¬p190 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1024 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p190 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1025 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1026 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p17 G) → (p190 G) → (¬p192 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1027 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p192 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1028 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1031 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p17 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1036 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1037 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p18 G) → (¬p198 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1038 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p198 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1039 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p185 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1040 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p18 G) → (p198 G) → (¬p200 G) → (p185 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1041 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p200 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1042 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p187 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1043 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p18 G) → (p200 G) → (¬p202 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1044 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p202 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1045 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p189 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1046 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p18 G) → (p202 G) → (¬p204 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1047 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p204 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1048 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p191 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1049 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p18 G) → (p204 G) → (¬p206 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1050 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p206 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1053 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p18 G) → (p208 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1057 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1058 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1059 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p19 G) → (¬p212 G) → (p185 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1060 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p212 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1061 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p187 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1062 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p19 G) → (p212 G) → (¬p214 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1063 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p214 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1064 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p189 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1065 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p19 G) → (p214 G) → (¬p216 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1066 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p216 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1067 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p191 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1068 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p19 G) → (p216 G) → (¬p218 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1069 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p218 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1072 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p220 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1075 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p19 G) → (p222 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1080 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p20 G) → (¬p226 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1083 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p20 G) → (p226 G) → (¬p228 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1086 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p20 G) → (p228 G) → (¬p230 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1096 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p21 G) → (¬p198 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1097 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p198 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1098 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1099 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p21 G) → (p198 G) → (¬p200 G) → (p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1100 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p200 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1101 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1102 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p21 G) → (p200 G) → (¬p202 G) → (p199 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1103 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p202 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1104 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1105 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p21 G) → (p202 G) → (¬p204 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1106 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p204 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1107 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1108 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p21 G) → (p204 G) → (¬p206 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1109 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p206 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1110 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1111 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p21 G) → (p206 G) → (¬p208 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1113 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p21 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1118 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1119 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p22 G) → (¬p212 G) → (p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1120 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p212 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1121 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p199 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1122 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p22 G) → (p212 G) → (¬p214 G) → (p199 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1123 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p214 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1124 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p201 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1125 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p22 G) → (p214 G) → (¬p216 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1126 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p216 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1127 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p203 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1128 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p22 G) → (p216 G) → (¬p218 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1129 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p218 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1130 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p205 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1131 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p22 G) → (p218 G) → (¬p220 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1132 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p220 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1133 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p207 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1134 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p22 G) → (p220 G) → (¬p222 G) → (p207 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1135 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p22 G) → (p222 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1141 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p23 G) → (¬p226 G) → (p199 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1144 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p23 G) → (p226 G) → (¬p228 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1147 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p23 G) → (p228 G) → (¬p230 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1150 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p23 G) → (p230 G) → (¬p232 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1153 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p23 G) → (p232 G) → (¬p234 G) → (p207 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1156 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p23 G) → (p234 G) → (¬p236 G) → (p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1159 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p24 G) → (¬p212 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1160 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p212 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1161 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1162 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p24 G) → (p212 G) → (¬p214 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1163 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p214 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1164 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1165 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p24 G) → (p214 G) → (¬p216 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1166 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p216 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1167 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1168 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p24 G) → (p216 G) → (¬p218 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1169 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p218 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1170 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1171 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p24 G) → (p218 G) → (¬p220 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1172 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p220 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1173 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1174 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p24 G) → (p220 G) → (¬p222 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1175 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p222 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1176 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p24 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1177 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p24 G) → (p222 G) → (¬p224 G) → (p221 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1182 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p25 G) → (¬p226 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1185 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p25 G) → (p226 G) → (¬p228 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1188 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p25 G) → (p228 G) → (¬p230 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1191 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p25 G) → (p230 G) → (¬p232 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1194 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p25 G) → (p232 G) → (¬p234 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1197 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p25 G) → (p234 G) → (¬p236 G) → (p221 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1200 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p25 G) → (p236 G) → (¬p238 G) → (p223 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1202 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (¬p226 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1205 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (p226 G) → (¬p228 G) → (p225 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1208 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (p228 G) → (¬p230 G) → (p227 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1211 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (p230 G) → (¬p232 G) → (p229 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1214 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (p232 G) → (¬p234 G) → (p231 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1217 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (p234 G) → (¬p236 G) → (p233 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1220 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (p236 G) → (¬p238 G) → (p235 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1223 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (¬p26 G) → (p238 G) → (p237 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1224 {s : Nat} (G : Grid 5 6 s) (cap : s≤17) :
    (p27 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

end Green28R16.Case05x06K17

