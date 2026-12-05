import Case05x07K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h943 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p377 G) → (¬p376 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h944 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p376 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h945 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p376 G) → (¬p382 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h946 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p378 G) → (¬p377 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h947 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p377 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h948 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p377 G) → (¬p383 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h949 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p378 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h950 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p378 G) → (¬p384 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h953 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p379 G) → (¬p385 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h954 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p381 G) → (¬p380 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h955 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p380 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h956 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p380 G) → (¬p386 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h957 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p382 G) → (¬p381 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h958 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p381 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h959 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p381 G) → (¬p387 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h960 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p383 G) → (¬p382 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h961 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p382 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h962 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p382 G) → (¬p388 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h963 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p384 G) → (¬p383 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h964 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p383 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h965 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p383 G) → (¬p389 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h966 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p384 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h967 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p384 G) → (¬p390 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h976 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p390 G) → (¬p389 G) → False :=
  fun v0 v1 => level_nest (n:=14) v0 v1

theorem h979 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p392 G) → (¬p391 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h980 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p391 G) → (¬p397 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h981 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p393 G) → (¬p392 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h982 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p392 G) → (¬p398 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h983 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p394 G) → (¬p393 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h984 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p393 G) → (¬p399 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h985 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p395 G) → (¬p394 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h986 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p394 G) → (¬p400 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h987 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p396 G) → (¬p395 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h988 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p395 G) → (¬p401 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h989 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p396 G) → (¬p402 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h991 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p397 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h992 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p399 G) → (¬p398 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h993 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p398 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h994 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p400 G) → (¬p399 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h995 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p399 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h996 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p401 G) → (¬p400 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h997 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p400 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h998 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p402 G) → (¬p401 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h999 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p401 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1000 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p402 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1002 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p403 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1003 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p405 G) → (¬p404 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1004 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p404 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1005 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p406 G) → (¬p405 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1006 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p405 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1007 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p407 G) → (¬p406 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1008 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p406 G) → (¬p412 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1009 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p408 G) → (¬p407 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1010 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p407 G) → (¬p413 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1011 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p408 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1013 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p409 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1014 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p411 G) → (¬p410 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1015 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p410 G) → (¬p416 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1016 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p412 G) → (¬p411 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1017 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p411 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1018 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p413 G) → (¬p412 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1019 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p412 G) → (¬p418 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1020 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p414 G) → (¬p413 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1021 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p413 G) → (¬p419 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1022 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p414 G) → (¬p420 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1025 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p417 G) → (¬p416 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1026 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p416 G) → (¬p422 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1027 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p418 G) → (¬p417 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1028 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p417 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1029 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p419 G) → (¬p418 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1030 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p418 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1031 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p420 G) → (¬p419 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1032 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p419 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1033 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p420 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1040 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p425 G) → (¬p424 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1050 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p13 G) → (¬p226 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1051 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p226 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1052 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1053 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p13 G) → (p226 G) → (¬p229 G) → (p225 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1054 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p229 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1055 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1056 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p13 G) → (p229 G) → (¬p232 G) → (p228 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1057 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p232 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1058 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1060 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p235 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1061 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1064 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p13 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1069 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1070 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p14 G) → (¬p242 G) → (p225 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1071 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (p242 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1072 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (p228 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1074 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (p244 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1075 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (p231 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1077 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (p246 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1078 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (p234 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1080 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p14 G) → (p248 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1087 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p15 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1088 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p15 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1089 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p15 G) → (¬p254 G) → (p228 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1090 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p15 G) → (p254 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1093 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p15 G) → (p256 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1094 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p15 G) → (p234 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1096 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p15 G) → (p258 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1104 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1105 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1106 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1107 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p16 G) → (¬p266 G) → (p231 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1108 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (p266 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1109 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (p234 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1111 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (p268 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1114 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (p270 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1117 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p16 G) → (p272 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1120 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=5) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1121 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1122 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (¬p231 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1123 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1124 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p17 G) → (¬p278 G) → (p234 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1125 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (p278 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1128 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (p280 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1131 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (p282 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1132 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p17 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1149 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p19 G) → (¬p242 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1150 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p242 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1152 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p19 G) → (p242 G) → (¬p244 G) → (p241 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1153 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p244 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1154 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1155 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p19 G) → (p244 G) → (¬p246 G) → (p243 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1156 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p246 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1157 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1159 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p248 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1160 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1162 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p250 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1163 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1165 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p19 G) → (p252 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1168 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1169 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p20 G) → (¬p254 G) → (p241 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1170 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (p254 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1171 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (p243 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1172 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p20 G) → (p254 G) → (¬p256 G) → (p243 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1173 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (p256 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1174 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (p245 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1175 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p20 G) → (p256 G) → (¬p258 G) → (p245 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1176 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (p258 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1177 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (p247 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1180 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p20 G) → (p249 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1186 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1187 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1188 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p21 G) → (¬p266 G) → (p243 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1189 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p266 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1190 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p245 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1191 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p21 G) → (p266 G) → (¬p268 G) → (p245 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1192 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p268 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1193 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p247 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1194 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p21 G) → (p268 G) → (¬p270 G) → (p247 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1195 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p270 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1196 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p249 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1198 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p272 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1199 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p21 G) → (p251 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1203 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1204 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1205 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (¬p245 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1206 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p22 G) → (¬p278 G) → (p245 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1207 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (p278 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1209 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p22 G) → (p278 G) → (¬p280 G) → (p247 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1210 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (p280 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1211 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (p249 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1213 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (p282 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1214 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (p251 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1216 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p22 G) → (p284 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1223 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p23 G) → (¬p290 G) → (p247 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1234 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p24 G) → (¬p254 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1235 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p254 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1236 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1237 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p24 G) → (p254 G) → (¬p256 G) → (p253 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1238 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p256 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1239 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1240 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p24 G) → (p256 G) → (¬p258 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1241 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p258 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1242 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1243 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p24 G) → (p258 G) → (¬p260 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1244 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p260 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1245 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1246 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p24 G) → (p260 G) → (¬p262 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1248 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1250 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p24 G) → (p264 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1253 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1254 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p25 G) → (¬p266 G) → (p253 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1255 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p266 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1256 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p255 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1257 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p25 G) → (p266 G) → (¬p268 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1258 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p268 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1259 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p257 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1260 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p25 G) → (p268 G) → (¬p270 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1261 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p270 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1262 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p259 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1263 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p25 G) → (p270 G) → (¬p272 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1264 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p272 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1265 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p25 G) → (p261 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1266 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p25 G) → (p272 G) → (¬p274 G) → (p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1271 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (¬p253 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1272 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1273 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p26 G) → (¬p278 G) → (p255 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1274 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p278 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1275 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p257 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1276 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p26 G) → (p278 G) → (¬p280 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1277 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p280 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1278 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p259 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1279 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p26 G) → (p280 G) → (¬p282 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1280 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p282 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1281 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p261 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p26 G) → (p282 G) → (¬p284 G) → (p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1283 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p284 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1284 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p263 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1286 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p26 G) → (p286 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1291 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p27 G) → (¬p290 G) → (p257 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1294 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p27 G) → (p290 G) → (¬p292 G) → (p259 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1297 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p27 G) → (p292 G) → (¬p294 G) → (p261 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1300 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p27 G) → (p294 G) → (¬p296 G) → (p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1304 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p28 G) → (¬p266 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1305 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p266 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1306 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1307 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p28 G) → (p266 G) → (¬p268 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1308 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p268 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1309 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1310 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p28 G) → (p268 G) → (¬p270 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1311 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p270 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1312 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1313 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p28 G) → (p270 G) → (¬p272 G) → (p269 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1314 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p272 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1315 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1316 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p28 G) → (p272 G) → (¬p274 G) → (p271 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1318 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1321 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p28 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1323 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1324 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p29 G) → (¬p278 G) → (p265 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1325 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p278 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1326 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p267 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1327 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p29 G) → (p278 G) → (¬p280 G) → (p267 G) → (¬p269 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1328 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p29 G) → (p280 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case05x07K17

