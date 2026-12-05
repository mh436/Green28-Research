import Case03x09K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x09K17

theorem h432 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p214 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h434 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p216 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h436 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p218 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h438 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p220 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h439 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p222 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=0) (j:=8) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h441 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p123 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h442 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p123 G) → (¬p139 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h443 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p129 G) → (¬p126 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h444 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p126 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h445 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p126 G) → (¬p141 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h447 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p129 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h448 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p129 G) → (¬p143 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h450 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p132 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h451 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p132 G) → (¬p145 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h452 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p137 G) → (¬p135 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h453 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p135 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h454 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p135 G) → (¬p147 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h456 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p137 G) → (¬p149 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h458 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p139 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h459 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p139 G) → (¬p151 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h460 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p143 G) → (¬p141 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h461 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p141 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h462 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p141 G) → (¬p153 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h463 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p145 G) → (¬p143 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h464 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p143 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h465 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p143 G) → (¬p155 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h467 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p145 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h468 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p145 G) → (¬p157 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h469 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p149 G) → (¬p147 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h470 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p147 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h471 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p147 G) → (¬p159 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h472 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p149 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h473 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p149 G) → (¬p161 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p153 G) → (¬p151 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h476 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p151 G) → (¬p163 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h477 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p155 G) → (¬p153 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h478 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p153 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h479 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p153 G) → (¬p165 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h480 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p157 G) → (¬p155 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h481 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p155 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h482 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p155 G) → (¬p167 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h483 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p159 G) → (¬p157 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h484 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p157 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h485 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p157 G) → (¬p169 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h486 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p161 G) → (¬p159 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h487 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p159 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h488 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p159 G) → (¬p171 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h489 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p161 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h490 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p161 G) → (¬p173 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h493 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p163 G) → (¬p175 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h494 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p167 G) → (¬p165 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h495 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p165 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p165 G) → (¬p177 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h497 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p169 G) → (¬p167 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h498 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p167 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h499 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p167 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h500 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p171 G) → (¬p169 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h501 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p169 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p169 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h503 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p173 G) → (¬p171 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h504 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p171 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h505 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p171 G) → (¬p183 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p173 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p173 G) → (¬p185 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p175 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h511 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p179 G) → (¬p177 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h512 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p177 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p177 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h514 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p181 G) → (¬p179 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h515 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p179 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p179 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h517 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p183 G) → (¬p181 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h518 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p181 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h519 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p181 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p185 G) → (¬p183 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h521 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p183 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h522 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p183 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h523 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p185 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h524 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p185 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p187 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h528 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p191 G) → (¬p189 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h530 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p189 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h531 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p193 G) → (¬p191 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h532 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p191 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h533 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p191 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h534 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p195 G) → (¬p193 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h535 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p193 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p193 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h537 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p197 G) → (¬p195 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h538 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p195 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h539 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p195 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p197 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h541 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p197 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h544 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p199 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p201 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h548 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p205 G) → (¬p203 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h550 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p203 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h551 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p207 G) → (¬p205 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h552 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p205 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p205 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p209 G) → (¬p207 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h556 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p207 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p209 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h564 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p213 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p215 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p217 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h573 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p219 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h575 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p221 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=7) (k:=1) (l:=8) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=7) (j:=8) (by decide) (by decide)) _)) v0 v1

theorem h578 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p225 G) → (¬p224 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h588 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p229 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p231 G) → (¬p230 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h590 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p230 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p231 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p232 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p234 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h596 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p233 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p234 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p235 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p237 G) → (¬p236 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h601 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p236 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p238 G) → (¬p237 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h603 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p237 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p239 G) → (¬p238 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h605 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p238 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p240 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h607 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p239 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p240 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p241 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p243 G) → (¬p242 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h612 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p242 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p244 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h614 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p243 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p245 G) → (¬p244 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h616 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p244 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p246 G) → (¬p245 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h618 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p245 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h619 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p246 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p247 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p248 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p250 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h625 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p249 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p251 G) → (¬p250 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h627 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p250 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p252 G) → (¬p251 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h629 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p251 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h630 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p252 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h632 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p253 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p255 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h634 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p254 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h635 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h636 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p255 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p257 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h638 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p256 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p258 G) → (¬p257 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h640 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p257 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p258 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p259 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p260 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p262 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h647 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p261 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p263 G) → (¬p262 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h649 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p262 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p264 G) → (¬p263 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h651 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p263 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h652 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p264 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h656 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p266 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h658 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p267 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p269 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h660 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p268 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h661 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p270 G) → (¬p269 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h662 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p269 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p270 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=6) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p276 G) → (¬p275 G) → False :=
  fun v0 v1 => level_nest (n:=14) v0 v1

theorem h680 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p13 G) → (¬p124 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h682 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p13 G) → (p123 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h685 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p13 G) → (p126 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h687 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p13 G) → (p130 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h688 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p13 G) → (p129 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h691 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p13 G) → (p132 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h694 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p13 G) → (p135 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h697 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p13 G) → (p137 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h699 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p14 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h700 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p14 G) → (¬p140 G) → (p123 G) → (¬p126 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h701 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p14 G) → (p140 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h702 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p14 G) → (p126 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h704 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p14 G) → (p142 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h705 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p14 G) → (p129 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h707 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p14 G) → (p144 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h710 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p14 G) → (p146 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h717 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p15 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h718 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p15 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h720 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p15 G) → (p152 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h723 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p15 G) → (p154 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h726 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p15 G) → (p156 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h735 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p16 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h736 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p16 G) → (¬p129 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h738 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p16 G) → (p164 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h741 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p16 G) → (p166 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h747 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p16 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h751 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p17 G) → (¬p126 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h752 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p17 G) → (¬p129 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h753 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p17 G) → (¬p132 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h755 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p17 G) → (p176 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h758 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p17 G) → (p178 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h769 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p18 G) → (¬p135 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h771 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p18 G) → (p188 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h783 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p19 G) → (¬p135 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h784 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p19 G) → (¬p137 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h805 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p21 G) → (¬p140 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h807 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p139 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h808 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p21 G) → (p140 G) → (¬p142 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h809 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p142 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h810 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p141 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h812 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p144 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h813 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p143 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h815 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p146 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h816 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p145 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h818 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p21 G) → (p148 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h824 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (¬p139 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h825 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p22 G) → (¬p152 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h826 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (p152 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h827 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (p141 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h829 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (p154 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h830 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (p143 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h832 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (p156 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h833 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (p145 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h835 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p22 G) → (p158 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h842 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p23 G) → (¬p139 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h843 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p23 G) → (¬p141 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h844 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (¬p23 G) → (¬p164 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h845 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p23 G) → (p164 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h846 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p23 G) → (p143 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h848 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p23 G) → (p166 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h851 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p23 G) → (p168 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h854 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p23 G) → (p170 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h859 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p24 G) → (¬p139 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h860 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p24 G) → (¬p141 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h861 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p24 G) → (¬p143 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h863 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p24 G) → (p176 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h866 {s : Nat} (G : Grid 3 9 s) (cap : s≤17) :
    (p24 G) → (p178 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case03x09K17

