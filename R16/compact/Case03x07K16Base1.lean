import Case03x07K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x07K16

theorem h378 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p125 G) → (¬p123 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h379 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p123 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h380 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p123 G) → (¬p137 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h381 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p127 G) → (¬p125 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h382 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p125 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h383 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p125 G) → (¬p139 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h384 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p129 G) → (¬p127 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h385 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p127 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h386 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p127 G) → (¬p141 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h387 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p131 G) → (¬p129 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h388 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p129 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h389 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p129 G) → (¬p143 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h391 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p131 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h392 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p131 G) → (¬p145 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h393 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p135 G) → (¬p133 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h394 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p133 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h395 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p133 G) → (¬p147 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h396 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p135 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h397 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p135 G) → (¬p149 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h398 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p139 G) → (¬p137 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h400 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p137 G) → (¬p151 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h402 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p139 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h403 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p139 G) → (¬p153 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h405 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p141 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h406 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p141 G) → (¬p155 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h408 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p143 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h409 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p143 G) → (¬p157 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h411 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p145 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h412 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p145 G) → (¬p159 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h413 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p149 G) → (¬p147 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h414 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p147 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h415 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p147 G) → (¬p161 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h416 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p149 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h417 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p149 G) → (¬p163 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h420 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p151 G) → (¬p165 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h423 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p153 G) → (¬p166 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h426 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p155 G) → (¬p167 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h428 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p157 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h429 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p157 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h432 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p159 G) → (¬p169 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h435 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p161 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h437 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p163 G) → (¬p171 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=1) (j:=5) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h452 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p172 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h453 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p174 G) → (¬p173 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h454 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p173 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h455 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p175 G) → (¬p174 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h456 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p174 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h458 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p175 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h462 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p177 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h463 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p178 G) → (¬p185 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h464 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p180 G) → (¬p179 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h465 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p179 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h466 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p181 G) → (¬p180 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h467 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p180 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h468 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p182 G) → (¬p181 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h469 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p181 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h470 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p183 G) → (¬p182 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h471 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p182 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h472 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p184 G) → (¬p183 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h473 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p183 G) → (¬p190 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p185 G) → (¬p184 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h475 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p184 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h476 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p185 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h478 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p186 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h479 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p188 G) → (¬p187 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h480 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p187 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h481 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p189 G) → (¬p188 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h482 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p188 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h483 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p190 G) → (¬p189 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h484 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p189 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h485 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p191 G) → (¬p190 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h486 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p190 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p192 G) → (¬p191 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h488 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p191 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h489 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p192 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h492 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p195 G) → (¬p194 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h493 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p194 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h494 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p196 G) → (¬p195 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h495 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p195 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p197 G) → (¬p196 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h497 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p196 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h498 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p198 G) → (¬p197 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h499 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p197 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h500 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p199 G) → (¬p198 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h501 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p198 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p199 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p201 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p203 G) → (¬p202 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h508 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p202 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p203 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h512 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p204 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p206 G) → (¬p205 G) → False :=
  fun v0 v1 => level_nest (n:=12) v0 v1

theorem h514 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p205 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h515 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p206 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=4) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h535 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p11 G) → (¬p77 G) → (¬p76 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=1) (k:=1) (l:=0) (n:=1) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=1) (n:=1) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=0) (n:=1) G (by decide) (by decide) (by decide)) v2

theorem h537 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p11 G) → (p76 G) → (¬p77 G) → False :=
  fun v0 v1 v2 => equal_level (n:=2) G v0.symm v1 v2

