import Case06x06K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h988 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p398 G) → (¬p397 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h989 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p397 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h990 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p397 G) → (¬p403 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h991 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p399 G) → (¬p398 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h992 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p398 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h993 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p398 G) → (¬p404 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h994 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p399 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h995 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p399 G) → (¬p405 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h997 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p400 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h998 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p400 G) → (¬p406 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1000 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p401 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1001 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p401 G) → (¬p407 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1003 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p402 G) → (¬p438 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1004 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p402 G) → (¬p408 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1005 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p404 G) → (¬p403 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1006 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p403 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1007 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p403 G) → (¬p409 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1008 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p405 G) → (¬p404 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1009 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p404 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1010 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p404 G) → (¬p410 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1011 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p405 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1012 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p405 G) → (¬p411 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1014 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p406 G) → (¬p442 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1016 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p408 G) → (¬p407 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1017 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p407 G) → (¬p443 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1019 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p409 G) → (¬p408 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1020 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p408 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1021 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p408 G) → (¬p414 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1022 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p410 G) → (¬p409 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1023 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p409 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1024 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p409 G) → (¬p415 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1025 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p411 G) → (¬p410 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1026 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p410 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1027 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p410 G) → (¬p416 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1028 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p411 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1029 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p411 G) → (¬p417 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1041 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p419 G) → (¬p418 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1042 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p418 G) → (¬p424 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1043 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p420 G) → (¬p419 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1044 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p419 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1045 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p421 G) → (¬p420 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1046 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p420 G) → (¬p426 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1047 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p422 G) → (¬p421 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1048 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p421 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1049 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p423 G) → (¬p422 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1050 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p422 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1051 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p423 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1052 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p425 G) → (¬p424 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1053 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p424 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1054 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p426 G) → (¬p425 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1055 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p425 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p427 G) → (¬p426 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1057 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p426 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1058 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p428 G) → (¬p427 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1059 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p427 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1060 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p429 G) → (¬p428 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1061 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p428 G) → (¬p434 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1062 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p429 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1064 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p430 G) → (¬p436 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1066 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p431 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1067 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p433 G) → (¬p432 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1068 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p432 G) → (¬p438 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1069 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p434 G) → (¬p433 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1070 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p433 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1071 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p435 G) → (¬p434 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1072 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p434 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1073 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p435 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1075 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p436 G) → (¬p442 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1077 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p437 G) → (¬p443 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1078 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p439 G) → (¬p438 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1079 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p438 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1080 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p440 G) → (¬p439 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1081 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p439 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1082 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p441 G) → (¬p440 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1083 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p440 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1084 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p441 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1091 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p446 G) → (¬p445 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1093 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p447 G) → (¬p446 G) → False :=
  fun v0 v1 => level_nest (n:=14) v0 v1

