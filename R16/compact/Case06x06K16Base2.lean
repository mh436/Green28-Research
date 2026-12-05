import Case06x06K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K16

theorem h847 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p345 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h848 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p345 G) → (¬p350 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h849 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p347 G) → (¬p346 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h850 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p346 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h851 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p346 G) → (¬p351 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h852 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p347 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h853 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p347 G) → (¬p352 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h855 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p348 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h856 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p348 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h857 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p350 G) → (¬p349 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h858 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p349 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h859 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p349 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h860 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p351 G) → (¬p350 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h861 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p350 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h862 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p350 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h863 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p352 G) → (¬p351 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h864 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p351 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h865 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p351 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p352 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h867 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p352 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h872 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p356 G) → (¬p355 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h873 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p355 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h874 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p357 G) → (¬p356 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h875 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p356 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h876 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p357 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h877 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p359 G) → (¬p358 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h878 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p358 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h879 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p358 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h880 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p360 G) → (¬p359 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h881 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p359 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p359 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h883 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p361 G) → (¬p360 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h884 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p360 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p360 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p362 G) → (¬p361 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h887 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p361 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p361 G) → (¬p366 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h889 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p362 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h890 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p362 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h891 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p364 G) → (¬p363 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h892 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p363 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h893 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p363 G) → (¬p368 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h894 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p365 G) → (¬p364 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h895 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p364 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h896 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p364 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h897 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p366 G) → (¬p365 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h898 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p365 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h899 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p365 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h900 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p367 G) → (¬p366 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h901 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p366 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h902 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p366 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h903 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p367 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h904 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p367 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h905 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p369 G) → (¬p368 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h906 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p368 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h907 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p368 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h908 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p370 G) → (¬p369 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h909 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p369 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h910 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p369 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h911 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p371 G) → (¬p370 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h912 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p370 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h913 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p370 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h914 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p372 G) → (¬p371 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h915 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p371 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h916 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p371 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h917 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p372 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h918 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p372 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h920 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p373 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p374 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h924 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p374 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h926 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p375 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h927 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p375 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h928 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p377 G) → (¬p376 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h929 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p376 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h930 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p376 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h931 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p377 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h932 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p377 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h934 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p378 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h937 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p379 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h938 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p379 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h940 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p380 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h941 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p380 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h943 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p381 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h944 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p381 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h945 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p382 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p382 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h956 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p389 G) → (¬p388 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h957 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p388 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h958 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p390 G) → (¬p389 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h959 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p389 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h960 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p391 G) → (¬p390 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h961 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p390 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h962 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p392 G) → (¬p391 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h963 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p391 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h964 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p392 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h966 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p393 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h968 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p394 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h969 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p396 G) → (¬p395 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h970 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p395 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h971 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p397 G) → (¬p396 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h972 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p396 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h973 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p397 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h975 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p398 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h977 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p399 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h978 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p401 G) → (¬p400 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h979 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p400 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h980 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p402 G) → (¬p401 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h981 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p401 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h982 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p402 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h984 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p403 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h986 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p404 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h987 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p406 G) → (¬p405 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h988 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p405 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p407 G) → (¬p406 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h990 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p406 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h991 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p407 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1005 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p13 G) → (¬p241 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1006 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p13 G) → (p241 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1007 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p13 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1009 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p13 G) → (p244 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1010 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p13 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1012 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p13 G) → (p247 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1013 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p13 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1021 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p14 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1023 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p14 G) → (p254 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1026 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p14 G) → (p256 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1036 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p15 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1037 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p15 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1039 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p15 G) → (p264 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1042 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p15 G) → (p266 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1045 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p15 G) → (p268 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1050 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p16 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1051 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p16 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1052 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p16 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1054 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p16 G) → (p274 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1057 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p16 G) → (p276 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1060 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p16 G) → (p278 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1075 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p18 G) → (¬p254 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1076 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p18 G) → (p254 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1077 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p18 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1078 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p18 G) → (p254 G) → (¬p256 G) → (p253 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1079 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p18 G) → (p256 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1080 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p18 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1081 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p18 G) → (p256 G) → (¬p258 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1083 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p18 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1086 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p18 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1091 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p19 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1092 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p19 G) → (¬p264 G) → (p253 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1093 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p19 G) → (p264 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1094 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p19 G) → (p255 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1095 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p19 G) → (p264 G) → (¬p266 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1096 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p19 G) → (p266 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1097 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p19 G) → (p257 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1099 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p19 G) → (p268 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1100 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p19 G) → (p259 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1106 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p20 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1107 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p20 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1108 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p20 G) → (¬p274 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1109 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p20 G) → (p274 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1111 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p20 G) → (p274 G) → (¬p276 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1112 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p20 G) → (p276 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1115 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p20 G) → (p278 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1123 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p21 G) → (¬p284 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1126 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p21 G) → (p284 G) → (¬p286 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1129 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p21 G) → (p286 G) → (¬p288 G) → (p261 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1133 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p22 G) → (¬p264 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1134 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p22 G) → (p264 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1135 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p22 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1136 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p22 G) → (p264 G) → (¬p266 G) → (p263 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1137 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p22 G) → (p266 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1138 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p22 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1139 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p22 G) → (p266 G) → (¬p268 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1140 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p22 G) → (p268 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1141 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p22 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1142 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p22 G) → (p268 G) → (¬p270 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1144 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p22 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1149 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p23 G) → (¬p263 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1150 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p23 G) → (¬p274 G) → (p263 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1151 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p23 G) → (p274 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1152 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p23 G) → (p265 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1153 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p23 G) → (p274 G) → (¬p276 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1154 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p23 G) → (p276 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1155 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p23 G) → (p267 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1156 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p23 G) → (p276 G) → (¬p278 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1157 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p23 G) → (p278 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1159 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p23 G) → (p278 G) → (¬p280 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1160 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p23 G) → (p280 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1166 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p24 G) → (¬p284 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1169 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p24 G) → (p284 G) → (¬p286 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1172 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p24 G) → (p286 G) → (¬p288 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1175 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p24 G) → (p288 G) → (¬p290 G) → (p271 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1178 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p25 G) → (¬p274 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1179 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p274 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1180 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1181 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p25 G) → (p274 G) → (¬p276 G) → (p273 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1182 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p276 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1183 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1184 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p25 G) → (p276 G) → (¬p278 G) → (p275 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1185 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p278 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1186 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1187 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p25 G) → (p278 G) → (¬p280 G) → (p277 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1188 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p280 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1189 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p25 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1190 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p25 G) → (p280 G) → (¬p282 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1195 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p26 G) → (¬p284 G) → (p273 G) → (¬p275 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1198 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p26 G) → (p284 G) → (¬p286 G) → (p275 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1201 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p26 G) → (p286 G) → (¬p288 G) → (p277 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1204 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p26 G) → (p288 G) → (¬p290 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1207 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p26 G) → (p290 G) → (¬p292 G) → (p281 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1209 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p27 G) → (¬p284 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1212 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p27 G) → (p284 G) → (¬p286 G) → (p283 G) → (¬p285 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1215 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p27 G) → (p286 G) → (¬p288 G) → (p285 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1218 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p27 G) → (p288 G) → (¬p290 G) → (p287 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1221 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p27 G) → (p290 G) → (¬p292 G) → (p289 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1224 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p27 G) → (p292 G) → (p291 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1225 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p28 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1226 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p28 G) → (p241 G) → (¬p244 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1228 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p28 G) → (p298 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1231 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p28 G) → (p299 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1237 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p28 G) → (p301 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1240 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p29 G) → (¬p254 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1241 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p29 G) → (p254 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1242 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p29 G) → (p298 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1243 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p29 G) → (p254 G) → (¬p256 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1244 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p29 G) → (p256 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1245 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p29 G) → (p299 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1247 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p29 G) → (p258 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1248 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p29 G) → (p300 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p29 G) → (p301 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1256 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p30 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1257 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p30 G) → (¬p264 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1258 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p30 G) → (p264 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1259 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p30 G) → (p299 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1261 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p30 G) → (p266 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1264 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p30 G) → (p268 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1271 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p31 G) → (¬p298 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1272 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p31 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1273 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p31 G) → (¬p274 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1274 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (p31 G) → (p274 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1276 {s : Nat} (G : Grid 6 6 s) (cap : s≤16) :
    (¬p31 G) → (p274 G) → (¬p276 G) → (p300 G) → (¬p301 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case06x06K16