theorem h540 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p11 G) → (p79 G) → (¬p80 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h543 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p11 G) → (p82 G) → (¬p83 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h546 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p11 G) → (p85 G) → (¬p86 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h549 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p11 G) → (p88 G) → (¬p89 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h552 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p11 G) → (p91 G) → (¬p92 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h557 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (¬p76 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h559 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p96 G) → (¬p79 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h560 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p79 G) → (¬p96 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h562 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p98 G) → (¬p82 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h563 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p82 G) → (¬p98 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h565 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p100 G) → (¬p85 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h566 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p85 G) → (¬p100 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h568 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p102 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h569 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p88 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h571 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p104 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h572 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p91 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h574 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p12 G) → (p106 G) → (¬p93 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h579 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (¬p79 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h581 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (p110 G) → (¬p82 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h582 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (p82 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h584 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (p112 G) → (¬p85 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h587 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (p114 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h588 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (p88 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h590 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (p116 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h593 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p13 G) → (p118 G) → (¬p93 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h599 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p14 G) → (¬p79 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h600 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p14 G) → (¬p82 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h601 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p14 G) → (¬p124 G) → (p82 G) → (¬p85 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h602 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p14 G) → (p124 G) → (¬p85 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h605 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p14 G) → (p126 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h608 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p14 G) → (p128 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h611 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p14 G) → (p130 G) → (¬p93 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h618 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (¬p79 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h619 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (¬p82 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h620 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (¬p85 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h622 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (p138 G) → (¬p88 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h625 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (p140 G) → (¬p91 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h628 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (p142 G) → (¬p93 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h631 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (p144 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h632 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p15 G) → (p146 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h653 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p96 G) → (¬p95 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h654 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p95 G) → (¬p96 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h655 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p17 G) → (p96 G) → (¬p98 G) → (p95 G) → (¬p97 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h656 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p98 G) → (¬p97 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h657 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p97 G) → (¬p98 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h659 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p100 G) → (¬p99 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h660 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p99 G) → (¬p100 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h661 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p17 G) → (p100 G) → (¬p102 G) → (p99 G) → (¬p101 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h662 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p102 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h663 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p101 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h666 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p103 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h669 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p17 G) → (p105 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h674 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (¬p95 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h675 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p18 G) → (¬p110 G) → (p95 G) → (¬p97 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h676 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p110 G) → (¬p97 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h677 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p97 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h679 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p112 G) → (¬p99 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h680 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p99 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h681 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p18 G) → (p112 G) → (¬p114 G) → (p99 G) → (¬p101 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h682 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p114 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h683 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p101 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h685 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p116 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h686 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p103 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h688 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p118 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h689 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p105 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h691 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p18 G) → (p120 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h695 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (¬p95 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h696 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (¬p97 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h697 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p19 G) → (¬p124 G) → (p97 G) → (¬p99 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h698 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p124 G) → (¬p99 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h699 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p99 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h701 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p126 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h702 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p101 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h704 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p128 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h705 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p103 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h707 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p130 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h708 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p105 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h710 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p132 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h713 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p19 G) → (p134 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h715 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (¬p95 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h716 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (¬p97 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h717 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (¬p99 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h718 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p20 G) → (¬p138 G) → (p99 G) → (¬p101 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h719 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (p138 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h722 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (p140 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h725 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (p142 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h728 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (p144 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h731 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p20 G) → (p146 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h744 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p21 G) → (p154 G) → (¬p156 G) → (p105 G) → (¬p107 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h752 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p22 G) → (¬p110 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h753 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p110 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h754 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p109 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h755 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p22 G) → (p110 G) → (¬p112 G) → (p109 G) → (¬p111 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h756 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p112 G) → (¬p111 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h757 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p111 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h758 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p22 G) → (p112 G) → (¬p114 G) → (p111 G) → (¬p113 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h759 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p114 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h760 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p113 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h761 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p22 G) → (p114 G) → (¬p116 G) → (p113 G) → (¬p115 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h762 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p116 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h763 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p115 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h764 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p22 G) → (p116 G) → (¬p118 G) → (p115 G) → (¬p117 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h766 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p117 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h767 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p22 G) → (p118 G) → (¬p120 G) → (p117 G) → (¬p119 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h769 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p22 G) → (p119 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h774 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (¬p109 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h775 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p23 G) → (¬p124 G) → (p109 G) → (¬p111 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h776 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p124 G) → (¬p111 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h777 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p111 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h778 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p23 G) → (p124 G) → (¬p126 G) → (p111 G) → (¬p113 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h779 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p126 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h780 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p113 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h781 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p23 G) → (p126 G) → (¬p128 G) → (p113 G) → (¬p115 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h782 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p128 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h783 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p115 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h784 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p23 G) → (p128 G) → (¬p130 G) → (p115 G) → (¬p117 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h785 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p130 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h786 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p117 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h787 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p23 G) → (p130 G) → (¬p132 G) → (p117 G) → (¬p119 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h788 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p132 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h789 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p119 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h791 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p134 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h792 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p23 G) → (p121 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h795 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (¬p109 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h796 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (¬p111 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h798 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p138 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h799 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p113 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h801 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p140 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h802 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p115 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h804 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p142 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h805 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p117 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h807 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p144 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h808 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p119 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h809 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p24 G) → (p144 G) → (¬p146 G) → (p119 G) → (¬p121 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h810 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p146 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h811 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p121 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h813 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p24 G) → (p148 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h824 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p25 G) → (p154 G) → (¬p156 G) → (p117 G) → (¬p119 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h827 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p25 G) → (p156 G) → (¬p158 G) → (p119 G) → (¬p121 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h830 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p25 G) → (p158 G) → (¬p160 G) → (p121 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h836 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p123 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h837 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p26 G) → (p124 G) → (¬p126 G) → (p123 G) → (¬p125 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h838 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p126 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h839 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p125 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

end Green28R16.Case03x07K16