theorem h1101 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p13 G) → (¬p241 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1102 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p241 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1103 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1105 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p244 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1106 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1108 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p247 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1109 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1111 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p250 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1112 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1114 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p253 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1115 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p13 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1120 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p14 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1121 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p14 G) → (¬p257 G) → (p240 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1122 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p14 G) → (p257 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1123 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p14 G) → (p243 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1125 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p14 G) → (p259 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1126 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p14 G) → (p246 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1128 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p14 G) → (p261 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1131 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p14 G) → (p263 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1138 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p15 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1139 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p15 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1140 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p15 G) → (¬p269 G) → (p243 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1141 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p15 G) → (p269 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1144 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p15 G) → (p271 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1147 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p15 G) → (p273 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1150 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p15 G) → (p275 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1155 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p16 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1156 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p16 G) → (¬p243 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1157 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p16 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1158 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p16 G) → (¬p281 G) → (p246 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1159 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p16 G) → (p281 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1162 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p16 G) → (p283 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1165 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p16 G) → (p285 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1168 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p16 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1186 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p18 G) → (¬p257 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1187 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p257 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1188 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1189 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p18 G) → (p257 G) → (¬p259 G) → (p256 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1190 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p259 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1192 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p18 G) → (p259 G) → (¬p261 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1193 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p261 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1197 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1200 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p18 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1201 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p18 G) → (p265 G) → (¬p267 G) → (p264 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1205 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1206 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p19 G) → (¬p269 G) → (p256 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1207 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p269 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1208 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p258 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1209 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p19 G) → (p269 G) → (¬p271 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1210 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p271 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1211 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p260 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1212 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p19 G) → (p271 G) → (¬p273 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1213 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p273 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1214 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p262 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1216 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p275 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1217 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p19 G) → (p264 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1223 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1224 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1225 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p20 G) → (¬p281 G) → (p258 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1226 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (p281 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1227 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (p260 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1228 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p20 G) → (p281 G) → (¬p283 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1229 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (p283 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1230 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (p262 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1231 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p20 G) → (p283 G) → (¬p285 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1232 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (p285 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1235 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (p287 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1238 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p20 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1243 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p21 G) → (¬p293 G) → (p260 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1246 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p21 G) → (p293 G) → (¬p295 G) → (p262 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1249 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p21 G) → (p295 G) → (¬p297 G) → (p264 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1256 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p22 G) → (¬p269 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1257 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p269 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1258 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p268 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1259 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p22 G) → (p269 G) → (¬p271 G) → (p268 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1260 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p271 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1261 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1262 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p22 G) → (p271 G) → (¬p273 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1263 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p273 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1264 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1265 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p22 G) → (p273 G) → (¬p275 G) → (p272 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1266 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p275 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1267 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p274 G) → (¬p275 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1269 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p277 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1270 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p22 G) → (p276 G) → (¬p277 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1275 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (¬p268 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1276 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p23 G) → (¬p281 G) → (p268 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1277 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p281 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1278 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p270 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1279 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p23 G) → (p281 G) → (¬p283 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1280 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p283 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1281 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p272 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p23 G) → (p283 G) → (¬p285 G) → (p272 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1283 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p285 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1284 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p274 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p23 G) → (p285 G) → (¬p287 G) → (p274 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1286 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p287 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1287 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p23 G) → (p276 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1288 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p23 G) → (p287 G) → (¬p289 G) → (p276 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1295 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p24 G) → (¬p293 G) → (p270 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1298 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p24 G) → (p293 G) → (¬p295 G) → (p272 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1301 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p24 G) → (p295 G) → (¬p297 G) → (p274 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1304 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p24 G) → (p297 G) → (¬p299 G) → (p276 G) → (¬p278 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1307 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p24 G) → (p299 G) → (¬p301 G) → (p278 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1310 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p25 G) → (¬p281 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1311 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p281 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1312 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p280 G) → (¬p281 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1313 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p25 G) → (p281 G) → (¬p283 G) → (p280 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1314 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p283 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1315 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p282 G) → (¬p283 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1316 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p25 G) → (p283 G) → (¬p285 G) → (p282 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1317 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p285 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1318 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p284 G) → (¬p285 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1319 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p25 G) → (p285 G) → (¬p287 G) → (p284 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1320 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p287 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1321 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p286 G) → (¬p287 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1322 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p25 G) → (p287 G) → (¬p289 G) → (p286 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1324 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p288 G) → (¬p289 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1325 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p25 G) → (p289 G) → (¬p291 G) → (p288 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1327 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p25 G) → (p290 G) → (¬p291 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1330 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p26 G) → (¬p293 G) → (p280 G) → (¬p282 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1333 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p26 G) → (p293 G) → (¬p295 G) → (p282 G) → (¬p284 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1336 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p26 G) → (p295 G) → (¬p297 G) → (p284 G) → (¬p286 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1339 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p26 G) → (p297 G) → (¬p299 G) → (p286 G) → (¬p288 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1342 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p26 G) → (p299 G) → (¬p301 G) → (p288 G) → (¬p290 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1345 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p26 G) → (p301 G) → (¬p303 G) → (p290 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1347 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p27 G) → (¬p293 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1350 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p27 G) → (p293 G) → (¬p295 G) → (p292 G) → (¬p294 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1353 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p27 G) → (p295 G) → (¬p297 G) → (p294 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1356 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p27 G) → (p297 G) → (¬p299 G) → (p296 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1359 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p27 G) → (p299 G) → (¬p301 G) → (p298 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p27 G) → (p301 G) → (¬p303 G) → (p300 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p27 G) → (p303 G) → (p302 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1366 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p28 G) → (¬p241 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1367 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p28 G) → (p241 G) → (¬p244 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1369 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p28 G) → (p310 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1372 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p28 G) → (p311 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1375 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p28 G) → (p312 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1378 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p28 G) → (p313 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1384 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p29 G) → (¬p257 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1385 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p257 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1386 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p310 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1387 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p29 G) → (p257 G) → (¬p259 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1388 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p259 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1389 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p311 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1390 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p29 G) → (p259 G) → (¬p261 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1391 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p261 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1392 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p312 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1393 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p29 G) → (p261 G) → (¬p263 G) → (p312 G) → (¬p313 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1394 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p263 G) → (¬p313 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1395 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p313 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1396 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p29 G) → (p263 G) → (¬p265 G) → (p313 G) → (¬p314 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1398 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p29 G) → (p314 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1403 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p30 G) → (¬p310 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1404 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p30 G) → (¬p269 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1405 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p30 G) → (p269 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1406 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p30 G) → (p311 G) → (¬p269 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1407 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p30 G) → (p269 G) → (¬p271 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1408 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p30 G) → (p271 G) → (¬p312 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1409 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p30 G) → (p312 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

end Green28R16.Case06x06K17

