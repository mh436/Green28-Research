import Case06x06K17Base10

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case06x06K17

theorem h3982 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p176 G) → (p345 G) → (p405 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h3992 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p177 G) → (p408 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h3993 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p177 G) → (p343 G) → (¬p344 G) → (p408 G) → (¬p409 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3995 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p177 G) → (p409 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h3996 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p177 G) → (p344 G) → (¬p345 G) → (p409 G) → (¬p410 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h3997 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p177 G) → (p345 G) → (¬p410 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h3998 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p177 G) → (p410 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h3999 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p177 G) → (p345 G) → (p410 G) → (¬p411 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=4) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4000 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p177 G) → (p411 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4003 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p178 G) → (p317 G) → (¬p318 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4006 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p178 G) → (p318 G) → (¬p319 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4009 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p178 G) → (p319 G) → (¬p320 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4012 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p178 G) → (p320 G) → (¬p321 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4015 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p178 G) → (p321 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=1) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4019 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p179 G) → (p322 G) → (¬p323 G) → (¬p418 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h4022 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p179 G) → (p323 G) → (¬p324 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4025 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p179 G) → (p324 G) → (¬p325 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4028 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p179 G) → (p325 G) → (¬p326 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4031 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p179 G) → (p326 G) → (¬p327 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4034 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p179 G) → (p327 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4036 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p180 G) → (¬p328 G) → (¬p418 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=5) (j:=0) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4039 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p180 G) → (p328 G) → (¬p329 G) → (p418 G) → (¬p419 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4042 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p180 G) → (p329 G) → (¬p330 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4045 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p180 G) → (p330 G) → (¬p331 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4048 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p180 G) → (p331 G) → (¬p332 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4051 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p180 G) → (p332 G) → (¬p333 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4054 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p180 G) → (p333 G) → (p423 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4059 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p181 G) → (p334 G) → (¬p335 G) → (p419 G) → (¬p420 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4062 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p181 G) → (p335 G) → (¬p336 G) → (p420 G) → (¬p421 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4065 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p181 G) → (p336 G) → (¬p337 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4068 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p181 G) → (p337 G) → (¬p338 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4071 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p181 G) → (p338 G) → (¬p339 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4081 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p182 G) → (p341 G) → (¬p342 G) → (p421 G) → (¬p422 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4084 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p182 G) → (p342 G) → (¬p343 G) → (p422 G) → (¬p423 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4087 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p182 G) → (p343 G) → (¬p344 G) → (p423 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4090 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=5) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4091 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=5) (j:=1) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4093 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p324 G) → (¬p424 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4094 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p424 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4095 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p183 G) → (p324 G) → (¬p325 G) → (p424 G) → (¬p425 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4096 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p325 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4097 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p425 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4098 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p183 G) → (p325 G) → (¬p326 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4099 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p326 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4100 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p426 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4101 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p183 G) → (p326 G) → (¬p327 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4102 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p327 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4103 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p427 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4104 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p183 G) → (p327 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4105 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p428 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4106 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p183 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4112 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p330 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4113 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p425 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4114 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p184 G) → (p330 G) → (¬p331 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4115 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p331 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4116 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p426 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4117 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p184 G) → (p331 G) → (¬p332 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4118 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p332 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4119 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p427 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4120 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p184 G) → (p332 G) → (¬p333 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4122 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p428 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4123 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p184 G) → (p333 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4124 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p184 G) → (p429 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4129 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p335 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4131 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p185 G) → (p335 G) → (¬p336 G) → (p425 G) → (¬p426 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4132 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p336 G) → (¬p426 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4133 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p426 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4134 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p185 G) → (p336 G) → (¬p337 G) → (p426 G) → (¬p427 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4135 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p337 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4136 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p427 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4137 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p185 G) → (p337 G) → (¬p338 G) → (p427 G) → (¬p428 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4138 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p338 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4139 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p428 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4140 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p185 G) → (p338 G) → (¬p339 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4141 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p339 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4142 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p185 G) → (p429 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4143 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p185 G) → (p339 G) → (p429 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4146 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p340 G) → (¬p425 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4152 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p342 G) → (¬p427 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4153 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p427 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4155 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p343 G) → (¬p428 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4156 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p428 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4157 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p186 G) → (p343 G) → (¬p344 G) → (p428 G) → (¬p429 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4158 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p344 G) → (¬p429 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4159 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p429 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4160 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p186 G) → (p344 G) → (¬p345 G) → (p429 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4161 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p186 G) → (p345 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=5) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4166 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p187 G) → (p430 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4169 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p187 G) → (p431 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4172 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p187 G) → (p432 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4173 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p187 G) → (p332 G) → (¬p333 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4175 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p187 G) → (p433 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4176 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p187 G) → (p333 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4177 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p187 G) → (p434 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4178 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p187 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4182 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p188 G) → (p430 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4188 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p188 G) → (p432 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4189 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p188 G) → (p337 G) → (¬p338 G) → (p432 G) → (¬p433 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4190 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p188 G) → (p338 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4191 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p188 G) → (p433 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4192 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p188 G) → (p338 G) → (¬p339 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4193 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p188 G) → (p339 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4194 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p188 G) → (p434 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4195 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p188 G) → (p339 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4196 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p188 G) → (p435 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4207 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p189 G) → (p343 G) → (¬p433 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4209 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p189 G) → (p343 G) → (¬p344 G) → (p433 G) → (¬p434 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4210 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p189 G) → (p344 G) → (¬p434 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4211 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p189 G) → (p434 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4212 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p189 G) → (p344 G) → (¬p345 G) → (p434 G) → (¬p435 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4213 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p189 G) → (p345 G) → (¬p435 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4214 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p189 G) → (p435 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4215 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p189 G) → (p345 G) → (p435 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=5) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4217 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p190 G) → (¬p335 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm (level_lo (i:=5) (j:=3) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4223 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p190 G) → (p437 G) → (¬p337 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4224 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p190 G) → (p337 G) → (¬p338 G) → (p437 G) → (¬p438 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4226 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p190 G) → (p438 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4228 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p190 G) → (p339 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4229 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p190 G) → (p439 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4230 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p190 G) → (p339 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4231 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p190 G) → (p440 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4232 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p190 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4236 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p191 G) → (p436 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4242 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p191 G) → (p438 G) → (¬p343 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4243 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p191 G) → (p343 G) → (¬p344 G) → (p438 G) → (¬p439 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4244 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p191 G) → (p344 G) → (¬p439 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h4245 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p191 G) → (p439 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4246 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p191 G) → (p344 G) → (¬p345 G) → (p439 G) → (¬p440 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4247 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p191 G) → (p345 G) → (¬p440 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h4248 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p191 G) → (p440 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4249 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p191 G) → (p345 G) → (p440 G) → (¬p441 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4250 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p191 G) → (p441 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4261 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p192 G) → (p444 G) → (¬p344 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h4264 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p192 G) → (p445 G) → (¬p345 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h4265 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p192 G) → (p345 G) → (p445 G) → (¬p446 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=5) (k:=5) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h4266 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p192 G) → (p446 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4267 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p192 G) → (p447 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0.symm v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h4268 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p193 G) → (¬p352 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=0) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h4269 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p352 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h4270 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p382 G) → (¬p352 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h4271 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p193 G) → (p352 G) → (¬p353 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4272 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p353 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4273 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p383 G) → (¬p353 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4274 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p193 G) → (p353 G) → (¬p354 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4275 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p354 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4276 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p384 G) → (¬p354 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4277 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p193 G) → (p354 G) → (¬p355 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4278 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p355 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4279 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p385 G) → (¬p355 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4280 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p193 G) → (p355 G) → (¬p356 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4281 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p356 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4282 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p386 G) → (¬p356 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4283 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p193 G) → (p356 G) → (¬p357 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=1) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4284 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p193 G) → (p357 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4287 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4288 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p194 G) → (¬p358 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4289 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p358 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4290 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p383 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4291 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p194 G) → (p358 G) → (¬p359 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4292 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p359 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4294 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p194 G) → (p359 G) → (¬p360 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4295 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p360 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4296 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p385 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4297 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p194 G) → (p360 G) → (¬p361 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4298 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p361 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4299 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p386 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4300 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p194 G) → (p361 G) → (¬p362 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4301 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p362 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4304 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p194 G) → (p363 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4305 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4306 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (¬p383 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4308 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (p364 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4310 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p195 G) → (p364 G) → (¬p365 G) → (p384 G) → (¬p385 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4311 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (p365 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4313 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p195 G) → (p365 G) → (¬p366 G) → (p385 G) → (¬p386 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4314 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (p366 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4316 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p195 G) → (p366 G) → (¬p367 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4317 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (p367 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4320 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (p368 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4321 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p195 G) → (p369 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4322 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (¬p382 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=3) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h4323 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (¬p383 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4324 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4326 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (p370 G) → (¬p385 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4329 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (p371 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4331 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p196 G) → (p371 G) → (¬p372 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4332 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (p372 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4335 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (p373 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4336 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (p374 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4337 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p196 G) → (p375 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4340 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (¬p384 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4341 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (¬p385 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=3) (j:=5) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h4343 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (p376 G) → (¬p386 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4346 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (p377 G) → (¬p387 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4349 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (p378 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=4) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h4350 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4351 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (p380 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=4) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h4352 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p197 G) → (p381 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=4) (j:=0) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h4353 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p198 G) → (¬p358 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=4) (j:=1) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h4354 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p358 G) → (¬p388 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h4355 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p388 G) → (¬p358 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h4356 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p198 G) → (p358 G) → (¬p359 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4357 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p359 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4358 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p389 G) → (¬p359 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4359 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p198 G) → (p359 G) → (¬p360 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4360 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p360 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4361 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p390 G) → (¬p360 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4362 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p198 G) → (p360 G) → (¬p361 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4363 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p361 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4364 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p391 G) → (¬p361 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4365 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p198 G) → (p361 G) → (¬p362 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4366 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p362 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4367 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p392 G) → (¬p362 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4368 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p198 G) → (p362 G) → (¬p363 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4369 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p363 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4370 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p198 G) → (p393 G) → (¬p363 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4371 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p198 G) → (p363 G) → (p393 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=3) (j:=2) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4372 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (¬p388 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h4373 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p199 G) → (¬p364 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h4374 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p364 G) → (¬p389 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h4375 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p389 G) → (¬p364 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h4376 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p199 G) → (p364 G) → (¬p365 G) → (p389 G) → (¬p390 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4377 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p365 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4378 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p390 G) → (¬p365 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h4379 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p199 G) → (p365 G) → (¬p366 G) → (p390 G) → (¬p391 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4380 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p366 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4381 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p391 G) → (¬p366 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h4382 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p199 G) → (p366 G) → (¬p367 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4383 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p367 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h4384 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p392 G) → (¬p367 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h4385 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p199 G) → (p367 G) → (¬p368 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4386 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p368 G) → (¬p393 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h4387 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p393 G) → (¬p368 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h4388 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p199 G) → (p368 G) → (¬p369 G) → (p393 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=3) (j:=3) (k:=4) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4389 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p199 G) → (p369 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=4) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h4391 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (¬p389 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=3) (j:=4) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h4393 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p370 G) → (¬p390 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h4396 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p371 G) → (¬p391 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h4398 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (¬p200 G) → (p371 G) → (¬p372 G) → (p391 G) → (¬p392 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=3) (j:=4) (k:=4) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h4399 {s : Nat} (G : Grid 6 6 s) (cap : s≤17) :
    (p200 G) → (p372 G) → (¬p392 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

end Green28R16.Case06x06K17

