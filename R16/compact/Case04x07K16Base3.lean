import Case04x07K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x07K16

theorem h999 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p27 G) → (¬p181 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1000 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p181 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1001 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1002 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p27 G) → (p181 G) → (¬p183 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1003 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p183 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1004 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1005 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p27 G) → (p183 G) → (¬p185 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1006 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p185 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1007 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1008 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p27 G) → (p185 G) → (¬p187 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1009 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p187 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1010 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1011 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p27 G) → (p187 G) → (¬p189 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1012 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p189 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1013 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p27 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1014 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p27 G) → (p189 G) → (¬p191 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1018 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1019 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p28 G) → (¬p193 G) → (p180 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1020 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p193 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1021 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p182 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1022 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p28 G) → (p193 G) → (¬p195 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1023 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p195 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1024 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p184 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1025 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p28 G) → (p195 G) → (¬p197 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1026 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p197 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1027 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p186 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1028 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p28 G) → (p197 G) → (¬p199 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1029 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p199 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1030 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p188 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1031 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p28 G) → (p199 G) → (¬p201 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1032 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p28 G) → (p201 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1038 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p29 G) → (¬p205 G) → (p182 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1041 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p29 G) → (p205 G) → (¬p207 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1044 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p29 G) → (p207 G) → (¬p209 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1047 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p29 G) → (p209 G) → (¬p211 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1050 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p29 G) → (p211 G) → (¬p213 G) → (p190 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1053 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p30 G) → (¬p193 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1055 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1056 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p30 G) → (p193 G) → (¬p195 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1057 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p195 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1058 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1059 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p30 G) → (p195 G) → (¬p197 G) → (p194 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1060 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p197 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1061 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1062 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p30 G) → (p197 G) → (¬p199 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1063 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p199 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1064 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1065 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p30 G) → (p199 G) → (¬p201 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1066 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p201 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1067 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1068 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p30 G) → (p201 G) → (¬p203 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1070 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p30 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1073 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p31 G) → (¬p205 G) → (p192 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1076 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p31 G) → (p205 G) → (¬p207 G) → (p194 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1079 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p31 G) → (p207 G) → (¬p209 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1082 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p31 G) → (p209 G) → (¬p211 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1085 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p31 G) → (p211 G) → (¬p213 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1088 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p31 G) → (p213 G) → (¬p215 G) → (p202 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1093 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p32 G) → (p205 G) → (¬p207 G) → (p204 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1096 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p32 G) → (p207 G) → (¬p209 G) → (p206 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1099 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p32 G) → (p209 G) → (¬p211 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1102 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p32 G) → (p211 G) → (¬p213 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1105 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p32 G) → (p213 G) → (¬p215 G) → (p212 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1108 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p32 G) → (p215 G) → (p214 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1109 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p33 G) → (¬p141 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1110 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p33 G) → (p141 G) → (¬p144 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1112 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p33 G) → (p222 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1115 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p33 G) → (p223 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1118 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p33 G) → (p224 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1121 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p33 G) → (p225 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1124 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p33 G) → (p226 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1127 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p34 G) → (¬p157 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1128 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p157 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1129 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p222 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1130 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p34 G) → (p157 G) → (¬p159 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1131 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p159 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1132 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p223 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1133 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p34 G) → (p159 G) → (¬p161 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1134 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p161 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1135 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p224 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1136 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p34 G) → (p161 G) → (¬p163 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1137 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p163 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1138 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p225 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1141 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p34 G) → (p226 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1146 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1147 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p35 G) → (¬p169 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1148 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p169 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1149 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p223 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1150 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p35 G) → (p169 G) → (¬p171 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1151 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p171 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1152 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p224 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1153 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p35 G) → (p171 G) → (¬p173 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1154 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p173 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1155 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p225 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1157 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p175 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1158 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p35 G) → (p226 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1164 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1165 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1166 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p36 G) → (¬p181 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1167 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (p181 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1168 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (p224 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1169 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p36 G) → (p181 G) → (¬p183 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1170 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (p183 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1171 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (p225 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1172 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p36 G) → (p183 G) → (¬p185 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1173 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (p185 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1176 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (p187 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1179 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p36 G) → (p189 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1181 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p37 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=5) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1182 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p37 G) → (¬p223 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1183 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p37 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1184 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p37 G) → (¬p193 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1185 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p37 G) → (p193 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1188 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p37 G) → (p195 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p37 G) → (p197 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p37 G) → (p199 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1201 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p38 G) → (¬p205 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1212 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1213 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p39 G) → (p157 G) → (¬p159 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1215 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p228 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1216 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p39 G) → (p159 G) → (¬p161 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1217 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p161 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1218 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p229 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1220 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p163 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1221 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p230 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1224 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p231 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1227 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p232 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p39 G) → (p233 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1230 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p40 G) → (¬p169 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1231 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p169 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1232 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p228 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1233 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p40 G) → (p169 G) → (¬p171 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1234 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p171 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1235 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p229 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1236 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p40 G) → (p171 G) → (¬p173 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1237 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p173 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1238 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p230 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1239 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p40 G) → (p173 G) → (¬p175 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1240 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p175 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1241 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p231 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1243 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p177 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1244 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p40 G) → (p232 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1249 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1250 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p41 G) → (¬p181 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1251 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p181 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1252 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p229 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1253 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p41 G) → (p181 G) → (¬p183 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1254 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p183 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1255 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p230 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1256 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p41 G) → (p183 G) → (¬p185 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1257 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p185 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1258 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p231 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1259 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p41 G) → (p185 G) → (¬p187 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1260 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p187 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1261 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p232 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1263 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p189 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1264 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p41 G) → (p233 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1267 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (¬p228 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1268 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1269 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p42 G) → (¬p193 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1270 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p193 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1271 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p230 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1272 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p42 G) → (p193 G) → (¬p195 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1273 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p195 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1274 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p231 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1275 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p42 G) → (p195 G) → (¬p197 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1276 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p197 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1277 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p232 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1278 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p42 G) → (p197 G) → (¬p199 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1279 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p199 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1282 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p42 G) → (p201 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1287 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p43 G) → (¬p205 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1290 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p43 G) → (p205 G) → (¬p207 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1293 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p43 G) → (p207 G) → (¬p209 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1300 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (¬p169 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1301 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p44 G) → (p169 G) → (¬p171 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1302 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p171 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1303 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p234 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1304 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p44 G) → (p171 G) → (¬p173 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1305 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p173 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1306 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p235 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1307 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p44 G) → (p173 G) → (¬p175 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1308 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p175 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1309 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p236 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1312 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p237 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1315 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p238 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1317 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p44 G) → (p239 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1318 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p45 G) → (¬p181 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1319 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p181 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1320 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p234 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1321 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p45 G) → (p181 G) → (¬p183 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1322 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p183 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1323 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p235 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1324 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p45 G) → (p183 G) → (¬p185 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1325 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p185 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1326 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p236 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1327 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p45 G) → (p185 G) → (¬p187 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1328 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p187 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1329 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p237 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1330 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p45 G) → (p187 G) → (¬p189 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1331 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p189 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1332 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p238 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1333 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p45 G) → (p189 G) → (¬p191 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1335 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p45 G) → (p239 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1337 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1338 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p46 G) → (¬p193 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1339 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p193 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1340 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p235 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1341 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p46 G) → (p193 G) → (¬p195 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1342 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p195 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1343 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p236 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1344 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p46 G) → (p195 G) → (¬p197 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1345 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p197 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1346 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p237 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1347 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p46 G) → (p197 G) → (¬p199 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1348 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p199 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1349 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p238 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1350 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p46 G) → (p199 G) → (¬p201 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1351 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p201 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1352 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p46 G) → (p239 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1353 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p46 G) → (p201 G) → (¬p203 G) → (p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1357 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p47 G) → (¬p205 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1360 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p47 G) → (p205 G) → (¬p207 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1363 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p47 G) → (p207 G) → (¬p209 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1366 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p47 G) → (p209 G) → (¬p211 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1369 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p47 G) → (p211 G) → (¬p213 G) → (p239 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1372 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1375 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p240 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1376 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p48 G) → (p183 G) → (¬p185 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1377 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p185 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1378 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p241 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1379 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p48 G) → (p185 G) → (¬p187 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1380 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p187 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1381 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p242 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1382 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p48 G) → (p187 G) → (¬p189 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1383 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p189 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1384 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p243 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1385 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (¬p48 G) → (p189 G) → (¬p191 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1387 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p244 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1389 {s : Nat} (G : Grid 4 7 s) (cap : s≤16) :
    (p48 G) → (p245 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case04x07K16

