import Case04x10K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x10K17

theorem h831 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p303 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h832 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p307 G) → (¬p305 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h833 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p305 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h834 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p305 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h835 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p309 G) → (¬p307 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h836 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p307 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h837 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p307 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h838 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p311 G) → (¬p309 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h839 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p309 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h840 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p309 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h842 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p311 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h843 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p315 G) → (¬p313 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h844 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p313 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h845 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p313 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h846 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p317 G) → (¬p315 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h847 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p315 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h848 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p315 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h850 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p317 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p317 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h852 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p319 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p319 G) → (¬p327 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p321 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h856 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p321 G) → (¬p329 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h858 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p323 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h859 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p323 G) → (¬p331 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h861 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p325 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h862 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p325 G) → (¬p333 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h863 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p327 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h864 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p327 G) → (¬p335 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p329 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h867 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p329 G) → (¬p337 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h869 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p331 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h870 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p331 G) → (¬p339 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h872 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p333 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p333 G) → (¬p341 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h874 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p335 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p335 G) → (¬p343 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h880 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p339 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p339 G) → (¬p347 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h883 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p341 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h884 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p341 G) → (¬p349 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p343 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p343 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p345 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h889 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p345 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h891 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p347 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h892 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p347 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h894 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p349 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h895 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p349 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h896 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p351 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h897 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p351 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h900 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p353 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h902 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p355 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h905 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p357 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h906 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p357 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h907 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p359 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h908 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p359 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h912 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p362 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=9) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h914 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p363 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=9) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h915 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p364 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=9) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h917 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p365 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h918 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p365 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h920 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p366 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h921 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p366 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p367 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h924 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p367 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h926 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p368 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h928 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p369 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h929 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p369 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h931 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p370 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h932 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p370 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h934 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p371 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h935 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p371 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h936 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p372 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h937 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p372 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h940 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p373 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h942 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p374 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h943 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p374 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h945 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p375 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p375 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p376 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h951 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p377 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h953 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p378 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p378 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h956 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p379 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h957 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p379 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h958 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p380 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p380 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h962 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p381 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h964 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p382 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h965 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p382 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h967 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p383 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h968 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p383 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h969 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p384 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h973 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p385 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h974 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p387 G) → (¬p386 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h975 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p386 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h976 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p386 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h978 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p387 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h979 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p387 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h980 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p388 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h981 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p388 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h986 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p390 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h987 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p390 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p391 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h990 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p391 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h991 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p392 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h992 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p392 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h995 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p393 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h997 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p394 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h998 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p394 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1000 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p395 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1001 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p395 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1002 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p396 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1003 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p396 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1006 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p397 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1009 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p398 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1011 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p399 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=8) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1012 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p399 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1013 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p400 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=8) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1014 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p400 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=8) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=8) (j:=9) (by decide) (by decide)) _)) v0 v1

