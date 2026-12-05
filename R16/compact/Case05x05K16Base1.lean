import Case05x05K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K16

theorem h331 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p143 G) → (¬p156 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h332 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p143 G) → (¬p157 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h333 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p145 G) → (¬p158 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h334 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p145 G) → (¬p159 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h335 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p149 G) → (¬p147 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h336 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p147 G) → (¬p160 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h337 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p147 G) → (¬p161 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h338 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p151 G) → (¬p149 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h339 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p149 G) → (¬p162 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h340 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p149 G) → (¬p163 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h341 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p153 G) → (¬p151 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h342 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p151 G) → (¬p164 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h343 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p151 G) → (¬p165 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h344 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p155 G) → (¬p153 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h345 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p153 G) → (¬p166 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h346 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p153 G) → (¬p167 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h347 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p157 G) → (¬p155 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h348 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p155 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h349 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p155 G) → (¬p169 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h350 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p159 G) → (¬p157 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h351 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p157 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h352 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p157 G) → (¬p171 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h353 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p159 G) → (¬p172 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h354 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p159 G) → (¬p173 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h355 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p163 G) → (¬p161 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h356 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p161 G) → (¬p174 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h357 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p165 G) → (¬p163 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h358 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p163 G) → (¬p175 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h359 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p167 G) → (¬p165 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h360 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p165 G) → (¬p176 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h361 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p169 G) → (¬p167 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h362 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p167 G) → (¬p177 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h363 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p171 G) → (¬p169 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h364 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p169 G) → (¬p178 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h365 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p173 G) → (¬p171 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h366 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p171 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h367 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p173 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h369 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p113 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h370 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p113 G) → (¬p132 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h371 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p119 G) → (¬p116 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h372 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p116 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h373 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p116 G) → (¬p134 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h374 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p122 G) → (¬p119 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h375 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p119 G) → (¬p183 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h376 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p119 G) → (¬p136 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h377 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p125 G) → (¬p122 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h378 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p122 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h379 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p122 G) → (¬p138 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h381 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p125 G) → (¬p185 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h382 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p125 G) → (¬p140 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h384 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p128 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h385 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p128 G) → (¬p142 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h386 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p130 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h388 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p134 G) → (¬p132 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h389 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p132 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h390 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p132 G) → (¬p146 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h391 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p136 G) → (¬p134 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h392 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p134 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h393 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p134 G) → (¬p148 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h394 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p138 G) → (¬p136 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h395 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p136 G) → (¬p190 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h396 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p136 G) → (¬p150 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h397 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p140 G) → (¬p138 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h398 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p138 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h399 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p138 G) → (¬p152 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h400 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p142 G) → (¬p140 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h401 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p140 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h402 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p140 G) → (¬p154 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h403 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p144 G) → (¬p142 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h404 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p142 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h405 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p142 G) → (¬p156 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h406 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p144 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h407 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p144 G) → (¬p158 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h408 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p148 G) → (¬p146 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h409 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p146 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h410 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p146 G) → (¬p160 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h411 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p150 G) → (¬p148 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h412 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p148 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h413 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p148 G) → (¬p162 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h414 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p152 G) → (¬p150 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h415 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p150 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h416 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p150 G) → (¬p164 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h417 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p154 G) → (¬p152 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h418 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p152 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h419 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p152 G) → (¬p166 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h420 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p156 G) → (¬p154 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h421 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p154 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h422 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p154 G) → (¬p168 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h423 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p158 G) → (¬p156 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h424 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p156 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h425 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p156 G) → (¬p170 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h426 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p158 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h427 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p158 G) → (¬p172 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h428 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p162 G) → (¬p160 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h429 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p160 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h430 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p160 G) → (¬p174 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h431 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p164 G) → (¬p162 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h432 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p162 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h433 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p162 G) → (¬p175 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h434 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p166 G) → (¬p164 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h435 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p164 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h436 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p164 G) → (¬p176 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h437 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p168 G) → (¬p166 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h438 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p166 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h439 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p166 G) → (¬p177 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h440 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p170 G) → (¬p168 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h441 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p168 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h442 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p168 G) → (¬p178 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h443 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p172 G) → (¬p170 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h444 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p170 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h445 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p170 G) → (¬p179 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h446 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p172 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h447 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p172 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h449 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p174 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h450 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p176 G) → (¬p175 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h451 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p175 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h452 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p177 G) → (¬p176 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h453 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p176 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h454 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p178 G) → (¬p177 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h455 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p177 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h456 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p179 G) → (¬p178 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h457 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p178 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h458 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p180 G) → (¬p179 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h459 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p179 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h460 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p180 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h462 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p181 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h463 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p181 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h464 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p183 G) → (¬p182 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h465 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p182 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h466 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p182 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h467 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p184 G) → (¬p183 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h468 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p183 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h469 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p183 G) → (¬p190 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h470 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p185 G) → (¬p184 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h471 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p184 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h472 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p184 G) → (¬p191 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p185 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h475 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p185 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h477 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p186 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h478 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p186 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h479 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p187 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h480 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p187 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h481 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p189 G) → (¬p188 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h482 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p188 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h483 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p188 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h484 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p190 G) → (¬p189 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h485 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p189 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h486 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p189 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p191 G) → (¬p190 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h488 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p190 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h489 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p190 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h490 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p192 G) → (¬p191 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h491 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p191 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h492 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p191 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h493 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p193 G) → (¬p192 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h494 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p192 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h495 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p192 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h496 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p194 G) → (¬p193 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h497 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p193 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h498 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p193 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h499 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p194 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h500 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p194 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h501 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p196 G) → (¬p195 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h502 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p195 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h503 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p195 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h504 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p197 G) → (¬p196 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h505 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p196 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p196 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p198 G) → (¬p197 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h508 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p197 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h509 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p197 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p199 G) → (¬p198 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h511 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p198 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h512 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p198 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p200 G) → (¬p199 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h514 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p199 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h515 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p199 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p201 G) → (¬p200 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h517 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p200 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h518 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p200 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h519 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p201 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=2) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p201 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=2) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h521 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p203 G) → (¬p202 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h522 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p202 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h524 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p204 G) → (¬p203 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h525 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p203 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h526 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p203 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p205 G) → (¬p204 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h528 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p204 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h529 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p204 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h530 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p206 G) → (¬p205 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h531 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p205 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h532 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p205 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h533 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p207 G) → (¬p206 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h534 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p206 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h535 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p206 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p208 G) → (¬p207 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h537 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p207 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h538 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p207 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h539 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p208 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=3) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p208 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=3) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h542 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p209 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h543 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p211 G) → (¬p210 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h544 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p210 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p211 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p213 G) → (¬p212 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h548 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p212 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p213 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h552 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p214 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p215 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=13) (G.strict (i:=2) (j:=4) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p217 G) → (¬p216 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h555 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p216 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h556 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p216 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h557 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p218 G) → (¬p217 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h558 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p217 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h559 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p217 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p219 G) → (¬p218 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h561 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p218 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h562 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p218 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h563 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p220 G) → (¬p219 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h564 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p219 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h565 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p219 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p221 G) → (¬p220 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h567 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p220 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h568 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p220 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p221 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p221 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h572 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p222 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=0) (k:=4) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h573 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p222 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=3) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h574 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p224 G) → (¬p223 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h575 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p223 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h576 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p223 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p225 G) → (¬p224 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h578 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p224 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h579 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p224 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p226 G) → (¬p225 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h581 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p225 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h582 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p225 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=3) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p227 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h584 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p226 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=3) (j:=1) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case05x05K16

