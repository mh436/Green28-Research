import Case05x09K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x09K17

theorem h1038 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p413 G) → (¬p421 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1040 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p415 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1041 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p415 G) → (¬p423 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1042 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p417 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1043 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p417 G) → (¬p425 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1045 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p419 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1046 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p419 G) → (¬p427 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1048 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p421 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1049 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p421 G) → (¬p429 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1051 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p423 G) → (¬p469 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1052 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p423 G) → (¬p431 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1053 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p425 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1054 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p425 G) → (¬p433 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1056 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p427 G) → (¬p471 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1057 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p427 G) → (¬p435 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1058 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p431 G) → (¬p429 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1059 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p429 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1060 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p429 G) → (¬p437 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1061 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p433 G) → (¬p431 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h1062 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p431 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1063 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p431 G) → (¬p439 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1064 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p433 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1065 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p433 G) → (¬p441 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1067 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p435 G) → (¬p475 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1070 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p437 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1071 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p437 G) → (¬p444 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1073 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p439 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1074 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p439 G) → (¬p445 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1075 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p441 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1076 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p441 G) → (¬p446 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1078 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p443 G) → (¬p479 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1082 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p445 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1083 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p446 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=8) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1084 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p448 G) → (¬p447 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h1085 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p447 G) → (¬p483 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1086 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p447 G) → (¬p451 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1088 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p448 G) → (¬p484 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1089 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p448 G) → (¬p452 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1091 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p449 G) → (¬p485 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1092 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p449 G) → (¬p453 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1094 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p450 G) → (¬p454 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1095 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p452 G) → (¬p451 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h1096 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p451 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1097 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p451 G) → (¬p455 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1099 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p452 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1100 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p452 G) → (¬p456 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1102 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p453 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1103 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p453 G) → (¬p457 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1104 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p454 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1105 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p454 G) → (¬p458 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1107 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p455 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1108 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p455 G) → (¬p459 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1110 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p456 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1111 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p456 G) → (¬p460 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1113 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p457 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1114 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p457 G) → (¬p461 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1115 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p458 G) → (¬p494 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1116 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p458 G) → (¬p462 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1118 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p459 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1119 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p459 G) → (¬p463 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1120 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p461 G) → (¬p460 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1121 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p460 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1122 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p460 G) → (¬p464 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1124 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p461 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1125 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p461 G) → (¬p465 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1127 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p462 G) → (¬p466 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1128 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p464 G) → (¬p463 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1129 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p463 G) → (¬p499 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1130 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p463 G) → (¬p467 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1132 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p464 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1133 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p464 G) → (¬p468 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1135 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p465 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1136 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p465 G) → (¬p469 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1137 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p466 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1138 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p466 G) → (¬p470 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1140 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p467 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1142 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p469 G) → (¬p468 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1143 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p468 G) → (¬p504 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1144 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p468 G) → (¬p472 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1146 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p469 G) → (¬p505 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1147 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p469 G) → (¬p473 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1148 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p470 G) → (¬p506 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1149 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p470 G) → (¬p474 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1151 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p471 G) → (¬p507 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1154 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p472 G) → (¬p508 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1155 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p472 G) → (¬p476 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1157 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p473 G) → (¬p509 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1158 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p473 G) → (¬p477 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1159 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p474 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1160 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p474 G) → (¬p478 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1162 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p475 G) → (¬p511 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1165 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p476 G) → (¬p512 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1166 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p476 G) → (¬p480 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1168 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p477 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1169 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p477 G) → (¬p481 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1170 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p478 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1171 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p478 G) → (¬p482 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=7) (k:=2) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1173 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p479 G) → (¬p515 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=8) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1178 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p482 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=8) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1180 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p483 G) → (¬p519 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1181 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p483 G) → (¬p487 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1183 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p484 G) → (¬p520 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1184 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p484 G) → (¬p488 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1186 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p485 G) → (¬p521 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1187 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p485 G) → (¬p489 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1189 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p486 G) → (¬p490 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1191 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p487 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1192 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p487 G) → (¬p491 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1194 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p488 G) → (¬p524 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1195 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p488 G) → (¬p492 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1197 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p489 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1198 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p489 G) → (¬p493 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1199 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p490 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1200 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p490 G) → (¬p494 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1202 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p491 G) → (¬p527 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1203 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p491 G) → (¬p495 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1205 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p492 G) → (¬p528 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1206 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p492 G) → (¬p496 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1208 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p493 G) → (¬p529 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1209 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p493 G) → (¬p497 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1210 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p494 G) → (¬p530 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1211 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p494 G) → (¬p498 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1214 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p495 G) → (¬p499 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1216 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p496 G) → (¬p532 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1217 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p496 G) → (¬p500 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1218 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p498 G) → (¬p497 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1219 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p497 G) → (¬p533 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1220 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p497 G) → (¬p501 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1221 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p498 G) → (¬p534 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1222 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p498 G) → (¬p502 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1225 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p499 G) → (¬p503 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1227 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p500 G) → (¬p536 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1228 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p500 G) → (¬p504 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1230 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p501 G) → (¬p537 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1231 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p501 G) → (¬p505 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1232 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p502 G) → (¬p538 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1233 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p502 G) → (¬p506 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1238 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p504 G) → (¬p540 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1239 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p504 G) → (¬p508 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1241 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p505 G) → (¬p541 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1242 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p505 G) → (¬p509 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1243 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p506 G) → (¬p542 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1244 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p506 G) → (¬p510 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1249 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p508 G) → (¬p544 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1250 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p508 G) → (¬p512 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1251 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p510 G) → (¬p509 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h1253 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p509 G) → (¬p513 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1254 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p510 G) → (¬p546 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1255 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p510 G) → (¬p514 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=6) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1263 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p513 G) → (¬p549 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=3) (j:=7) (k:=4) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1265 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p514 G) → (¬p550 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=7) (k:=4) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1266 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p514 G) → (¬p518 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=3) (j:=7) (k:=3) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h1274 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p520 G) → (¬p519 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h1275 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p519 G) → (¬p523 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1276 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p521 G) → (¬p520 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1277 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p520 G) → (¬p524 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1278 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p522 G) → (¬p521 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h1279 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p521 G) → (¬p525 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1280 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p522 G) → (¬p526 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=0) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h1281 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p524 G) → (¬p523 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h1282 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p523 G) → (¬p527 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1284 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p524 G) → (¬p528 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1286 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p525 G) → (¬p529 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1287 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p526 G) → (¬p530 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=1) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h1289 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p527 G) → (¬p531 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1290 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p529 G) → (¬p528 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h1291 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p528 G) → (¬p532 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1292 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p530 G) → (¬p529 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h1293 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p529 G) → (¬p533 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1294 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p530 G) → (¬p534 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=2) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h1296 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p531 G) → (¬p535 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1298 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p532 G) → (¬p536 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1300 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p533 G) → (¬p537 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1301 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p534 G) → (¬p538 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=3) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h1303 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p535 G) → (¬p539 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1307 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p537 G) → (¬p541 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1308 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p538 G) → (¬p542 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=4) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h1312 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p540 G) → (¬p544 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1314 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p541 G) → (¬p545 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1315 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p542 G) → (¬p546 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=5) (k:=4) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h1321 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p545 G) → (¬p549 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=4) (j:=6) (k:=4) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1322 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p546 G) → (¬p550 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=4) (j:=6) (k:=4) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h1333 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p15 G) → (¬p378 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h1334 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p15 G) → (p378 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0 v1 v2

theorem h1335 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p15 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h1338 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p15 G) → (p380 G) → (¬p381 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1341 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p15 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1346 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p16 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1348 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p16 G) → (p388 G) → (¬p380 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1358 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p17 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1359 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p17 G) → (¬p380 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1361 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p17 G) → (p396 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1369 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p18 G) → (¬p377 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1370 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p18 G) → (¬p380 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1371 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p18 G) → (¬p383 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1373 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p18 G) → (p404 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1381 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p19 G) → (¬p383 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1382 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p19 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1384 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p19 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 v1 (level_hi (i:=1) (j:=0) (n:=6) G cap (by decide) (by decide) (by decide))

theorem h1418 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p23 G) → (¬p388 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1420 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p23 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1421 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p23 G) → (p388 G) → (¬p390 G) → (p387 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1423 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p23 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1426 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p23 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1431 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p24 G) → (¬p387 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1432 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p24 G) → (¬p396 G) → (p387 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1444 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p25 G) → (¬p389 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1455 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p26 G) → (¬p389 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1456 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p26 G) → (¬p391 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1466 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p27 G) → (¬p391 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1467 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p27 G) → (¬p393 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1492 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p30 G) → (¬p396 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1494 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p30 G) → (p395 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1495 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p30 G) → (p396 G) → (¬p398 G) → (p395 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1498 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p30 G) → (p398 G) → (¬p400 G) → (p397 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1506 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p31 G) → (¬p404 G) → (p395 G) → (¬p397 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1507 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p31 G) → (p404 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1509 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p31 G) → (p404 G) → (¬p406 G) → (p397 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1510 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p31 G) → (p406 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1518 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p32 G) → (¬p397 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1520 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p32 G) → (p412 G) → (¬p399 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1522 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p32 G) → (p412 G) → (¬p414 G) → (p399 G) → (¬p401 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1543 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p34 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=2) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1556 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p36 G) → (¬p404 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1557 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p36 G) → (p404 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1558 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p36 G) → (p403 G) → (¬p404 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1559 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p36 G) → (p404 G) → (¬p406 G) → (p403 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1561 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p36 G) → (p405 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1562 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p36 G) → (p406 G) → (¬p408 G) → (p405 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1569 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p37 G) → (¬p403 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1570 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p37 G) → (¬p412 G) → (p403 G) → (¬p405 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1571 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p37 G) → (p412 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1572 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p37 G) → (p405 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1573 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p37 G) → (p412 G) → (¬p414 G) → (p405 G) → (¬p407 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1574 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p37 G) → (p414 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1575 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p37 G) → (p407 G) → (¬p414 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1582 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p38 G) → (¬p405 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1584 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p38 G) → (p420 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1586 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (¬p38 G) → (p420 G) → (¬p422 G) → (p407 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1587 {s : Nat} (G : Grid 5 9 s) (cap : s≤17) :
    (p38 G) → (p422 G) → (¬p409 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

end Green28R16.Case05x09K17

