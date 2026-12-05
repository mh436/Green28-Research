import Case03x08K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x08K16

theorem h396 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p122 G) → (¬p134 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h397 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p124 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h398 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p124 G) → (¬p136 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h399 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p128 G) → (¬p126 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h400 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p126 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h401 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p126 G) → (¬p138 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h402 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p130 G) → (¬p128 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h403 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p128 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h404 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p128 G) → (¬p140 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h405 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p132 G) → (¬p130 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h406 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p130 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h407 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p130 G) → (¬p142 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h408 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p134 G) → (¬p132 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h409 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p132 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h410 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p132 G) → (¬p144 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h412 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p134 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h413 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p134 G) → (¬p146 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h414 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p136 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h415 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p136 G) → (¬p148 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h416 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p140 G) → (¬p138 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h417 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p138 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h418 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p138 G) → (¬p150 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h419 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p142 G) → (¬p140 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h420 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p140 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h421 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p140 G) → (¬p152 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h422 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p144 G) → (¬p142 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h423 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p142 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h424 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p142 G) → (¬p154 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h425 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p146 G) → (¬p144 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h426 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p144 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h427 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p144 G) → (¬p156 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h429 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p146 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h430 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p146 G) → (¬p158 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h431 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p148 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h432 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p148 G) → (¬p160 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h433 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p152 G) → (¬p150 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h434 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p150 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h435 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p150 G) → (¬p162 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h436 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p154 G) → (¬p152 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h437 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p152 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h438 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p152 G) → (¬p164 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h439 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p156 G) → (¬p154 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h440 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p154 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h441 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p154 G) → (¬p166 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h442 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p158 G) → (¬p156 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h443 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p156 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h444 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p156 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h446 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p158 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h447 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p158 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h449 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p160 G) → (¬p172 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h450 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p164 G) → (¬p162 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h452 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p162 G) → (¬p174 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h453 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p166 G) → (¬p164 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h455 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p164 G) → (¬p176 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h456 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p168 G) → (¬p166 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h457 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p166 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h458 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p166 G) → (¬p178 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h459 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p170 G) → (¬p168 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h460 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p168 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h461 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p168 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h463 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p170 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h464 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p170 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h466 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p172 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h469 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p174 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h472 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p176 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h475 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p178 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h478 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p180 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h481 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p182 G) → (¬p190 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h483 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p184 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p192 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h497 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p194 G) → (¬p193 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h498 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p193 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h500 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p194 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p195 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h504 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p196 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h505 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p197 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p199 G) → (¬p198 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h507 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p198 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h508 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p200 G) → (¬p199 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h509 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p199 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p201 G) → (¬p200 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h511 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p200 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h512 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p202 G) → (¬p201 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h513 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p201 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h514 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p203 G) → (¬p202 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h515 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p202 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p203 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h518 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p204 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h519 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p206 G) → (¬p205 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h520 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p205 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h521 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p207 G) → (¬p206 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h522 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p206 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h523 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p208 G) → (¬p207 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h524 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p207 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h525 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p209 G) → (¬p208 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h526 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p208 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p209 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h528 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p211 G) → (¬p210 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h529 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p210 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h530 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p212 G) → (¬p211 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h531 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p211 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h532 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p213 G) → (¬p212 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h533 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p212 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h534 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p214 G) → (¬p213 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h535 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p213 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p215 G) → (¬p214 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h537 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p214 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h538 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p215 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p216 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p217 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h543 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p219 G) → (¬p218 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h544 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p218 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h545 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p220 G) → (¬p219 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h546 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p219 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p221 G) → (¬p220 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h548 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p220 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h549 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p221 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h551 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p222 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p223 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h555 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p224 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h556 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p226 G) → (¬p225 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h557 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p225 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p227 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h559 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p226 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p227 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p232 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h569 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p233 G) → (¬p232 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h577 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p12 G) → (¬p99 G) → (¬p98 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h579 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p12 G) → (p98 G) → (¬p99 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h582 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p12 G) → (p101 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h585 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p12 G) → (p104 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h588 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p12 G) → (p107 G) → (¬p108 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h591 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p12 G) → (p110 G) → (¬p111 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h596 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h598 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (p115 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h599 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (p101 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h601 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (p117 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h602 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (p104 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h604 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (p119 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h605 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (p107 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h607 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p13 G) → (p121 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h614 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p14 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h615 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p14 G) → (¬p101 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h617 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p14 G) → (p127 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h618 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p14 G) → (p104 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h620 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p14 G) → (p129 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h621 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p14 G) → (p107 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h623 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p14 G) → (p131 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h631 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p15 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h632 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p15 G) → (¬p101 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h633 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p15 G) → (¬p104 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h635 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p15 G) → (p139 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h638 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p15 G) → (p141 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h641 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p15 G) → (p143 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h648 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p16 G) → (¬p101 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h649 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p16 G) → (¬p104 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h650 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p16 G) → (¬p107 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h652 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p16 G) → (p151 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h655 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p16 G) → (p153 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h658 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p16 G) → (p155 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h659 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p16 G) → (p157 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h663 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p17 G) → (¬p101 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h664 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p17 G) → (¬p104 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h665 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p17 G) → (¬p107 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h666 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p17 G) → (¬p110 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h668 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p17 G) → (p163 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h671 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p17 G) → (p165 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h689 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p19 G) → (¬p115 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h690 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p115 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h691 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p114 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h692 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p19 G) → (p115 G) → (¬p117 G) → (p114 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h693 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p117 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h694 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p116 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h695 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p19 G) → (p117 G) → (¬p119 G) → (p116 G) → (¬p118 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h696 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p119 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h697 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p118 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h699 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p121 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h700 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p120 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h702 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p123 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h703 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p19 G) → (p122 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h708 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h709 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p20 G) → (¬p127 G) → (p114 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h710 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p127 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h711 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p116 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h713 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p129 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h714 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p118 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h715 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p20 G) → (p129 G) → (¬p131 G) → (p118 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h716 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p131 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h717 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p120 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h719 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p133 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h720 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p122 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h722 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p20 G) → (p135 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h726 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p21 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h727 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p21 G) → (¬p116 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h728 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p21 G) → (¬p139 G) → (p116 G) → (¬p118 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h729 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p21 G) → (p139 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h731 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p21 G) → (p139 G) → (¬p141 G) → (p118 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h732 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p21 G) → (p141 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h734 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p21 G) → (p141 G) → (¬p143 G) → (p120 G) → (¬p122 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h735 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p21 G) → (p143 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h736 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p21 G) → (p122 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h738 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p21 G) → (p145 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h743 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h744 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (¬p116 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h745 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (¬p118 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h746 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p22 G) → (¬p151 G) → (p118 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h747 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (p151 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h748 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (p120 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h750 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (p153 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h753 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (p155 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h756 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p22 G) → (p157 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h759 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h760 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (¬p116 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h761 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (¬p118 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h762 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (¬p120 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h763 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p23 G) → (¬p163 G) → (p120 G) → (¬p122 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h764 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (p163 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h766 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p23 G) → (p163 G) → (¬p165 G) → (p122 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h767 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (p165 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h770 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (p167 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h771 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p23 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h779 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p24 G) → (¬p175 G) → (p122 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h788 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p25 G) → (¬p127 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h789 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p127 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h790 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p126 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h791 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p25 G) → (p127 G) → (¬p129 G) → (p126 G) → (¬p128 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h792 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p129 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h793 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p128 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h794 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p25 G) → (p129 G) → (¬p131 G) → (p128 G) → (¬p130 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h795 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p131 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h796 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p130 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h797 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p25 G) → (p131 G) → (¬p133 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h798 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p133 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h799 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p132 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h800 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p25 G) → (p133 G) → (¬p135 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h802 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p25 G) → (p134 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h807 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h808 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (¬p26 G) → (¬p139 G) → (p126 G) → (¬p128 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h809 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p139 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h810 {s : Nat} (G : Grid 3 8 s) (cap : s≤16) :
    (p26 G) → (p128 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

end Green28R16.Case03x08K16

