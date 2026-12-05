import Case04x09K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K17

theorem h872 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p348 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h873 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p348 G) → (¬p353 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h874 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p349 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h875 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p349 G) → (¬p354 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h878 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p350 G) → (¬p355 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h881 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p351 G) → (¬p356 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h882 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p353 G) → (¬p352 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h883 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p352 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h884 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p352 G) → (¬p357 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h885 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p354 G) → (¬p353 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h886 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p353 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h887 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p353 G) → (¬p358 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h888 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p354 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h889 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p354 G) → (¬p359 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h895 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p356 G) → (¬p361 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h898 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p357 G) → (¬p362 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h899 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p359 G) → (¬p358 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h901 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p358 G) → (¬p363 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h902 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p359 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h903 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p359 G) → (¬p364 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h913 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p366 G) → (¬p365 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h914 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p365 G) → (¬p370 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h915 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p367 G) → (¬p366 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h916 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p366 G) → (¬p371 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h917 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p368 G) → (¬p367 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h918 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p367 G) → (¬p372 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h920 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p368 G) → (¬p373 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h921 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p369 G) → (¬p374 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p370 G) → (¬p375 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h924 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p372 G) → (¬p371 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h925 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p371 G) → (¬p376 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h926 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p373 G) → (¬p372 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h927 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p372 G) → (¬p377 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h929 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p373 G) → (¬p378 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h930 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p374 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h932 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p375 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h933 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p377 G) → (¬p376 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h934 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p376 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h935 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p378 G) → (¬p377 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h936 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p377 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h937 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p379 G) → (¬p378 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h938 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p378 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h939 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p379 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h941 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p380 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h943 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p381 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h944 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p383 G) → (¬p382 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h945 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p382 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h947 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p383 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p384 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h950 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p385 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h952 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p386 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p387 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h955 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p389 G) → (¬p388 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h956 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p388 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h957 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p389 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p390 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h963 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p392 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h965 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p393 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h966 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p394 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h971 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p398 G) → (¬p397 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h972 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p397 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h973 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p399 G) → (¬p398 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h974 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p398 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h975 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p399 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p14 G) → (¬p233 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h990 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p14 G) → (p233 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h991 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p14 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h994 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p14 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1000 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p14 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1005 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p15 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1007 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p15 G) → (p246 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1008 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p15 G) → (p235 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1010 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p15 G) → (p248 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1020 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p16 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1021 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p16 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1023 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p16 G) → (p256 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1026 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p16 G) → (p258 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1034 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p17 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1035 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p17 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1036 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p17 G) → (¬p238 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1038 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p17 G) → (p266 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1041 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p17 G) → (p268 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1047 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p18 G) → (¬p232 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=5) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1050 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p18 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1055 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p18 G) → (p278 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1063 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p19 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1093 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p22 G) → (¬p246 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1094 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p22 G) → (p246 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1095 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p22 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1096 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p22 G) → (p246 G) → (¬p248 G) → (p245 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1097 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p22 G) → (p248 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1098 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p22 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1100 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p22 G) → (p250 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1101 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p22 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1104 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p22 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1109 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p23 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1110 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p23 G) → (¬p256 G) → (p245 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1111 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p23 G) → (p256 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1112 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p23 G) → (p247 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1113 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p23 G) → (p256 G) → (¬p258 G) → (p247 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1114 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p23 G) → (p258 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1115 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p23 G) → (p249 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1116 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p23 G) → (p258 G) → (¬p260 G) → (p249 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1117 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p23 G) → (p260 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1124 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p24 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1125 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p24 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1127 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p24 G) → (p266 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1130 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p24 G) → (p268 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1133 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p24 G) → (p270 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1138 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p25 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1139 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p25 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1140 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p25 G) → (¬p249 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1142 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p25 G) → (p276 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1145 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p25 G) → (p278 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1148 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p25 G) → (p280 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1151 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p26 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1152 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p26 G) → (¬p247 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1153 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p26 G) → (¬p249 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1154 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p26 G) → (¬p251 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1156 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p26 G) → (p286 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1159 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p26 G) → (p288 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1160 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p26 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1167 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p27 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1170 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p27 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1185 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p29 G) → (¬p256 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1186 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p256 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1187 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1188 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p29 G) → (p256 G) → (¬p258 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1189 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p258 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1190 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1191 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p29 G) → (p258 G) → (¬p260 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1192 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p260 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1193 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1194 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p29 G) → (p260 G) → (¬p262 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1195 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p262 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1196 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p29 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1201 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p30 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1202 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p30 G) → (¬p266 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1203 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p30 G) → (p266 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1204 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p30 G) → (p257 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1205 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p30 G) → (p266 G) → (¬p268 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1206 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p30 G) → (p268 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1207 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p30 G) → (p259 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1208 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p30 G) → (p268 G) → (¬p270 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1209 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p30 G) → (p270 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1216 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p31 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1217 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p31 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1219 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p31 G) → (p276 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1221 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p31 G) → (p276 G) → (¬p278 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1222 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p31 G) → (p278 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1225 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p31 G) → (p280 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1231 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p32 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1232 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p32 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1234 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p32 G) → (p286 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1236 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p32 G) → (p286 G) → (¬p288 G) → (p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1237 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p32 G) → (p288 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1240 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p32 G) → (p290 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1245 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p33 G) → (¬p259 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1246 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p33 G) → (¬p261 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1248 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p33 G) → (p296 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1251 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p33 G) → (p298 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1252 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p33 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1266 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p35 G) → (¬p266 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1267 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p266 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1268 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1269 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p35 G) → (p266 G) → (¬p268 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1270 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p268 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1271 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1272 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p35 G) → (p268 G) → (¬p270 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1273 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p270 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1274 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1275 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p35 G) → (p270 G) → (¬p272 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1277 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1280 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p35 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1283 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p36 G) → (¬p276 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1284 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (p276 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1285 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (p267 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1286 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p36 G) → (p276 G) → (¬p278 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1287 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (p278 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1288 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (p269 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1289 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p36 G) → (p278 G) → (¬p280 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1290 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (p280 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1291 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (p271 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1294 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p36 G) → (p273 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1298 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p37 G) → (¬p267 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1299 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p37 G) → (¬p286 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1300 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p37 G) → (p286 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1301 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p37 G) → (p269 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1302 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p37 G) → (p286 G) → (¬p288 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1303 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p37 G) → (p288 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1305 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p37 G) → (p288 G) → (¬p290 G) → (p271 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1306 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p37 G) → (p290 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1313 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p38 G) → (¬p269 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1315 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p38 G) → (p296 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1317 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p38 G) → (p296 G) → (¬p298 G) → (p271 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1318 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p38 G) → (p298 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1321 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p38 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1331 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p39 G) → (p306 G) → (¬p308 G) → (p273 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1336 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p40 G) → (¬p276 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1338 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p40 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1339 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p40 G) → (p276 G) → (¬p278 G) → (p275 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1340 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p40 G) → (p278 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1341 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p40 G) → (p277 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1342 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p40 G) → (p278 G) → (¬p280 G) → (p277 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1343 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p40 G) → (p280 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1344 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p40 G) → (p279 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1345 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p40 G) → (p280 G) → (¬p282 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1346 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p40 G) → (p282 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1349 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p40 G) → (p284 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1353 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p41 G) → (¬p286 G) → (p275 G) → (¬p277 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1354 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p41 G) → (p286 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1356 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p41 G) → (p286 G) → (¬p288 G) → (p277 G) → (¬p279 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1357 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p41 G) → (p288 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1358 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p41 G) → (p279 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1359 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p41 G) → (p288 G) → (¬p290 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1360 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p41 G) → (p290 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1361 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p41 G) → (p281 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1368 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p42 G) → (¬p277 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1370 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p42 G) → (p296 G) → (¬p279 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1372 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p42 G) → (p296 G) → (¬p298 G) → (p279 G) → (¬p281 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1373 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p42 G) → (p298 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1374 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p42 G) → (p281 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1375 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p42 G) → (p298 G) → (¬p300 G) → (p281 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1376 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p42 G) → (p300 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1387 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p43 G) → (p306 G) → (¬p308 G) → (p281 G) → (¬p283 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1390 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p43 G) → (p308 G) → (¬p310 G) → (p283 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1394 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p44 G) → (¬p286 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v2

theorem h1395 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p44 G) → (p286 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1397 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p44 G) → (p286 G) → (¬p288 G) → (p285 G) → (¬p287 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1398 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p44 G) → (p288 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1399 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p44 G) → (p287 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1400 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p44 G) → (p288 G) → (¬p290 G) → (p287 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1402 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p44 G) → (p289 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1403 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p44 G) → (p290 G) → (¬p292 G) → (p289 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1412 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p45 G) → (p296 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1414 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p45 G) → (p296 G) → (¬p298 G) → (p287 G) → (¬p289 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1415 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p45 G) → (p298 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1416 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p45 G) → (p289 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1417 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p45 G) → (p298 G) → (¬p300 G) → (p289 G) → (¬p291 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x09K17

