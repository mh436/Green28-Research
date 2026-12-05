import Case03x08K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x08K17

theorem h414 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p123 G) → (¬p121 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h415 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p121 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h416 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p121 G) → (¬p135 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h417 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p125 G) → (¬p123 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h418 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p123 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h419 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p123 G) → (¬p137 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h420 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p127 G) → (¬p125 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h421 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p125 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h422 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p125 G) → (¬p139 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h424 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p127 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h425 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p127 G) → (¬p141 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h426 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p129 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h427 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p129 G) → (¬p143 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h428 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p133 G) → (¬p131 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h429 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p131 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h430 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p131 G) → (¬p145 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h431 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p135 G) → (¬p133 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h432 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p133 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h433 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p133 G) → (¬p147 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h434 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p137 G) → (¬p135 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h435 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p135 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h436 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p135 G) → (¬p149 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h437 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p139 G) → (¬p137 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h438 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p137 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h439 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p137 G) → (¬p151 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h440 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p141 G) → (¬p139 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h441 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p139 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h442 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p139 G) → (¬p153 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h444 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p141 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h445 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p141 G) → (¬p155 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h446 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p143 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h447 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p143 G) → (¬p157 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h448 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p147 G) → (¬p145 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h449 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p145 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h450 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p145 G) → (¬p159 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h451 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p149 G) → (¬p147 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h452 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p147 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h453 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p147 G) → (¬p161 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h454 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p151 G) → (¬p149 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h455 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p149 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h456 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p149 G) → (¬p163 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h457 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p153 G) → (¬p151 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h458 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p151 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h459 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p151 G) → (¬p165 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h460 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p155 G) → (¬p153 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h461 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p153 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h462 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p153 G) → (¬p167 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h463 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p157 G) → (¬p155 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h464 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p155 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h465 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p155 G) → (¬p169 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h466 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p157 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h467 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p157 G) → (¬p171 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h468 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p161 G) → (¬p159 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h470 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p159 G) → (¬p173 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h471 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p163 G) → (¬p161 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h472 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p161 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h473 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p161 G) → (¬p175 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p165 G) → (¬p163 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h475 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p163 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h476 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p163 G) → (¬p177 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h477 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p167 G) → (¬p165 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h478 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p165 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h479 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p165 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h480 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p169 G) → (¬p167 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h481 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p167 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h482 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p167 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h483 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p171 G) → (¬p169 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h484 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p169 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h485 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p169 G) → (¬p183 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h486 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p171 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p171 G) → (¬p185 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h490 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p173 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h491 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p177 G) → (¬p175 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h492 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p175 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h493 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p175 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h494 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p179 G) → (¬p177 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h496 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p177 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h497 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p181 G) → (¬p179 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h498 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p179 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h499 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p179 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h501 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p181 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p181 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h505 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p183 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p185 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p185 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p187 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p189 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h514 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p193 G) → (¬p191 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h516 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p191 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h519 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p193 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h522 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p195 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h525 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p197 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p199 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=1) (j:=6) (k:=1) (l:=7) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=6) (j:=7) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p208 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h544 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p209 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h545 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p211 G) → (¬p210 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h546 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p210 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p212 G) → (¬p211 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h548 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p211 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p212 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h552 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p213 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p214 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h555 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p215 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h556 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p217 G) → (¬p216 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h557 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p216 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p218 G) → (¬p217 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h559 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p217 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p219 G) → (¬p218 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h561 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p218 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h562 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p220 G) → (¬p219 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h563 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p219 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h564 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p221 G) → (¬p220 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h565 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p220 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p221 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h568 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p222 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p223 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p225 G) → (¬p224 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h572 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p224 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h573 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p226 G) → (¬p225 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h574 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p225 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h575 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p227 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h576 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p226 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p228 G) → (¬p227 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h578 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p227 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p228 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h581 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p229 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p230 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h584 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p232 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h585 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p231 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p233 G) → (¬p232 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h587 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p232 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p234 G) → (¬p233 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h589 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p233 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p235 G) → (¬p234 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h591 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p234 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p235 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p236 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h596 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p237 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p239 G) → (¬p238 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h598 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p238 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p240 G) → (¬p239 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h600 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p239 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h601 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p241 G) → (¬p240 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h602 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p240 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p242 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h604 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p241 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p242 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h607 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p243 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p244 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p245 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h613 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p246 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p248 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h615 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p247 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h616 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p249 G) → (¬p248 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h617 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p248 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p249 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=14) (G.strict (i:=2) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p255 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=13) v0 v1

theorem h629 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p256 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=14) v0 v1

theorem h640 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p12 G) → (p98 G) → (¬p99 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h643 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p12 G) → (p101 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h646 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p12 G) → (p104 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h649 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p12 G) → (p107 G) → (¬p108 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h652 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p12 G) → (p110 G) → (¬p111 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h660 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h662 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p118 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h663 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p101 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h665 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p120 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h666 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p104 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h668 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p122 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h669 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p107 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h671 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p124 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h672 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p110 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h674 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p13 G) → (p126 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h681 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h682 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (¬p101 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h684 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (p132 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h685 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (p104 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h687 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (p134 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h688 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (p107 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h690 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (p136 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h691 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (p110 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h693 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p14 G) → (p138 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h701 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (¬p98 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h702 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (¬p101 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h703 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (¬p104 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h705 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (p146 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h708 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (p148 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h711 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (p150 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h714 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (p152 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h717 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p15 G) → (p154 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h721 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p16 G) → (¬p101 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h723 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p16 G) → (¬p107 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h731 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p16 G) → (p164 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h741 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p17 G) → (¬p107 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h742 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p17 G) → (¬p110 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h750 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p17 G) → (p178 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h771 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p19 G) → (¬p118 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h772 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p118 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h773 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p117 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h774 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p19 G) → (p118 G) → (¬p120 G) → (p117 G) → (¬p119 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h775 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p120 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h776 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p119 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h778 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p122 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h779 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p121 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h781 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p124 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h782 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p123 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h784 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p126 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h785 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p125 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h786 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p19 G) → (p126 G) → (¬p128 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h788 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p19 G) → (p127 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h793 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (¬p117 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h794 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p20 G) → (¬p132 G) → (p117 G) → (¬p119 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h795 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p132 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h796 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p119 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h798 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p134 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h799 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p121 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h800 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p20 G) → (p134 G) → (¬p136 G) → (p121 G) → (¬p123 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h801 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p136 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h802 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p123 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h804 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p138 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h805 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p125 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h806 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p20 G) → (p138 G) → (¬p140 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h807 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p140 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h808 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p127 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h810 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p20 G) → (p142 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h814 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (¬p117 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h815 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (¬p119 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h817 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p146 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h818 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p121 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h820 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p148 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h821 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p123 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h823 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p150 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h825 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p21 G) → (p150 G) → (¬p152 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h826 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p152 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h829 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p154 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h832 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p21 G) → (p156 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h835 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p22 G) → (¬p119 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h836 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p22 G) → (¬p121 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h838 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p22 G) → (p160 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h841 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p22 G) → (p162 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case03x08K17