theorem h1023 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p405 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1024 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p407 G) → (¬p406 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1025 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p406 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1027 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p407 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1028 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p408 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1030 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p409 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1031 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p411 G) → (¬p410 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1032 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p410 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1034 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p411 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1035 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p412 G) → (¬p416 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1037 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p413 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1039 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p414 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1041 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p415 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1042 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p416 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1044 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p417 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1046 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p418 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1048 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p419 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1049 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p420 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1051 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p421 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1053 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p422 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1055 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p423 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p424 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1060 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p426 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1062 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p427 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1063 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p428 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1067 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p430 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1069 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p431 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1070 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p432 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1075 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p436 G) → (¬p435 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1076 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p435 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=7) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1077 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p436 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=7) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1088 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p15 G) → (¬p288 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1089 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p15 G) → (p288 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1090 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p15 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1092 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p15 G) → (p291 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1101 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p16 G) → (¬p287 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1102 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p16 G) → (¬p298 G) → (p287 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1103 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p16 G) → (p298 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1106 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p16 G) → (p300 G) → (¬p293 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1114 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p17 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1125 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p18 G) → (¬p290 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1126 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p18 G) → (¬p293 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1128 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p18 G) → (p314 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1137 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p19 G) → (¬p295 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1185 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p24 G) → (¬p298 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1186 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p24 G) → (p298 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1187 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p24 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1188 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p24 G) → (p298 G) → (¬p300 G) → (p297 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1189 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p24 G) → (p300 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1190 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p24 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1193 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p24 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1198 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p25 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1199 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p25 G) → (¬p306 G) → (p297 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1200 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p25 G) → (p306 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1201 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p25 G) → (p299 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1203 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p25 G) → (p308 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1211 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p26 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1213 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p26 G) → (p314 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1216 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p26 G) → (p316 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1221 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p27 G) → (¬p297 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1222 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p27 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1223 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p27 G) → (¬p301 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1225 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p27 G) → (p322 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1228 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p27 G) → (p324 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=1) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1234 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p28 G) → (¬p303 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1270 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p32 G) → (¬p306 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1271 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p32 G) → (p306 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1272 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p32 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1273 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p32 G) → (p306 G) → (¬p308 G) → (p305 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1274 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p32 G) → (p308 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1275 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p32 G) → (p307 G) → (¬p308 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1276 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p32 G) → (p308 G) → (¬p310 G) → (p307 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1283 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p33 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1284 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p33 G) → (¬p314 G) → (p305 G) → (¬p307 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1285 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p33 G) → (p314 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1287 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p33 G) → (p314 G) → (¬p316 G) → (p307 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1288 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p33 G) → (p316 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1289 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p33 G) → (p309 G) → (¬p316 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1290 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p33 G) → (p316 G) → (¬p318 G) → (p309 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1295 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p34 G) → (¬p305 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1296 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p34 G) → (¬p307 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1298 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p34 G) → (p322 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1300 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p34 G) → (p322 G) → (¬p324 G) → (p309 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1308 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p35 G) → (¬p309 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1310 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p35 G) → (p330 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1321 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p36 G) → (p338 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1344 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p39 G) → (¬p314 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1345 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p39 G) → (p314 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1346 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p39 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1347 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p39 G) → (p314 G) → (¬p316 G) → (p313 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1350 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p39 G) → (p316 G) → (¬p318 G) → (p315 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1357 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p40 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1358 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p40 G) → (¬p322 G) → (p313 G) → (¬p315 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1361 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p40 G) → (p322 G) → (¬p324 G) → (p315 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p40 G) → (p324 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1369 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p41 G) → (¬p313 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1372 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p41 G) → (p330 G) → (¬p317 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1375 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p41 G) → (p332 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1384 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p42 G) → (p338 G) → (¬p319 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1395 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p43 G) → (p346 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=3) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1408 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p45 G) → (¬p322 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1409 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p45 G) → (p322 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1411 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p45 G) → (p322 G) → (¬p324 G) → (p321 G) → (¬p323 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1412 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p45 G) → (p324 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1413 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p45 G) → (p323 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1414 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p45 G) → (p324 G) → (¬p326 G) → (p323 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1426 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p46 G) → (p332 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1436 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p47 G) → (p338 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1448 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p48 G) → (p346 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1467 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p50 G) → (p332 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1480 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p51 G) → (p338 G) → (¬p340 G) → (p331 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1481 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p51 G) → (p340 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1494 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (p52 G) → (p348 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1505 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p53 G) → (p354 G) → (¬p356 G) → (p335 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1515 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p54 G) → (p340 G) → (¬p342 G) → (p339 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1526 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p55 G) → (p346 G) → (¬p348 G) → (p339 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1529 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p55 G) → (p348 G) → (¬p350 G) → (p341 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1539 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p56 G) → (p354 G) → (¬p356 G) → (p341 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 4 10 s) (cap : s≤17) :
    (¬p56 G) → (p356 G) → (¬p358 G) → (p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case04x10K17

