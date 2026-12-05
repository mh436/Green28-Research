import Case04x08K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h917 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p13 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h922 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h923 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p14 G) → (¬p200 G) → (p183 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h924 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p200 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h925 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p186 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h927 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p202 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h928 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p189 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h930 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p204 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h931 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p192 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h933 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p206 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h936 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p14 G) → (p208 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h940 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p15 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=3) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h941 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p15 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h942 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p15 G) → (¬p212 G) → (p186 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h943 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p15 G) → (p212 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h944 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p15 G) → (p189 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h946 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p15 G) → (p214 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h947 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p15 G) → (p192 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h949 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p15 G) → (p216 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h957 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p16 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=4) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h958 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p16 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h959 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p16 G) → (¬p189 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h961 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p16 G) → (p224 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h964 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p16 G) → (p226 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h967 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p16 G) → (p228 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h970 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p16 G) → (p230 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h973 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0 (level_lo (i:=0) (j:=5) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h974 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h975 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (¬p189 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h976 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h978 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (p236 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h981 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (p238 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h984 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h985 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p17 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h989 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p18 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h990 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p18 G) → (¬p189 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h991 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p18 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h992 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p18 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h994 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p18 G) → (p248 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h997 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p18 G) → (p250 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=1) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h998 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p18 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1015 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p20 G) → (¬p200 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1016 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p200 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1017 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1018 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p20 G) → (p200 G) → (¬p202 G) → (p199 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1019 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p202 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1020 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1021 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p20 G) → (p202 G) → (¬p204 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1022 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p204 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1023 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1024 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p20 G) → (p204 G) → (¬p206 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1025 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p206 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1026 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1029 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1032 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p20 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1034 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1035 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p21 G) → (¬p212 G) → (p199 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1036 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p212 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1037 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p201 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1038 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p21 G) → (p212 G) → (¬p214 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1039 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p214 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1040 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p203 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1041 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p21 G) → (p214 G) → (¬p216 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1042 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p216 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1043 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p205 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1045 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p218 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1046 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p207 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1048 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p220 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1049 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p21 G) → (p209 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1052 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1053 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (¬p201 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1054 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p22 G) → (¬p224 G) → (p201 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1055 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (p224 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1056 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (p203 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1057 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p22 G) → (p224 G) → (¬p226 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1058 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (p226 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1059 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (p205 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1060 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p22 G) → (p226 G) → (¬p228 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1061 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (p228 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1062 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (p207 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1064 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p22 G) → (p230 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1069 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p23 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1070 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p23 G) → (¬p201 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1071 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p23 G) → (¬p203 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1072 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p23 G) → (¬p236 G) → (p203 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1073 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p23 G) → (p236 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1075 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p23 G) → (p236 G) → (¬p238 G) → (p205 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1076 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p23 G) → (p238 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1079 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p23 G) → (p240 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1082 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p23 G) → (p242 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1085 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p24 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=6) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1086 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p24 G) → (¬p201 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1087 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p24 G) → (¬p203 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1088 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p24 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1090 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p24 G) → (p248 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1093 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p24 G) → (p250 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1096 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p24 G) → (p252 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=1) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1114 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p26 G) → (¬p212 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1115 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p212 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1116 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1117 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p26 G) → (p212 G) → (¬p214 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1118 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p214 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1119 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1120 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p26 G) → (p214 G) → (¬p216 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1121 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p216 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1122 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1123 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p26 G) → (p216 G) → (¬p218 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1124 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p218 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1125 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1126 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p26 G) → (p218 G) → (¬p220 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1127 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p220 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1128 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1131 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p26 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1133 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (¬p211 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1134 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p27 G) → (¬p224 G) → (p211 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1135 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p224 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1136 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p213 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1137 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p27 G) → (p224 G) → (¬p226 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1138 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p226 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1139 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p215 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1140 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p27 G) → (p226 G) → (¬p228 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1141 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p228 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1142 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p217 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1143 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p27 G) → (p228 G) → (¬p230 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1144 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p230 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1145 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p219 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1146 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p27 G) → (p230 G) → (¬p232 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1147 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p232 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1148 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p27 G) → (p221 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1151 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (¬p211 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1152 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (¬p213 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1153 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p28 G) → (¬p236 G) → (p213 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1154 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (p236 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1155 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (p215 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1156 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p28 G) → (p236 G) → (¬p238 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1157 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (p238 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1158 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (p217 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1159 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p28 G) → (p238 G) → (¬p240 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1160 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (p240 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1161 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (p219 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1162 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p28 G) → (p240 G) → (¬p242 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1163 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p28 G) → (p242 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1168 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (¬p211 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1169 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (¬p213 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1170 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (¬p215 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1171 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p29 G) → (¬p248 G) → (p215 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1172 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (p248 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1173 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (p217 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1174 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p29 G) → (p248 G) → (¬p250 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1175 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (p250 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1176 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (p219 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1177 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p29 G) → (p250 G) → (¬p252 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1178 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (p252 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1179 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (p221 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1181 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p29 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1188 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p30 G) → (¬p260 G) → (p217 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1191 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p30 G) → (p260 G) → (¬p262 G) → (p219 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1194 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p30 G) → (p262 G) → (¬p264 G) → (p221 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1199 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p31 G) → (¬p224 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1200 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p224 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1201 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1202 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p31 G) → (p224 G) → (¬p226 G) → (p223 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1203 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p226 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1204 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1205 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p31 G) → (p226 G) → (¬p228 G) → (p225 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1206 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p228 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1207 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1208 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p31 G) → (p228 G) → (¬p230 G) → (p227 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1209 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p230 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1210 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1211 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p31 G) → (p230 G) → (¬p232 G) → (p229 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1212 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p232 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1213 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1214 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p31 G) → (p232 G) → (¬p234 G) → (p231 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1216 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p31 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1218 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1219 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p32 G) → (¬p236 G) → (p223 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1220 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p236 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1221 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p225 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1222 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p32 G) → (p236 G) → (¬p238 G) → (p225 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1223 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p238 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1224 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p227 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1225 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p32 G) → (p238 G) → (¬p240 G) → (p227 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1226 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p240 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1227 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p229 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1228 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p32 G) → (p240 G) → (¬p242 G) → (p229 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1229 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p242 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1230 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p231 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1231 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p32 G) → (p242 G) → (¬p244 G) → (p231 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1232 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p32 G) → (p244 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1236 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1237 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1238 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p33 G) → (¬p248 G) → (p225 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1239 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p248 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1240 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p227 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1241 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p33 G) → (p248 G) → (¬p250 G) → (p227 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1242 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p250 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1243 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p229 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1244 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p33 G) → (p250 G) → (¬p252 G) → (p229 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1245 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p252 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1246 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p231 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1247 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p33 G) → (p252 G) → (¬p254 G) → (p231 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1248 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p254 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1249 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p233 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p33 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1256 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p34 G) → (¬p260 G) → (p227 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1259 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p34 G) → (p260 G) → (¬p262 G) → (p229 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1262 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p34 G) → (p262 G) → (¬p264 G) → (p231 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1265 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p34 G) → (p264 G) → (¬p266 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1269 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p35 G) → (¬p236 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1270 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p236 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1271 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1272 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p35 G) → (p236 G) → (¬p238 G) → (p235 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1273 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p238 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1274 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1275 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p35 G) → (p238 G) → (¬p240 G) → (p237 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1276 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p240 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1277 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1278 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p35 G) → (p240 G) → (¬p242 G) → (p239 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1279 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p242 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1280 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1281 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p35 G) → (p242 G) → (¬p244 G) → (p241 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1282 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p244 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1283 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1284 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p35 G) → (p244 G) → (¬p246 G) → (p243 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1286 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p35 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1288 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1289 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p36 G) → (¬p248 G) → (p235 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1290 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p248 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1291 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p237 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1292 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p36 G) → (p248 G) → (¬p250 G) → (p237 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1293 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p250 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1294 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p239 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1295 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p36 G) → (p250 G) → (¬p252 G) → (p239 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1296 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p252 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1297 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p241 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1298 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p36 G) → (p252 G) → (¬p254 G) → (p241 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1299 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p254 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1300 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p36 G) → (p243 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1301 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p36 G) → (p254 G) → (¬p256 G) → (p243 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x08K17

