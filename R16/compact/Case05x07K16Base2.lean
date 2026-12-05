import Case05x07K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K16

theorem h832 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p337 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h833 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p337 G) → (¬p342 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h834 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p339 G) → (¬p338 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h835 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p338 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h836 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p338 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h837 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p340 G) → (¬p339 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h838 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p339 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h839 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p339 G) → (¬p344 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h840 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p341 G) → (¬p340 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h841 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p340 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h842 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p340 G) → (¬p345 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h843 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p342 G) → (¬p341 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h844 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p341 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h845 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p341 G) → (¬p346 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h846 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p342 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h847 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p342 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h849 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p343 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h850 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p343 G) → (¬p348 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p345 G) → (¬p344 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h852 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p344 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p344 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h854 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p346 G) → (¬p345 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h855 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p345 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h856 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p345 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p347 G) → (¬p346 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h858 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p346 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h859 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p346 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p347 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h861 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p347 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h864 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p348 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h865 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p350 G) → (¬p349 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h866 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p349 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h867 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p349 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p351 G) → (¬p350 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h869 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p350 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h870 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p350 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h871 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p352 G) → (¬p351 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h872 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p351 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p351 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h874 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p352 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p352 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h878 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p353 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h880 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p354 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p354 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p356 G) → (¬p355 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h883 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p355 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h884 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p355 G) → (¬p360 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p357 G) → (¬p356 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h886 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p356 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h887 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p356 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p357 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h889 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p357 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h899 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p364 G) → (¬p363 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h900 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p363 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h901 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p365 G) → (¬p364 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h902 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p364 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h903 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p366 G) → (¬p365 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h904 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p365 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h905 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p367 G) → (¬p366 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h906 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p366 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h907 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p367 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h909 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p368 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h910 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p370 G) → (¬p369 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h911 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p369 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h912 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p371 G) → (¬p370 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h913 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p370 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h914 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p372 G) → (¬p371 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h915 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p371 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h916 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p372 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h918 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p373 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h919 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p375 G) → (¬p374 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h920 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p374 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h921 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p376 G) → (¬p375 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h922 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p375 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p377 G) → (¬p376 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h924 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p376 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h925 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p377 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h926 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p379 G) → (¬p378 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h927 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p378 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h928 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p380 G) → (¬p379 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h929 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p379 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h930 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p381 G) → (¬p380 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h931 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p380 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h932 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p382 G) → (¬p381 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h933 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p381 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h934 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p382 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h937 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p385 G) → (¬p384 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h938 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p384 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h939 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p386 G) → (¬p385 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h940 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p385 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h941 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p387 G) → (¬p386 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h942 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p386 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h943 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p387 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h957 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p13 G) → (¬p226 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h958 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p13 G) → (p226 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h959 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p13 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h961 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p13 G) → (p229 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h962 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p13 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h965 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p13 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h973 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p14 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h974 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p14 G) → (¬p239 G) → (p225 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h975 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p14 G) → (p239 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h978 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p14 G) → (p241 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h988 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p15 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h989 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p15 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h990 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p15 G) → (¬p249 G) → (p228 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h991 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p15 G) → (p249 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h997 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p15 G) → (p253 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1002 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p16 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1003 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p16 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1004 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p16 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1005 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p16 G) → (¬p259 G) → (p231 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1006 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p16 G) → (p259 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1009 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p16 G) → (p261 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1016 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p17 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1017 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p17 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1018 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p17 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1019 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p17 G) → (¬p269 G) → (p234 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1020 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p17 G) → (p269 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1023 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p17 G) → (p271 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1038 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p19 G) → (¬p239 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1039 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p19 G) → (p239 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1040 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p19 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1041 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p19 G) → (p239 G) → (¬p241 G) → (p238 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1042 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p19 G) → (p241 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1043 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p19 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1046 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p19 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1049 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p19 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1054 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p20 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1055 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p20 G) → (¬p249 G) → (p238 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1056 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p20 G) → (p249 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1057 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p20 G) → (p240 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1058 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p20 G) → (p249 G) → (¬p251 G) → (p240 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1059 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p20 G) → (p251 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1060 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p20 G) → (p242 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1069 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p21 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1070 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p21 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1071 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p21 G) → (¬p259 G) → (p240 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1072 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p21 G) → (p259 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1073 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p21 G) → (p242 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1074 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p21 G) → (p259 G) → (¬p261 G) → (p242 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1075 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p21 G) → (p261 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1076 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p21 G) → (p244 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1078 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p21 G) → (p263 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1084 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p22 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1085 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p22 G) → (¬p242 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1087 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p22 G) → (p269 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1090 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p22 G) → (p271 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1108 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p24 G) → (¬p249 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1109 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p24 G) → (p249 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1110 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p24 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1111 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p24 G) → (p249 G) → (¬p251 G) → (p248 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1112 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p24 G) → (p251 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1113 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p24 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1114 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p24 G) → (p251 G) → (¬p253 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1116 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p24 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1117 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p24 G) → (p253 G) → (¬p255 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1124 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p25 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1125 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p25 G) → (¬p259 G) → (p248 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1126 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p25 G) → (p259 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1127 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p25 G) → (p250 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1128 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p25 G) → (p259 G) → (¬p261 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1129 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p25 G) → (p261 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1130 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p25 G) → (p252 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1131 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p25 G) → (p261 G) → (¬p263 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1132 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p25 G) → (p263 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1133 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p25 G) → (p254 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1139 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p26 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1140 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p26 G) → (¬p250 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1141 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p26 G) → (¬p269 G) → (p250 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1142 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p26 G) → (p269 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1143 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p26 G) → (p252 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1144 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p26 G) → (p269 G) → (¬p271 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1145 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p26 G) → (p271 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1146 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p26 G) → (p254 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1147 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p26 G) → (p271 G) → (¬p273 G) → (p254 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1148 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p26 G) → (p273 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1156 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p27 G) → (¬p279 G) → (p252 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1159 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p27 G) → (p279 G) → (¬p281 G) → (p254 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1162 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p27 G) → (p281 G) → (¬p283 G) → (p256 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1166 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p28 G) → (¬p259 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1167 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p259 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1168 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1169 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p28 G) → (p259 G) → (¬p261 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1170 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p261 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1171 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1172 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p28 G) → (p261 G) → (¬p263 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1173 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p263 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1174 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1175 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p28 G) → (p263 G) → (¬p265 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1177 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1179 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p267 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1180 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p28 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1182 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1183 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p29 G) → (¬p269 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1184 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p269 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1185 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p260 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1186 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p29 G) → (p269 G) → (¬p271 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1187 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p271 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1188 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p262 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1189 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p29 G) → (p271 G) → (¬p273 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1190 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p273 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p264 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1192 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p29 G) → (p273 G) → (¬p275 G) → (p264 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1193 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p275 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p29 G) → (p266 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1199 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p30 G) → (¬p279 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1202 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p30 G) → (p279 G) → (¬p281 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1205 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p30 G) → (p281 G) → (¬p283 G) → (p264 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1208 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p30 G) → (p283 G) → (¬p285 G) → (p266 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1211 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p31 G) → (¬p269 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1212 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p269 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1213 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1214 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p31 G) → (p269 G) → (¬p271 G) → (p268 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1215 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p271 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1216 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1217 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p31 G) → (p271 G) → (¬p273 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1218 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p273 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1219 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1220 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p31 G) → (p273 G) → (¬p275 G) → (p272 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1221 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p275 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1222 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1223 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p31 G) → (p275 G) → (¬p277 G) → (p274 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1224 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p277 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1225 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p31 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1228 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p32 G) → (¬p279 G) → (p268 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1231 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p32 G) → (p279 G) → (¬p281 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1234 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p32 G) → (p281 G) → (¬p283 G) → (p272 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1237 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p32 G) → (p283 G) → (¬p285 G) → (p274 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1240 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p32 G) → (p285 G) → (¬p287 G) → (p276 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1242 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p33 G) → (¬p279 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1245 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p33 G) → (p279 G) → (¬p281 G) → (p278 G) → (¬p280 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1248 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p33 G) → (p281 G) → (¬p283 G) → (p280 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1251 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p33 G) → (p283 G) → (¬p285 G) → (p282 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1254 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p33 G) → (p285 G) → (¬p287 G) → (p284 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1257 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (¬p33 G) → (p287 G) → (p286 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1258 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p34 G) → (¬p226 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1261 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p34 G) → (p293 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1264 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p34 G) → (p294 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1267 {s : Nat} (G : Grid 5 7 s) (cap : s≤16) :
    (p34 G) → (p295 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

end Green28R16.Case05x07K16

