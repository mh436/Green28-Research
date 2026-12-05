import Case05x08K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h898 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p373 G) → (¬p372 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h899 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p372 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h900 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p373 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h901 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p375 G) → (¬p374 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h902 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p374 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h903 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p374 G) → (¬p379 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h904 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p376 G) → (¬p375 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h905 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p375 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h906 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p375 G) → (¬p380 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h908 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p376 G) → (¬p416 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h909 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p376 G) → (¬p381 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h910 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p378 G) → (¬p377 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h911 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p377 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h912 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p377 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h913 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p378 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h914 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p378 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h915 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p380 G) → (¬p379 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h916 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p379 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h917 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p379 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h918 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p381 G) → (¬p380 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h919 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p380 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h920 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p380 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h921 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p382 G) → (¬p381 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h922 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p381 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h923 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p381 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h924 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p383 G) → (¬p382 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h925 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p382 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h926 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p382 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h927 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p383 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h928 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p383 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h929 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p385 G) → (¬p384 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h930 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p384 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h931 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p384 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h932 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p386 G) → (¬p385 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h933 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p385 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h934 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p385 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h935 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p387 G) → (¬p386 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h936 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p386 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h937 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p386 G) → (¬p391 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h939 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p387 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h940 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p387 G) → (¬p392 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h941 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p388 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h942 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p388 G) → (¬p393 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h943 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p390 G) → (¬p389 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h944 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p389 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h945 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p389 G) → (¬p394 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p391 G) → (¬p390 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h947 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p390 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p390 G) → (¬p395 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h949 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p392 G) → (¬p391 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h950 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p391 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h951 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p391 G) → (¬p396 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h952 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p393 G) → (¬p392 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h953 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p392 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p392 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h955 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p393 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h956 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p393 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h958 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p394 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p394 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h960 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p396 G) → (¬p395 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h961 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p395 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h962 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p395 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h963 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p397 G) → (¬p396 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h964 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p396 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h965 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p396 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h966 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p398 G) → (¬p397 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h967 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p397 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h968 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p397 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h969 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p398 G) → (¬p438 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h970 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p398 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h972 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p399 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h974 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p401 G) → (¬p400 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h975 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p400 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h976 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p400 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h977 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p402 G) → (¬p401 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h978 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p401 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h979 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p401 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h981 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p402 G) → (¬p442 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h982 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p402 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h983 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p403 G) → (¬p443 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h984 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p403 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h986 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p404 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p405 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h990 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p405 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h991 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p407 G) → (¬p406 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h992 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p406 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h993 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p406 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h994 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p408 G) → (¬p407 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h995 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p407 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h996 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p407 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h997 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p408 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h998 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p408 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1000 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p409 G) → (¬p449 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1002 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p410 G) → (¬p450 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1004 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p411 G) → (¬p451 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1005 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p413 G) → (¬p412 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1006 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p412 G) → (¬p452 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1007 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p413 G) → (¬p453 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1008 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p415 G) → (¬p414 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h1009 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p414 G) → (¬p454 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1010 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p414 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1011 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p416 G) → (¬p415 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1012 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p415 G) → (¬p455 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1013 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p415 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1015 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p416 G) → (¬p456 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1016 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p416 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1017 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p418 G) → (¬p417 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1018 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p417 G) → (¬p457 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1019 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p417 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1020 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p418 G) → (¬p458 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1021 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p418 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1022 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p420 G) → (¬p419 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1023 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p419 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1024 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p419 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1025 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p421 G) → (¬p420 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1026 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p420 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1027 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p420 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1028 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p422 G) → (¬p421 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1029 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p421 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1030 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p421 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1031 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p423 G) → (¬p422 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1032 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p422 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1033 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p422 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1034 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p423 G) → (¬p463 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1035 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p423 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1036 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p425 G) → (¬p424 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1037 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p424 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1038 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p424 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1039 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p426 G) → (¬p425 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1040 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p425 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1041 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p425 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1042 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p427 G) → (¬p426 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1043 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p426 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1044 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p426 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1046 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p427 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1047 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p427 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1048 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p428 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1049 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p428 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1052 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p429 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1053 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p431 G) → (¬p430 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1054 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p430 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1055 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p430 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p432 G) → (¬p431 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1057 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p431 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1058 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p431 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1059 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p433 G) → (¬p432 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1060 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p432 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1061 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p432 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1062 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p433 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1063 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p433 G) → (¬p438 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1066 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p434 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1067 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p436 G) → (¬p435 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1068 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p435 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1069 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p435 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1070 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p437 G) → (¬p436 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1071 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p436 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1072 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p436 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1073 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p438 G) → (¬p437 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1074 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p437 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1075 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p437 G) → (¬p442 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1076 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p438 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1077 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p438 G) → (¬p443 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1080 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p439 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1081 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p441 G) → (¬p440 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1082 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p440 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1083 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p440 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1084 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p442 G) → (¬p441 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1085 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p441 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1086 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p441 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1087 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p443 G) → (¬p442 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1088 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p442 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1089 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p442 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1090 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p443 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1091 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p443 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1097 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p445 G) → (¬p450 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1098 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p447 G) → (¬p446 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1099 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p446 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1100 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p446 G) → (¬p451 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1101 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p448 G) → (¬p447 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1102 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p447 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1103 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p447 G) → (¬p452 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1104 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p448 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1105 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p448 G) → (¬p453 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1115 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p455 G) → (¬p454 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1116 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p454 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1117 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p456 G) → (¬p455 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1118 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p455 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1119 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p457 G) → (¬p456 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1120 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p456 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1122 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p457 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1123 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p458 G) → (¬p463 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1124 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p460 G) → (¬p459 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1125 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p459 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1126 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p461 G) → (¬p460 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1127 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p460 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1128 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p462 G) → (¬p461 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1129 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p461 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1130 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p463 G) → (¬p462 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1131 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p462 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1132 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p463 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1134 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p464 G) → (¬p469 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1135 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p466 G) → (¬p465 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1136 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p465 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1137 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p467 G) → (¬p466 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1138 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p466 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1139 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p468 G) → (¬p467 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1140 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p467 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1141 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p468 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1143 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p469 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1145 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p470 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1146 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p472 G) → (¬p471 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1147 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p471 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1148 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p473 G) → (¬p472 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1149 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p472 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1150 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p473 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1152 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p474 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1154 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p475 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1155 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p477 G) → (¬p476 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1156 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p476 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1157 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p478 G) → (¬p477 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1158 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p477 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1159 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p478 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1164 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p482 G) → (¬p481 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1165 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p481 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1166 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p483 G) → (¬p482 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1167 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p482 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1168 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p483 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1175 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p488 G) → (¬p487 G) → False :=
  fun v0 v1 => level_nest (n:=14) v0 v1

theorem h1182 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p14 G) → (¬p297 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1183 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p14 G) → (p297 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1184 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p14 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1186 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p14 G) → (p300 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1187 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p14 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1190 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p14 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1198 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p15 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1199 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p15 G) → (¬p310 G) → (p296 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1200 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p15 G) → (p310 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1203 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p15 G) → (p312 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1213 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p16 G) → (¬p296 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1214 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p16 G) → (¬p299 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

end Green28R16.Case05x08K17

