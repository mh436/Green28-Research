import Case03x07K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x07K17

theorem h404 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p126 G) → (¬p142 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h405 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p128 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h406 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p128 G) → (¬p144 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h407 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p132 G) → (¬p130 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h408 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p130 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h409 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p130 G) → (¬p146 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h410 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p134 G) → (¬p132 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h411 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p132 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h412 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p132 G) → (¬p148 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h413 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p136 G) → (¬p134 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h414 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p134 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h415 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p134 G) → (¬p150 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h416 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p138 G) → (¬p136 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h417 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p136 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h418 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p136 G) → (¬p152 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h419 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p140 G) → (¬p138 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h420 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p138 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h421 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p138 G) → (¬p154 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h422 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p142 G) → (¬p140 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h423 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p140 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h424 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p140 G) → (¬p156 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h425 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p144 G) → (¬p142 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h426 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p142 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h427 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p142 G) → (¬p158 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h429 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p144 G) → (¬p160 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h430 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p148 G) → (¬p146 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h431 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p146 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h432 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p146 G) → (¬p162 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h433 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p150 G) → (¬p148 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h434 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p148 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h435 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p148 G) → (¬p164 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h436 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p152 G) → (¬p150 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h437 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p150 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h438 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p150 G) → (¬p166 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h439 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p154 G) → (¬p152 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h440 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p152 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h441 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p152 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h442 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p156 G) → (¬p154 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h443 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p154 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h444 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p154 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h445 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p158 G) → (¬p156 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h446 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p156 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h447 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p156 G) → (¬p172 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h449 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p158 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h450 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p158 G) → (¬p174 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h452 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p160 G) → (¬p176 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h455 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p162 G) → (¬p178 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h458 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p164 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h461 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p166 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h464 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p168 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h465 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p172 G) → (¬p170 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h467 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p170 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h468 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p174 G) → (¬p172 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h470 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p172 G) → (¬p183 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h473 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p174 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h475 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p176 G) → (¬p185 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h492 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p186 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h494 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p187 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p188 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h498 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p189 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h505 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p193 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p194 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h509 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p195 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p197 G) → (¬p196 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h511 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p196 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h512 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p198 G) → (¬p197 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h513 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p197 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h514 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p199 G) → (¬p198 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h515 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p198 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p200 G) → (¬p199 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h517 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p199 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h518 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p201 G) → (¬p200 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h519 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p200 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p201 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h522 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p202 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h523 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p204 G) → (¬p203 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h524 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p203 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h525 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p205 G) → (¬p204 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h526 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p204 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p206 G) → (¬p205 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h528 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p205 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h529 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p207 G) → (¬p206 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h530 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p206 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h531 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p208 G) → (¬p207 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h532 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p207 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h533 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p209 G) → (¬p208 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h534 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p208 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h535 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p209 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h537 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p210 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h538 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p212 G) → (¬p211 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h539 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p211 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p213 G) → (¬p212 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h541 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p212 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p214 G) → (¬p213 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h543 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p213 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h544 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p215 G) → (¬p214 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h545 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p214 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p216 G) → (¬p215 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h547 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p215 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h548 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p217 G) → (¬p216 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h549 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p216 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p217 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h552 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p218 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p219 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h556 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p220 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p221 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p222 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h562 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p223 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h563 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p225 G) → (¬p224 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h564 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p224 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h565 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p225 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p77 G) → (¬p76 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h590 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p76 G) → (¬p77 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h593 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p79 G) → (¬p80 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h596 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p82 G) → (¬p83 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h598 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p86 G) → (¬p85 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h599 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p85 G) → (¬p86 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h602 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p88 G) → (¬p89 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h605 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p91 G) → (¬p92 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h608 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p11 G) → (p94 G) → (¬p95 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h613 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (¬p76 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h615 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p99 G) → (¬p79 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h616 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p79 G) → (¬p99 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h618 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p101 G) → (¬p82 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h619 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p82 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h621 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p103 G) → (¬p85 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h622 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p85 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h624 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p105 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h625 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p88 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h627 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p107 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h628 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p91 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h630 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p109 G) → (¬p94 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h631 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p94 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h633 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p12 G) → (p111 G) → (¬p96 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h638 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (¬p79 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h640 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (p115 G) → (¬p82 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h641 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (p82 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h643 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (p117 G) → (¬p85 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h646 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (p119 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h649 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (p121 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h652 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (p123 G) → (¬p94 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h655 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p13 G) → (p125 G) → (¬p96 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h660 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (¬p76 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h661 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (¬p79 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h662 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (¬p82 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h664 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (p131 G) → (¬p85 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h667 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (p133 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h670 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (p135 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h673 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (p137 G) → (¬p94 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h676 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p14 G) → (p139 G) → (¬p96 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h683 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (¬p79 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h684 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (¬p82 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h685 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (¬p85 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h687 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (p147 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h690 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (p149 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h693 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (p151 G) → (¬p94 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h696 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (p153 G) → (¬p96 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h699 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (p155 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h700 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (p157 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h701 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p15 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h723 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p17 G) → (¬p99 G) → (¬p98 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h724 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p99 G) → (¬p98 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h725 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p98 G) → (¬p99 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h727 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p101 G) → (¬p100 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h728 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p100 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h730 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p103 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h731 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p102 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h733 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p105 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h734 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p104 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h736 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p107 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h737 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p106 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h738 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p17 G) → (p107 G) → (¬p109 G) → (p106 G) → (¬p108 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h739 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p109 G) → (¬p108 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h740 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p108 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h741 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p17 G) → (p109 G) → (¬p111 G) → (p108 G) → (¬p110 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h743 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p17 G) → (p110 G) → (¬p111 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h748 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h749 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p18 G) → (¬p115 G) → (p98 G) → (¬p100 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h750 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p115 G) → (¬p100 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h751 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p100 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h753 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p117 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h754 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p102 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h756 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p119 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h757 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p104 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h759 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p121 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h760 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p106 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h762 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p123 G) → (¬p108 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h763 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p108 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h765 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p125 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h766 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p110 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h768 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p18 G) → (p127 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h772 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h773 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (¬p100 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h774 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p19 G) → (¬p131 G) → (p100 G) → (¬p102 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h775 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (p131 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h778 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (p133 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h781 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (p135 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h784 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (p137 G) → (¬p108 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h785 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (p108 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h787 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (p139 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h790 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p19 G) → (p141 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h796 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (¬p100 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h797 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (¬p102 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h799 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (p147 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h802 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (p149 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h805 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (p151 G) → (¬p108 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h808 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (p153 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h811 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (p155 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h814 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (p157 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h815 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p20 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h830 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p21 G) → (p167 G) → (¬p169 G) → (p110 G) → (¬p112 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h838 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p22 G) → (¬p115 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h839 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p115 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h840 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p114 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h841 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p22 G) → (p115 G) → (¬p117 G) → (p114 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h842 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p117 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h843 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p116 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h844 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p22 G) → (p117 G) → (¬p119 G) → (p116 G) → (¬p118 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h845 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p119 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h846 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p118 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h847 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p22 G) → (p119 G) → (¬p121 G) → (p118 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h848 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p121 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h849 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p120 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h850 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p22 G) → (p121 G) → (¬p123 G) → (p120 G) → (¬p122 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h851 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p123 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h852 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p122 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h853 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p22 G) → (p123 G) → (¬p125 G) → (p122 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h855 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p124 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h856 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p22 G) → (p125 G) → (¬p127 G) → (p124 G) → (¬p126 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h858 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p126 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h861 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p22 G) → (p128 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h863 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h864 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p23 G) → (¬p131 G) → (p114 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h865 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p131 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h866 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p116 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h867 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p23 G) → (p131 G) → (¬p133 G) → (p116 G) → (¬p118 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h868 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p133 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h869 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p118 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h870 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p23 G) → (p133 G) → (¬p135 G) → (p118 G) → (¬p120 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h871 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p135 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case03x07K17

