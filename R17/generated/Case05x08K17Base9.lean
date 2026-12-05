import Case05x08K17Base8

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x08K17

theorem h4143 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p220 G) → (p401 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4144 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p220 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4145 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p220 G) → (p403 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4146 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p221 G) → (¬p419 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4149 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p221 G) → (¬p422 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4151 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p221 G) → (p404 G) → (¬p423 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4154 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p221 G) → (p405 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4155 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p221 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4156 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p221 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4164 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p222 G) → (p409 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4169 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p223 G) → (¬p389 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4170 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p389 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4171 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p424 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4172 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p223 G) → (p389 G) → (¬p390 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4173 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p390 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4174 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p425 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4175 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p223 G) → (p390 G) → (¬p391 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4176 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p391 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4177 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p426 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4178 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p223 G) → (p391 G) → (¬p392 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4179 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p392 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4180 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p427 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4181 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p223 G) → (p392 G) → (¬p393 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4182 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p393 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4183 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p223 G) → (p428 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4184 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p223 G) → (p393 G) → (p428 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4187 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p224 G) → (p394 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4190 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p224 G) → (p395 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4192 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p224 G) → (p395 G) → (¬p396 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4193 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p224 G) → (p396 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4195 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p224 G) → (p396 G) → (¬p397 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4196 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p224 G) → (p397 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4198 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p224 G) → (p397 G) → (¬p398 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4199 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p224 G) → (p398 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4202 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p225 G) → (¬p399 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4203 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p225 G) → (p399 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4205 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p225 G) → (p399 G) → (¬p400 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4206 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p225 G) → (p400 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4208 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p225 G) → (p400 G) → (¬p401 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4209 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p225 G) → (p401 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4211 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p225 G) → (p401 G) → (¬p402 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4212 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p225 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4214 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p226 G) → (¬p424 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4216 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p226 G) → (¬p426 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4218 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p226 G) → (p404 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4220 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p226 G) → (p404 G) → (¬p405 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4221 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p226 G) → (p405 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4223 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p226 G) → (p405 G) → (¬p406 G) → (p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4224 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p226 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4225 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p226 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4227 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p227 G) → (¬p424 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4232 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p227 G) → (p409 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4235 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p227 G) → (p410 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4236 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p227 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4237 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p227 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4241 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p429 G) → (¬p394 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4243 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p395 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4244 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p430 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4245 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p228 G) → (p395 G) → (¬p396 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4246 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p396 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4247 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p431 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4248 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p228 G) → (p396 G) → (¬p397 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4249 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p397 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4250 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p432 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4251 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p228 G) → (p397 G) → (¬p398 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4252 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p398 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4253 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p228 G) → (p433 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4254 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p228 G) → (p398 G) → (p433 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4256 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p229 G) → (¬p399 G) → (p429 G) → (¬p430 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4257 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p229 G) → (p399 G) → (¬p430 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4259 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p229 G) → (p399 G) → (¬p400 G) → (p430 G) → (¬p431 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4260 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p229 G) → (p400 G) → (¬p431 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4262 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p229 G) → (p400 G) → (¬p401 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4263 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p229 G) → (p401 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4265 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p229 G) → (p401 G) → (¬p402 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4268 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p229 G) → (p402 G) → (¬p403 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4269 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p229 G) → (p403 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4275 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p230 G) → (p404 G) → (¬p405 G) → (p431 G) → (¬p432 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4276 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p230 G) → (p405 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4278 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p230 G) → (p405 G) → (¬p406 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4279 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p230 G) → (p406 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4281 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p230 G) → (p406 G) → (¬p407 G) → (p433 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4282 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p230 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4288 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p231 G) → (p409 G) → (¬p432 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4291 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p231 G) → (p410 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4294 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p231 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4295 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p231 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4296 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p231 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4302 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p232 G) → (p435 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4303 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p232 G) → (p400 G) → (¬p401 G) → (p435 G) → (¬p436 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4304 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p232 G) → (p401 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4305 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p232 G) → (p436 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4306 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p232 G) → (p401 G) → (¬p402 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4307 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p232 G) → (p402 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4308 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p232 G) → (p437 G) → (¬p402 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4309 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p232 G) → (p402 G) → (¬p403 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4310 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p232 G) → (p403 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4311 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p232 G) → (p438 G) → (¬p403 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4312 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p232 G) → (p403 G) → (p438 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4320 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p233 G) → (p405 G) → (¬p406 G) → (p436 G) → (¬p437 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4321 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p233 G) → (p406 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4322 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p233 G) → (p437 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4323 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p233 G) → (p406 G) → (¬p407 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4324 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p233 G) → (p407 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4326 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p233 G) → (p407 G) → (¬p408 G) → (p438 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4327 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p233 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4331 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p234 G) → (p409 G) → (¬p436 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4334 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p234 G) → (p410 G) → (¬p437 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4337 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p234 G) → (p411 G) → (¬p438 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4339 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p234 G) → (p411 G) → (¬p412 G) → (p438 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4340 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p234 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4341 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p234 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4346 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p405 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4347 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p440 G) → (¬p405 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4348 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p235 G) → (p405 G) → (¬p406 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4349 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p406 G) → (¬p441 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4350 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p441 G) → (¬p406 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4351 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p235 G) → (p406 G) → (¬p407 G) → (p441 G) → (¬p442 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4352 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p407 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4353 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p442 G) → (¬p407 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4354 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p235 G) → (p407 G) → (¬p408 G) → (p442 G) → (¬p443 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4355 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p408 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4356 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p235 G) → (p443 G) → (¬p408 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4357 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p235 G) → (p408 G) → (p443 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=6) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4366 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p236 G) → (p411 G) → (¬p442 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4369 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p236 G) → (p412 G) → (¬p443 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4370 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p236 G) → (p443 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4371 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p236 G) → (p412 G) → (¬p413 G) → (p443 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4372 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p236 G) → (p413 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4383 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p237 G) → (p412 G) → (¬p447 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4384 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p237 G) → (p447 G) → (¬p412 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4385 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p237 G) → (p412 G) → (¬p413 G) → (p447 G) → (¬p448 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4386 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p237 G) → (p413 G) → (¬p448 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h4387 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p237 G) → (p448 G) → (¬p413 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h4388 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p237 G) → (p413 G) → (p448 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=3) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4390 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p238 G) → (p379 G) → (¬p380 G) → (¬p454 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h4393 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p238 G) → (p380 G) → (¬p381 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4396 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p238 G) → (p381 G) → (¬p382 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4399 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p238 G) → (p382 G) → (¬p383 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4402 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p238 G) → (p383 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4404 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p239 G) → (¬p384 G) → (¬p454 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4407 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p239 G) → (p384 G) → (¬p385 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4410 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p239 G) → (p385 G) → (¬p386 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4413 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p239 G) → (p386 G) → (¬p387 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4416 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p239 G) → (p387 G) → (¬p388 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4419 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p239 G) → (p388 G) → (p458 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4421 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p240 G) → (¬p389 G) → (p454 G) → (¬p455 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4424 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p240 G) → (p389 G) → (¬p390 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4427 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p240 G) → (p390 G) → (¬p391 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4430 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p240 G) → (p391 G) → (¬p392 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4433 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p240 G) → (p392 G) → (¬p393 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4437 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p241 G) → (¬p394 G) → (p455 G) → (¬p456 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4440 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p241 G) → (p394 G) → (¬p395 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4443 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p241 G) → (p395 G) → (¬p396 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4446 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p241 G) → (p396 G) → (¬p397 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4452 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p242 G) → (¬p399 G) → (p456 G) → (¬p457 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4455 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p242 G) → (p399 G) → (¬p400 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4458 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p242 G) → (p400 G) → (¬p401 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4466 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p243 G) → (¬p404 G) → (p457 G) → (¬p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=6) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4469 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p243 G) → (p404 G) → (¬p405 G) → (p458 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4479 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p244 G) → (¬p409 G) → (p458 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=4) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4485 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p245 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4488 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p245 G) → (p459 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4489 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p245 G) → (p385 G) → (¬p386 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4491 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p245 G) → (p460 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4492 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p245 G) → (p386 G) → (¬p387 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4493 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p245 G) → (p387 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4494 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p245 G) → (p461 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4495 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p245 G) → (p387 G) → (¬p388 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4497 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p245 G) → (p462 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4498 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p245 G) → (p388 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4499 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p245 G) → (p463 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h4502 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p459 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4503 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p246 G) → (p389 G) → (¬p390 G) → (p459 G) → (¬p460 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4504 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p390 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4505 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p460 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4506 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p246 G) → (p390 G) → (¬p391 G) → (p460 G) → (¬p461 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4507 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p391 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4508 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p461 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4509 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p246 G) → (p391 G) → (¬p392 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4510 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p392 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4511 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p462 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4512 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p246 G) → (p392 G) → (¬p393 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4513 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p393 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4514 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p246 G) → (p463 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4515 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p246 G) → (p393 G) → (p463 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4518 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p247 G) → (p394 G) → (¬p460 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4521 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p247 G) → (p395 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4522 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p247 G) → (p461 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4523 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p247 G) → (p395 G) → (¬p396 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4524 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p247 G) → (p396 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4525 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p247 G) → (p462 G) → (¬p396 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4526 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p247 G) → (p396 G) → (¬p397 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4527 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p247 G) → (p397 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4528 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p247 G) → (p463 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4529 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p247 G) → (p397 G) → (¬p398 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4534 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p248 G) → (p399 G) → (¬p461 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4536 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p248 G) → (p399 G) → (¬p400 G) → (p461 G) → (¬p462 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4537 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p248 G) → (p400 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4538 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p248 G) → (p462 G) → (¬p400 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4539 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p248 G) → (p400 G) → (¬p401 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4540 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p248 G) → (p401 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4541 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p248 G) → (p463 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4542 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p248 G) → (p401 G) → (¬p402 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4543 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p248 G) → (p402 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4549 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p249 G) → (p404 G) → (¬p462 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4551 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p249 G) → (p404 G) → (¬p405 G) → (p462 G) → (¬p463 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4552 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p249 G) → (p405 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4554 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p249 G) → (p405 G) → (¬p406 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=6) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4555 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p249 G) → (p406 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4556 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p249 G) → (p407 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4557 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p249 G) → (p408 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4561 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p250 G) → (¬p462 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 (level_lo (i:=2) (j:=7) (n:=9) G (by decide) (by decide) (by decide)) v1

theorem h4563 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p250 G) → (p409 G) → (¬p463 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4565 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p250 G) → (p409 G) → (¬p410 G) → (p463 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=7) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4566 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p250 G) → (p410 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4568 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p250 G) → (p412 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4573 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p251 G) → (p464 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4576 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p251 G) → (p465 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4577 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p251 G) → (p391 G) → (¬p392 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4578 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p251 G) → (p392 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4579 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p251 G) → (p466 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4580 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p251 G) → (p392 G) → (¬p393 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4582 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p251 G) → (p467 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4583 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p251 G) → (p393 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4584 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p251 G) → (p468 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4590 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p252 G) → (p465 G) → (¬p395 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4591 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p252 G) → (p395 G) → (¬p396 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4592 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p252 G) → (p396 G) → (¬p466 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4594 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p252 G) → (p396 G) → (¬p397 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4595 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p252 G) → (p397 G) → (¬p467 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4596 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p252 G) → (p467 G) → (¬p397 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4597 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p252 G) → (p397 G) → (¬p398 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4599 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p252 G) → (p468 G) → (¬p398 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4600 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p252 G) → (p398 G) → (p468 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4605 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p253 G) → (p399 G) → (¬p400 G) → (p465 G) → (¬p466 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4608 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p253 G) → (p400 G) → (¬p401 G) → (p466 G) → (¬p467 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4610 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p253 G) → (p467 G) → (¬p401 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4611 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (¬p253 G) → (p401 G) → (¬p402 G) → (p467 G) → (¬p468 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4612 {s : Nat} (G : Grid 5 8 s) (cap : s≤17) :
    (p253 G) → (p402 G) → (¬p468 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

end Green28R16.Case05x08K17

