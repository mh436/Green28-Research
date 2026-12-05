import Case05x08K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K16

theorem h806 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p314 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h807 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p318 G) → (¬p316 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h808 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p316 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h809 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p316 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h811 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p318 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h812 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p318 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h813 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p320 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h814 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p320 G) → (¬p328 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h815 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p324 G) → (¬p322 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h816 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p322 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h817 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p322 G) → (¬p330 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h818 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p326 G) → (¬p324 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h819 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p324 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h820 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p324 G) → (¬p332 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h821 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p328 G) → (¬p326 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h822 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p326 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h823 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p326 G) → (¬p334 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h824 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p328 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h825 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p328 G) → (¬p336 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h826 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p332 G) → (¬p330 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h827 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p330 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h828 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p330 G) → (¬p338 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h829 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p334 G) → (¬p332 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h830 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p332 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h831 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p332 G) → (¬p340 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h832 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p336 G) → (¬p334 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h833 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p334 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h834 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p334 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h835 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p336 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p336 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h837 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p340 G) → (¬p338 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h838 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p338 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h839 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p338 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h841 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p340 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h842 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p340 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h844 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p342 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h845 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p342 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h846 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p344 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h847 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p344 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h849 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p346 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h850 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p346 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p350 G) → (¬p348 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h852 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p348 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p348 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p350 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h856 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p350 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p352 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h858 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p352 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p354 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h862 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p355 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h863 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p357 G) → (¬p356 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h864 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p356 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h865 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p357 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h867 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p358 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p358 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h869 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p360 G) → (¬p359 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h870 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p359 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h871 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p359 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p360 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h874 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p360 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p361 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h877 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p363 G) → (¬p362 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h878 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p362 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h879 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p362 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p363 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p363 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h884 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p364 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p364 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p365 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h887 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p365 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p367 G) → (¬p366 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h889 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p366 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h890 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p366 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h891 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p368 G) → (¬p367 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h892 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p367 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h893 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p367 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h895 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p368 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h896 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p368 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h897 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p369 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h898 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p369 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h900 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p370 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h901 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p370 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h902 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p372 G) → (¬p371 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h903 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p371 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h904 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p371 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h906 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p372 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h907 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p372 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h908 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p373 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h909 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p373 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h911 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p374 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h912 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p374 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h914 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p375 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h915 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p375 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h917 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p376 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h918 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p376 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h919 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p377 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h920 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p377 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h922 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p378 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p378 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h925 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p379 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h926 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p379 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h927 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p381 G) → (¬p380 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h928 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p380 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h929 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p380 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h930 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p381 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h931 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p381 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h933 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p382 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h934 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p382 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h936 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p383 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h939 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p384 G) → (¬p416 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h940 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p384 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h941 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p385 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h942 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p385 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h944 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p386 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p387 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p388 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h949 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p389 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h951 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p390 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h952 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p390 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p391 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h955 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p391 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h957 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p392 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h958 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p392 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p393 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h960 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p393 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h961 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p395 G) → (¬p394 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h962 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p394 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h963 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p394 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h964 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p396 G) → (¬p395 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h965 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p395 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h966 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p395 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h968 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p396 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h969 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p396 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h970 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p397 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h971 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p397 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h973 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p398 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h974 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p398 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h976 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p399 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h977 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p399 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h979 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p400 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h980 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p400 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h981 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p401 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h982 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p401 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h985 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p402 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h986 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p404 G) → (¬p403 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h987 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p403 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h988 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p403 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p405 G) → (¬p404 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h990 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p404 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h991 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p404 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h992 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p405 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h993 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p405 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h996 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p406 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h998 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p407 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h999 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p407 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1000 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p409 G) → (¬p408 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1001 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p408 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1002 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p408 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1003 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p409 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1004 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p409 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1007 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p410 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1009 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p411 G) → (¬p443 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1010 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p411 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1012 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p412 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1013 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p412 G) → (¬p416 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1014 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p413 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1015 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p413 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1018 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p414 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1020 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p415 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1021 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p415 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1023 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p416 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1025 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p417 G) → (¬p449 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1026 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p417 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1034 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p423 G) → (¬p422 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1035 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p422 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1036 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p424 G) → (¬p423 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1037 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p423 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1038 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p425 G) → (¬p424 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1039 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p424 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1040 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p425 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1042 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p426 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1043 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p428 G) → (¬p427 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1044 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p427 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1046 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p428 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1047 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p429 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1049 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p430 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1051 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p431 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1053 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p432 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1054 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p433 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p434 G) → (¬p438 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1058 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p435 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1060 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p436 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1061 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p437 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1063 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p438 G) → (¬p442 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1065 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p439 G) → (¬p443 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1067 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p440 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1068 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p441 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1072 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p443 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1074 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p444 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1075 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p445 G) → (¬p449 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1086 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p14 G) → (¬p297 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1088 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p14 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1091 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p14 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1094 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p14 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1099 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p15 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1100 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p15 G) → (¬p307 G) → (p296 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1101 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p15 G) → (p307 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1112 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p16 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1114 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p16 G) → (p315 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1123 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p17 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1124 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p17 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1126 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p17 G) → (p323 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1133 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p18 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1134 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p18 G) → (¬p302 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1135 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p18 G) → (¬p304 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1160 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p21 G) → (¬p307 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1161 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p21 G) → (p307 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1162 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p21 G) → (p306 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1163 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p21 G) → (p307 G) → (¬p309 G) → (p306 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1164 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p21 G) → (p309 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1165 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p21 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1168 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p21 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1173 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p22 G) → (¬p306 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1174 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p22 G) → (¬p315 G) → (p306 G) → (¬p308 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1175 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p22 G) → (p315 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1176 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p22 G) → (p308 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1185 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p23 G) → (¬p306 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1186 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p23 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1188 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p23 G) → (p323 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p23 G) → (p325 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1197 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p24 G) → (¬p308 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1198 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p24 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1200 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p24 G) → (p331 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1209 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p25 G) → (¬p312 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1211 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p25 G) → (p339 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=1) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1224 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p27 G) → (¬p315 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1225 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p27 G) → (p315 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1226 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p27 G) → (p314 G) → (¬p315 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1227 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (¬p27 G) → (p315 G) → (¬p317 G) → (p314 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1229 {s : Nat} (G : Grid 5 8 s) (cap : s≤16) :
    (p27 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

end Green28R16.Case05x08K16

