import Case04x07K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K17

theorem h942 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p164 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h943 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p163 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h944 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p18 G) → (p164 G) → (¬p166 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h945 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p166 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h946 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p165 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h947 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p18 G) → (p166 G) → (¬p168 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h948 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p168 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h949 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p167 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h951 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p170 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h952 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p18 G) → (p169 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h957 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (¬p159 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h958 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p19 G) → (¬p174 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h959 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p174 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h960 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p161 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h961 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p19 G) → (p174 G) → (¬p176 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h962 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p176 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h963 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p163 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h964 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p19 G) → (p176 G) → (¬p178 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h965 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p178 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h966 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p165 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h967 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p19 G) → (p178 G) → (¬p180 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h968 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p180 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h969 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p167 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h970 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p19 G) → (p180 G) → (¬p182 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h971 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p182 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h972 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p169 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h974 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p19 G) → (p184 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h978 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (¬p159 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h979 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (¬p161 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h980 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p20 G) → (¬p188 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h981 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p188 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h982 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p163 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h983 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p20 G) → (p188 G) → (¬p190 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h984 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p190 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h985 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p165 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h986 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p20 G) → (p190 G) → (¬p192 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h987 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p192 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h988 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p167 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h990 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p194 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h993 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p196 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h996 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p20 G) → (p198 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h998 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (¬p159 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h999 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (¬p161 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1000 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (¬p163 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1001 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p21 G) → (¬p202 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1002 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (p202 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1004 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p21 G) → (p202 G) → (¬p204 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1005 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (p204 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1006 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (p167 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1008 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (p206 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1011 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (p208 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1014 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p21 G) → (p210 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1021 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p22 G) → (¬p216 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1035 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p23 G) → (¬p174 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1036 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p174 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1037 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1038 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p23 G) → (p174 G) → (¬p176 G) → (p173 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1039 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p176 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1040 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p175 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1041 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p23 G) → (p176 G) → (¬p178 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1042 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p178 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1043 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p177 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1044 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p23 G) → (p178 G) → (¬p180 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1045 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p180 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1046 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p179 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1047 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p23 G) → (p180 G) → (¬p182 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1048 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p182 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1049 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1050 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p23 G) → (p182 G) → (¬p184 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1051 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1052 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1055 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p23 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1057 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (¬p173 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1058 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p24 G) → (¬p188 G) → (p173 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1059 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p188 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1060 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p175 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1061 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p24 G) → (p188 G) → (¬p190 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1062 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p190 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1063 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p177 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1064 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p24 G) → (p190 G) → (¬p192 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1065 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p192 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1066 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p179 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1067 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p24 G) → (p192 G) → (¬p194 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1068 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p194 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1069 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p181 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1070 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p24 G) → (p194 G) → (¬p196 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1071 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p196 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1072 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p183 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1073 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p24 G) → (p196 G) → (¬p198 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1074 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p198 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1075 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p24 G) → (p185 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1078 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (¬p173 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1079 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (¬p175 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1080 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p25 G) → (¬p202 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1081 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p202 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1082 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p177 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1083 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p25 G) → (p202 G) → (¬p204 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1084 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p204 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1085 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p179 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1086 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p25 G) → (p204 G) → (¬p206 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1087 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p206 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1088 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p181 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1089 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p25 G) → (p206 G) → (¬p208 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1090 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p208 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1091 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p183 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1092 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p25 G) → (p208 G) → (¬p210 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1093 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p210 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1096 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p25 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1101 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p26 G) → (¬p216 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1104 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p26 G) → (p216 G) → (¬p218 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1107 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p26 G) → (p218 G) → (¬p220 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1110 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p26 G) → (p220 G) → (¬p222 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1117 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p27 G) → (¬p188 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1118 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p188 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1119 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1120 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p27 G) → (p188 G) → (¬p190 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1121 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p190 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1122 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1123 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p27 G) → (p190 G) → (¬p192 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1124 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p192 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1125 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1126 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p27 G) → (p192 G) → (¬p194 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1127 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p194 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1128 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1129 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p27 G) → (p194 G) → (¬p196 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1130 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p196 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1131 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1132 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p27 G) → (p196 G) → (¬p198 G) → (p195 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1133 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p198 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1134 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1135 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p27 G) → (p198 G) → (¬p200 G) → (p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1137 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p27 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1139 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (¬p187 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1140 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p28 G) → (¬p202 G) → (p187 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1141 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p202 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1142 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p189 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1143 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p28 G) → (p202 G) → (¬p204 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1144 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p204 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1145 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p191 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1146 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p28 G) → (p204 G) → (¬p206 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1147 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p206 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1148 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p193 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1149 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p28 G) → (p206 G) → (¬p208 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1150 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p208 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p195 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1152 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p28 G) → (p208 G) → (¬p210 G) → (p195 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1153 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p210 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1154 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p197 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1155 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p28 G) → (p210 G) → (¬p212 G) → (p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1156 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p212 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1157 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p28 G) → (p199 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1158 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p28 G) → (p212 G) → (¬p214 G) → (p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1162 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p29 G) → (¬p216 G) → (p189 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1165 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p29 G) → (p216 G) → (¬p218 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1168 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p29 G) → (p218 G) → (¬p220 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1171 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p29 G) → (p220 G) → (¬p222 G) → (p195 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1174 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p29 G) → (p222 G) → (¬p224 G) → (p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1177 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p29 G) → (p224 G) → (¬p226 G) → (p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1180 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p30 G) → (¬p202 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1181 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p202 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1182 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1183 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p30 G) → (p202 G) → (¬p204 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1184 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p204 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1185 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1186 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p30 G) → (p204 G) → (¬p206 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1187 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p206 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1188 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1189 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p30 G) → (p206 G) → (¬p208 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1190 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p208 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1192 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p30 G) → (p208 G) → (¬p210 G) → (p207 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1193 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p210 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1195 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p30 G) → (p210 G) → (¬p212 G) → (p209 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1196 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p212 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1197 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1198 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p30 G) → (p212 G) → (¬p214 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1200 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p30 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1203 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p31 G) → (¬p216 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1206 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p31 G) → (p216 G) → (¬p218 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1209 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p31 G) → (p218 G) → (¬p220 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1212 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p31 G) → (p220 G) → (¬p222 G) → (p207 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1215 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p31 G) → (p222 G) → (¬p224 G) → (p209 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1218 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p31 G) → (p224 G) → (¬p226 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1221 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p31 G) → (p226 G) → (¬p228 G) → (p213 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1226 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p32 G) → (p216 G) → (¬p218 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1229 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p32 G) → (p218 G) → (¬p220 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1232 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p32 G) → (p220 G) → (¬p222 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1235 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p32 G) → (p222 G) → (¬p224 G) → (p221 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1238 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p32 G) → (p224 G) → (¬p226 G) → (p223 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1241 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p32 G) → (p226 G) → (¬p228 G) → (p225 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1244 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p32 G) → (p228 G) → (p227 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1245 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (¬p141 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1246 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p33 G) → (p141 G) → (¬p144 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1248 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p236 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p237 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1253 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p150 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1254 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p238 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1257 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p239 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1260 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p240 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1263 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p241 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1265 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p33 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1266 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p34 G) → (¬p160 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1267 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p160 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1268 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p236 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1269 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p34 G) → (p160 G) → (¬p162 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1270 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p162 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1271 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p237 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1272 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p34 G) → (p162 G) → (¬p164 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1273 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p164 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1274 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p238 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1275 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p34 G) → (p164 G) → (¬p166 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1276 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p166 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1277 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p239 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1278 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p34 G) → (p166 G) → (¬p168 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1279 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p168 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1280 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p240 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1283 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p241 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1286 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p34 G) → (p242 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1288 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1289 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p35 G) → (¬p174 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1290 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p174 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1291 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p237 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1292 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p35 G) → (p174 G) → (¬p176 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1293 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p176 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1294 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p238 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1295 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p35 G) → (p176 G) → (¬p178 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1296 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p178 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1297 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p239 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1298 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p35 G) → (p178 G) → (¬p180 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1299 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p180 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1300 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p240 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1302 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p182 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1303 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p241 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1305 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p35 G) → (p184 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1309 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1310 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (¬p237 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1311 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (¬p36 G) → (¬p188 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1312 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p188 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1313 {s : Nat} (G : Grid 4 7 s) (cap : s≤17) :
    (p36 G) → (p238 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

end Green28R16.Case04x07K17

