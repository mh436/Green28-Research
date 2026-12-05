import Case06x07K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K16

theorem h862 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p349 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h863 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p349 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h865 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p351 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h866 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p351 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h868 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p353 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h869 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p353 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h871 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p355 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p357 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h874 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p357 G) → (¬p365 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p361 G) → (¬p359 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h876 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p359 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h877 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p359 G) → (¬p367 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h879 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p361 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h880 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p361 G) → (¬p369 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p363 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p363 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h883 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p367 G) → (¬p365 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h884 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p365 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p365 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h886 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p369 G) → (¬p367 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h887 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p367 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p367 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h889 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p371 G) → (¬p369 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h890 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p369 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h891 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p369 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h892 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p371 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h893 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p371 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h894 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p375 G) → (¬p373 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h895 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p373 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h896 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p373 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h898 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p375 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h899 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p375 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h901 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p377 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h902 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p377 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h903 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p379 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h904 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p379 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h906 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p381 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h907 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p383 G) → (¬p382 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h908 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p382 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h909 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p384 G) → (¬p383 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h910 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p383 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h911 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p384 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h913 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p385 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h914 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p385 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h915 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p387 G) → (¬p386 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h916 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p386 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h917 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p386 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h919 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p387 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h920 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p387 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h922 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p388 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p390 G) → (¬p389 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h924 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p389 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h925 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p389 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h927 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p390 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h928 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p390 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h930 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p391 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h931 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p391 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h932 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p392 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h933 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p392 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h934 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p394 G) → (¬p393 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h935 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p393 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h936 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p393 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h938 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p394 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h939 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p394 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h941 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p395 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h942 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p395 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h943 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p396 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h944 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p396 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p397 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h947 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p397 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p399 G) → (¬p398 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h949 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p398 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h950 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p398 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h952 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p399 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h953 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p399 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p400 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h955 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p400 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h957 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p401 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h958 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p401 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p403 G) → (¬p402 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h960 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p402 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h961 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p402 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h963 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p403 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h964 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p403 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h965 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p404 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h966 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p404 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h968 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p405 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h969 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p405 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h971 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p406 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h972 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p406 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h973 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p408 G) → (¬p407 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h974 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p407 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h975 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p407 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h976 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p408 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h977 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p408 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h979 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p409 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h981 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p410 G) → (¬p438 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h983 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p411 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h984 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p412 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h986 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p413 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h987 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p413 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p414 G) → (¬p442 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h990 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p414 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h993 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p415 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h995 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p416 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h996 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p418 G) → (¬p417 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h997 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p417 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h998 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p417 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1000 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p418 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1001 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p418 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1003 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p419 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1004 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p419 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1005 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p420 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1006 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p420 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1008 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p421 G) → (¬p449 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1009 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p421 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1011 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p422 G) → (¬p450 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1012 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p422 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1014 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p423 G) → (¬p451 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1015 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p423 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1016 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p424 G) → (¬p452 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1017 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p424 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1019 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p425 G) → (¬p453 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1020 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p425 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1022 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p426 G) → (¬p454 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1023 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p426 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1025 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p427 G) → (¬p455 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1026 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p427 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1027 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p428 G) → (¬p456 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1028 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p428 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1031 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p429 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1033 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p430 G) → (¬p458 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1034 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p430 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1036 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p431 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1037 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p431 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1038 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p432 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1039 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p432 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1041 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p433 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1042 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p433 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1044 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p434 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1045 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p434 G) → (¬p438 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1046 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p436 G) → (¬p435 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1048 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p435 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1049 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p436 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1050 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p436 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1054 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p438 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p439 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1057 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p440 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1059 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p441 G) → (¬p469 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1060 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p441 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1062 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p442 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1063 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p442 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1065 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p443 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1066 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p443 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1068 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p444 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1070 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p445 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1071 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p445 G) → (¬p449 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1073 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p446 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1074 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p446 G) → (¬p450 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1076 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p447 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1077 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p447 G) → (¬p451 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1078 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p448 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1079 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p448 G) → (¬p452 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1082 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p449 G) → (¬p453 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1083 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p451 G) → (¬p450 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1084 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p450 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1085 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p450 G) → (¬p454 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1086 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p452 G) → (¬p451 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1087 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p451 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1088 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p451 G) → (¬p455 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1089 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p452 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1090 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p452 G) → (¬p456 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1093 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p453 G) → (¬p457 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1095 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p454 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1096 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p454 G) → (¬p458 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1098 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p455 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1099 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p455 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1100 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p456 G) → (¬p484 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1101 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p456 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1104 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p457 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1106 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p458 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1109 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p459 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1110 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p459 G) → (¬p463 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1111 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p460 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1112 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p460 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1118 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p462 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1121 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p463 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1122 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p464 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=5) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1123 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p464 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1131 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p470 G) → (¬p469 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1132 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p469 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1133 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p471 G) → (¬p470 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1134 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p470 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1136 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p471 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1137 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p472 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1139 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p473 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1141 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p474 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1143 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p475 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1144 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p476 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1146 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p477 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1148 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p478 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1150 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p479 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1151 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p480 G) → (¬p484 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1153 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p481 G) → (¬p485 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1155 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p482 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1156 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p484 G) → (¬p483 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1157 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p483 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1158 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p484 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1162 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p486 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1164 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p487 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1165 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p488 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1176 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p14 G) → (¬p332 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1177 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p14 G) → (p332 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1178 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p14 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1181 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p14 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1189 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p15 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1190 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p15 G) → (¬p342 G) → (p331 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1191 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p15 G) → (p342 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1201 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p16 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1202 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p16 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1203 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p16 G) → (¬p350 G) → (p334 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1213 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p17 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1214 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p17 G) → (¬p337 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1215 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p17 G) → (¬p358 G) → (p337 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1225 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p18 G) → (¬p339 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1240 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p20 G) → (¬p342 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1241 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p20 G) → (p342 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1242 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p20 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1243 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p20 G) → (p342 G) → (¬p344 G) → (p341 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1245 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p20 G) → (p343 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1248 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p20 G) → (p345 G) → (¬p346 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1253 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p21 G) → (¬p341 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1254 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p21 G) → (¬p350 G) → (p341 G) → (¬p343 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1255 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p21 G) → (p350 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1257 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p21 G) → (p350 G) → (¬p352 G) → (p343 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1258 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p21 G) → (p352 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1261 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p21 G) → (p354 G) → (¬p347 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1266 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p22 G) → (¬p343 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1267 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (¬p22 G) → (¬p358 G) → (p343 G) → (¬p345 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1277 {s : Nat} (G : Grid 6 7 s) (cap : s≤16) :
    (p23 G) → (¬p343 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

end Green28R16.Case06x07K16

