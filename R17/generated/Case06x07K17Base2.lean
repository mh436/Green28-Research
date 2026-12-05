import Case06x07K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x07K17

theorem h1016 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p423 G) → (¬p428 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1018 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p424 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1020 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p426 G) → (¬p425 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1021 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p425 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1022 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p425 G) → (¬p430 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1023 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p427 G) → (¬p426 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1024 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p426 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1025 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p426 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1026 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p428 G) → (¬p427 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1027 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p427 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1028 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p427 G) → (¬p432 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1029 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p428 G) → (¬p463 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1030 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p428 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1032 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p429 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1034 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p430 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1036 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p431 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1037 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p433 G) → (¬p432 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1038 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p432 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1039 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p433 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1040 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p435 G) → (¬p434 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h1041 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p434 G) → (¬p469 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1042 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p434 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1043 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p436 G) → (¬p435 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1044 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p435 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1045 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p435 G) → (¬p440 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1046 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p437 G) → (¬p436 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1047 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p436 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1048 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p436 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1049 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p438 G) → (¬p437 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1050 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p437 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1051 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p437 G) → (¬p442 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1052 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p438 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1053 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p438 G) → (¬p443 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1054 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p440 G) → (¬p439 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1055 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p439 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p439 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1057 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p441 G) → (¬p440 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1058 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p440 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1059 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p440 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1060 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p442 G) → (¬p441 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1061 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p441 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1062 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p441 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1063 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p443 G) → (¬p442 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1064 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p442 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1065 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p442 G) → (¬p447 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1066 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p443 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1067 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p443 G) → (¬p448 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1068 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p445 G) → (¬p444 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1069 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p444 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1070 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p444 G) → (¬p449 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1071 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p446 G) → (¬p445 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1072 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p445 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1073 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p445 G) → (¬p450 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1074 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p447 G) → (¬p446 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1075 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p446 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1076 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p446 G) → (¬p451 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1078 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p447 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1079 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p447 G) → (¬p452 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1080 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p448 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1081 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p448 G) → (¬p453 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1082 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p450 G) → (¬p449 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1083 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p449 G) → (¬p484 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1084 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p449 G) → (¬p454 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1085 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p451 G) → (¬p450 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1086 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p450 G) → (¬p485 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1087 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p450 G) → (¬p455 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1088 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p452 G) → (¬p451 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1089 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p451 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1090 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p451 G) → (¬p456 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1091 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p453 G) → (¬p452 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1092 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p452 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1093 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p452 G) → (¬p457 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1094 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p453 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1095 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p453 G) → (¬p458 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1097 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p454 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1098 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p454 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1099 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p456 G) → (¬p455 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1100 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p455 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1101 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p455 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1102 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p457 G) → (¬p456 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1103 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p456 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1104 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p456 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1105 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p458 G) → (¬p457 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1106 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p457 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1107 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p457 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1108 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p458 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1109 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p458 G) → (¬p463 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1111 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p459 G) → (¬p494 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1112 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p459 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1114 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p460 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1115 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p460 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1116 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p462 G) → (¬p461 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1117 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p461 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1118 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p461 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1119 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p463 G) → (¬p462 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1120 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p462 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1121 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p462 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1122 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p463 G) → (¬p498 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1123 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p463 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1125 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p464 G) → (¬p499 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1127 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p465 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1129 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p466 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1131 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p467 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1132 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p468 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1133 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p470 G) → (¬p469 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1134 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p469 G) → (¬p504 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1135 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p469 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1136 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p471 G) → (¬p470 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1137 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p470 G) → (¬p505 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1138 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p470 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1139 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p472 G) → (¬p471 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1140 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p471 G) → (¬p506 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1141 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p471 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1142 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p473 G) → (¬p472 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1143 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p472 G) → (¬p507 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1144 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p472 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1145 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p473 G) → (¬p508 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=5) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1146 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p473 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1147 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p475 G) → (¬p474 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1148 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p474 G) → (¬p509 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1149 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p474 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1150 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p476 G) → (¬p475 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1151 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p475 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1152 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p475 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1153 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p477 G) → (¬p476 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1154 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p476 G) → (¬p511 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1155 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p476 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1156 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p478 G) → (¬p477 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1157 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p477 G) → (¬p512 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1158 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p477 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1159 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p478 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1160 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p478 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1161 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p480 G) → (¬p479 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1162 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p479 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1163 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p479 G) → (¬p484 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1164 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p481 G) → (¬p480 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1165 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p480 G) → (¬p515 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1166 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p480 G) → (¬p485 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1167 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p482 G) → (¬p481 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1168 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p481 G) → (¬p516 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1169 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p481 G) → (¬p486 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1170 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p483 G) → (¬p482 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1171 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p482 G) → (¬p517 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1172 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p482 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1173 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p483 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1174 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p483 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1176 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p484 G) → (¬p519 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1177 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p484 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1178 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p486 G) → (¬p485 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1179 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p485 G) → (¬p520 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1180 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p485 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1182 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p486 G) → (¬p521 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1183 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p486 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1184 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p488 G) → (¬p487 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1185 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p487 G) → (¬p522 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1186 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p487 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1187 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p488 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1188 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p488 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1190 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p489 G) → (¬p524 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1191 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p489 G) → (¬p494 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1193 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p490 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1194 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p490 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1196 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p491 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1197 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p491 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1199 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p492 G) → (¬p527 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1200 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p492 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1201 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p493 G) → (¬p528 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1202 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p493 G) → (¬p498 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1205 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p494 G) → (¬p499 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1208 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p495 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1210 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p496 G) → (¬p531 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1211 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p496 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1212 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p498 G) → (¬p497 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h1213 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p497 G) → (¬p532 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=5) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1214 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p497 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1215 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p498 G) → (¬p533 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=5) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1216 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p498 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1226 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p505 G) → (¬p504 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1227 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p504 G) → (¬p509 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1228 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p506 G) → (¬p505 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1229 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p505 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1230 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p507 G) → (¬p506 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1231 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p506 G) → (¬p511 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1232 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p508 G) → (¬p507 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1233 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p507 G) → (¬p512 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1234 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p508 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=0) (k:=5) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1235 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p510 G) → (¬p509 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1236 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p509 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1237 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p511 G) → (¬p510 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1238 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p510 G) → (¬p515 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1239 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p512 G) → (¬p511 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1240 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p511 G) → (¬p516 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1241 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p513 G) → (¬p512 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1242 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p512 G) → (¬p517 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1243 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p513 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=1) (k:=5) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1245 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p514 G) → (¬p519 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1246 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p516 G) → (¬p515 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1247 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p515 G) → (¬p520 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1248 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p517 G) → (¬p516 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1249 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p516 G) → (¬p521 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1250 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p518 G) → (¬p517 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h1251 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p517 G) → (¬p522 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1252 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p518 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=2) (k:=5) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1254 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p519 G) → (¬p524 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1256 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p520 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1258 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p521 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1259 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p523 G) → (¬p522 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1260 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p522 G) → (¬p527 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1261 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p523 G) → (¬p528 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=3) (k:=5) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1267 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p526 G) → (¬p531 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1269 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p527 G) → (¬p532 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1270 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p528 G) → (¬p533 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=5) (j:=4) (k:=5) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1284 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p14 G) → (¬p332 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1285 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p14 G) → (p332 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1286 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p14 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1289 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p14 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1292 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p14 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1300 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p15 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1301 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p15 G) → (¬p345 G) → (p331 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1302 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p15 G) → (p345 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1315 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p16 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1316 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p16 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1317 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p16 G) → (¬p355 G) → (p334 G) → (¬p337 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1318 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p16 G) → (p355 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1329 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p17 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1330 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p17 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1331 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p17 G) → (¬p337 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1332 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p17 G) → (¬p365 G) → (p337 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1336 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p17 G) → (p367 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1342 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p18 G) → (¬p331 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=5) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1343 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p18 G) → (¬p334 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1344 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p18 G) → (¬p337 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1345 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p18 G) → (¬p340 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1347 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p18 G) → (p375 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1350 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p18 G) → (p377 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 v1 (level_hi (i:=1) (j:=0) (n:=7) G cap (by decide) (by decide) (by decide))

theorem h1351 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p18 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1365 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p20 G) → (¬p345 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1366 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p20 G) → (p345 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1367 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (p20 G) → (p344 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1368 {s : Nat} (G : Grid 6 7 s) (cap : s≤17) :
    (¬p20 G) → (p345 G) → (¬p347 G) → (p344 G) → (¬p346 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case06x07K17

