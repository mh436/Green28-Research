import Case05x06K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h969 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p19 G) → (p211 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h977 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p20 G) → (¬p217 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h990 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p21 G) → (¬p193 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h991 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p193 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h992 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h993 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p21 G) → (p193 G) → (¬p195 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h994 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p195 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h995 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h996 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p21 G) → (p195 G) → (¬p197 G) → (p194 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h997 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p197 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h998 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h999 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p21 G) → (p197 G) → (¬p199 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1000 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p199 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1001 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1004 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1005 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p21 G) → (p201 G) → (¬p203 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1006 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p21 G) → (p203 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1009 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1010 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p22 G) → (¬p205 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1011 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p205 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1012 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p194 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1013 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p22 G) → (p205 G) → (¬p207 G) → (p194 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1014 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p207 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1015 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p196 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1016 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p22 G) → (p207 G) → (¬p209 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1017 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p209 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1018 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p198 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1019 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p22 G) → (p209 G) → (¬p211 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1020 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p211 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1021 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p22 G) → (p200 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1022 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p22 G) → (p211 G) → (¬p213 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1029 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p23 G) → (¬p217 G) → (p194 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1032 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p23 G) → (p217 G) → (¬p219 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1035 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p23 G) → (p219 G) → (¬p221 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1038 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p23 G) → (p221 G) → (¬p223 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1044 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p24 G) → (¬p205 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1045 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p205 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1046 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1047 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p24 G) → (p205 G) → (¬p207 G) → (p204 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1048 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p207 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1049 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1050 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p24 G) → (p207 G) → (¬p209 G) → (p206 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1051 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p209 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1052 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1053 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p24 G) → (p209 G) → (¬p211 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1054 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p211 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1055 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1056 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p24 G) → (p211 G) → (¬p213 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1058 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1059 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p24 G) → (p213 G) → (¬p215 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1061 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p24 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1062 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p24 G) → (p215 G) → (p214 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1064 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p25 G) → (¬p217 G) → (p204 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1067 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p25 G) → (p217 G) → (¬p219 G) → (p206 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1070 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p25 G) → (p219 G) → (¬p221 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1073 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p25 G) → (p221 G) → (¬p223 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1076 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p25 G) → (p223 G) → (¬p225 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1079 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p25 G) → (p225 G) → (¬p227 G) → (p214 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1081 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p26 G) → (¬p217 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1084 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p26 G) → (p217 G) → (¬p219 G) → (p216 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1087 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p26 G) → (p219 G) → (¬p221 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1090 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p26 G) → (p221 G) → (¬p223 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1093 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p26 G) → (p223 G) → (¬p225 G) → (p222 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1096 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p26 G) → (p225 G) → (¬p227 G) → (p224 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1099 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p26 G) → (p227 G) → (p226 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1100 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p27 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1101 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p27 G) → (p165 G) → (¬p168 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1102 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p27 G) → (p168 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1103 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p27 G) → (p234 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1105 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p27 G) → (p171 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1106 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p27 G) → (p235 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1109 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p27 G) → (p236 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1112 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p27 G) → (p237 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1118 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p28 G) → (¬p181 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1119 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p181 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1120 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p234 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1121 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p28 G) → (p181 G) → (¬p183 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1122 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p183 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1123 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p235 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1124 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p28 G) → (p183 G) → (¬p185 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1125 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p185 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1126 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p236 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1128 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p187 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1129 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p237 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1135 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p28 G) → (p239 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1137 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1138 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p29 G) → (¬p193 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1139 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (p193 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1140 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (p235 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1141 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p29 G) → (p193 G) → (¬p195 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1142 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (p195 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1143 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (p236 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1144 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p29 G) → (p195 G) → (¬p197 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1145 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (p197 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1146 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (p237 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1148 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p29 G) → (p199 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1155 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1156 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1157 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p30 G) → (¬p205 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1158 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (p205 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1159 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (p236 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1160 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p30 G) → (p205 G) → (¬p207 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1161 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (p207 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1162 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (p237 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1164 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (p209 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1170 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p30 G) → (p213 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1175 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p31 G) → (¬p217 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1188 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1189 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p32 G) → (p181 G) → (¬p183 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1190 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p183 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p240 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1192 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p32 G) → (p183 G) → (¬p185 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1193 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p185 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p241 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1195 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p32 G) → (p185 G) → (¬p187 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1197 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p242 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1200 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p243 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1203 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p244 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1205 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p32 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1206 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p33 G) → (¬p193 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1207 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p193 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1208 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p240 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1209 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p33 G) → (p193 G) → (¬p195 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1210 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p195 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1211 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p241 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1212 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p33 G) → (p195 G) → (¬p197 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1213 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p197 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1214 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p242 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1215 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p33 G) → (p197 G) → (¬p199 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1216 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p199 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1217 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p243 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1218 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p33 G) → (p199 G) → (¬p201 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1219 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p201 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1220 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p33 G) → (p244 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1225 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (¬p240 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1226 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p34 G) → (¬p205 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1227 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p205 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1228 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p241 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p34 G) → (p205 G) → (¬p207 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1230 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p207 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1231 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p242 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1232 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p34 G) → (p207 G) → (¬p209 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1233 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p209 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1234 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p243 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1235 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p34 G) → (p209 G) → (¬p211 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1236 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p211 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1239 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p34 G) → (p213 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1245 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p35 G) → (¬p217 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1248 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p35 G) → (p217 G) → (¬p219 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1251 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p35 G) → (p219 G) → (¬p221 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1254 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p35 G) → (p221 G) → (¬p223 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1260 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1261 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p36 G) → (p193 G) → (¬p195 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1262 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p195 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1263 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p246 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1264 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p36 G) → (p195 G) → (¬p197 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1265 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p197 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1266 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p247 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1267 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p36 G) → (p197 G) → (¬p199 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1268 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p199 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1269 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p248 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1270 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p36 G) → (p199 G) → (¬p201 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1271 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p201 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1272 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p249 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1275 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p250 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1277 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p36 G) → (p251 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1278 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p37 G) → (¬p205 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1279 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p205 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1280 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p246 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1281 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p37 G) → (p205 G) → (¬p207 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1282 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p207 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1283 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p247 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1284 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p37 G) → (p207 G) → (¬p209 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1285 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p209 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1286 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p248 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1287 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p37 G) → (p209 G) → (¬p211 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1288 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p211 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1289 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p249 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1290 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p37 G) → (p211 G) → (¬p213 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1291 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p213 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1292 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p250 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1295 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p37 G) → (p251 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1298 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p38 G) → (¬p217 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1301 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p38 G) → (p217 G) → (¬p219 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1304 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p38 G) → (p219 G) → (¬p221 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1307 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p38 G) → (p221 G) → (¬p223 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1310 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p38 G) → (p223 G) → (¬p225 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1313 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p38 G) → (p225 G) → (¬p227 G) → (p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1315 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1316 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p39 G) → (p205 G) → (¬p207 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1317 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p207 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1318 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p252 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1319 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p39 G) → (p207 G) → (¬p209 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1320 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p209 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1321 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p253 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1322 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p39 G) → (p209 G) → (¬p211 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1323 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p211 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1324 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p254 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1325 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p39 G) → (p211 G) → (¬p213 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1326 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p213 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1327 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p255 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1328 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p39 G) → (p213 G) → (¬p215 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1330 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p256 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1332 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p39 G) → (p257 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1333 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p40 G) → (¬p217 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1336 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p40 G) → (p217 G) → (¬p219 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1339 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p40 G) → (p219 G) → (¬p221 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1342 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p40 G) → (p221 G) → (¬p223 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1345 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p40 G) → (p223 G) → (¬p225 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1348 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p40 G) → (p225 G) → (¬p227 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1351 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p40 G) → (p227 G) → (p257 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1353 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p41 G) → (p217 G) → (¬p219 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v3

theorem h1356 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p41 G) → (p219 G) → (¬p221 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1359 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p41 G) → (p221 G) → (¬p223 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1362 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p41 G) → (p223 G) → (¬p225 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1365 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p41 G) → (p225 G) → (¬p227 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1368 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p41 G) → (p227 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1370 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p42 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1371 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p42 G) → (¬p168 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1372 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p42 G) → (p168 G) → (¬p171 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1374 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p42 G) → (p270 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1377 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p42 G) → (p271 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1380 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p42 G) → (p272 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1385 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p42 G) → (p274 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1387 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1388 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p43 G) → (p181 G) → (¬p183 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1389 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p183 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1390 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p270 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1391 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p43 G) → (p183 G) → (¬p185 G) → (p270 G) → (¬p271 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1392 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p185 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1393 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p271 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1394 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p43 G) → (p185 G) → (¬p187 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1395 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p187 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1396 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p272 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1397 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p43 G) → (p187 G) → (¬p189 G) → (p272 G) → (¬p273 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1398 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p189 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1399 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p273 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1402 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p43 G) → (p274 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1405 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p44 G) → (¬p193 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1406 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p44 G) → (p193 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

end Green28R16.Case05x06K16

