import Case03x10K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x10K17

theorem h1040 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p38 G) → (p187 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1041 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p38 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1042 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p38 G) → (p187 G) → (¬p189 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1044 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p38 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1045 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p38 G) → (p189 G) → (¬p191 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1047 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p38 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1052 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (¬p184 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1053 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p39 G) → (¬p195 G) → (p184 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1054 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (p195 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1055 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (p186 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1056 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p39 G) → (p195 G) → (¬p197 G) → (p186 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1057 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (p197 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1058 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (p188 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1059 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p39 G) → (p197 G) → (¬p199 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1060 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (p199 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1061 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (p190 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1062 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p39 G) → (p199 G) → (¬p201 G) → (p190 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1063 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p39 G) → (p201 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1068 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p40 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1070 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p40 G) → (p205 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1072 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p40 G) → (p205 G) → (¬p207 G) → (p188 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1073 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p40 G) → (p207 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1074 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p40 G) → (p190 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1075 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p40 G) → (p207 G) → (¬p209 G) → (p190 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1076 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p40 G) → (p209 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1083 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p41 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1085 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p41 G) → (p215 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1088 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p41 G) → (p217 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1091 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p41 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=1) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1097 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p42 G) → (¬p190 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1099 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p42 G) → (p225 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1117 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p44 G) → (¬p195 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1119 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p44 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1120 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p44 G) → (p195 G) → (¬p197 G) → (p194 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1122 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p44 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1123 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p44 G) → (p197 G) → (¬p199 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1124 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p44 G) → (p199 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1125 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p44 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1126 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p44 G) → (p199 G) → (¬p201 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1127 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p44 G) → (p201 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1128 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p44 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1133 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1135 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (p205 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1136 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (p196 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1137 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p45 G) → (p205 G) → (¬p207 G) → (p196 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1138 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (p207 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1139 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (p198 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1140 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p45 G) → (p207 G) → (¬p209 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1141 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (p209 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1142 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (p200 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1143 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p45 G) → (p209 G) → (¬p211 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1144 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p45 G) → (p211 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1149 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p46 G) → (¬p196 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1151 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p46 G) → (p215 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1153 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p46 G) → (p215 G) → (¬p217 G) → (p198 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1154 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p46 G) → (p217 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1155 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p46 G) → (p200 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1156 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p46 G) → (p217 G) → (¬p219 G) → (p200 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1157 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p46 G) → (p219 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1164 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p47 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1166 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p47 G) → (p225 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1169 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p47 G) → (p227 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1172 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p47 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1182 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p48 G) → (p235 G) → (¬p237 G) → (p202 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1190 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p49 G) → (p205 G) → (¬p207 G) → (p204 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1192 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p49 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1193 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p49 G) → (p207 G) → (¬p209 G) → (p206 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1194 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p49 G) → (p209 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1195 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p49 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1196 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p49 G) → (p209 G) → (¬p211 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1197 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p49 G) → (p211 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1198 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p49 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1207 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p50 G) → (p215 G) → (¬p217 G) → (p206 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1208 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p50 G) → (p217 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1209 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p50 G) → (p208 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1210 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p50 G) → (p217 G) → (¬p219 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1211 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p50 G) → (p219 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1212 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p50 G) → (p210 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1213 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p50 G) → (p219 G) → (¬p221 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1214 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p50 G) → (p221 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1223 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p51 G) → (p225 G) → (¬p227 G) → (p208 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1226 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p51 G) → (p227 G) → (¬p229 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1238 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p52 G) → (p235 G) → (¬p237 G) → (p210 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1241 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p52 G) → (p237 G) → (¬p239 G) → (p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1250 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p53 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1251 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p53 G) → (p217 G) → (¬p219 G) → (p216 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1253 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p53 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1254 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p53 G) → (p219 G) → (¬p221 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1256 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p53 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1257 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p53 G) → (p221 G) → (¬p223 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1265 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p54 G) → (p225 G) → (¬p227 G) → (p216 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1266 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p54 G) → (p227 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1267 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p54 G) → (p218 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1268 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p54 G) → (p227 G) → (¬p229 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1269 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p54 G) → (p229 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1270 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p54 G) → (p220 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1271 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p54 G) → (p229 G) → (¬p231 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1272 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p54 G) → (p231 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1273 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p54 G) → (p222 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1281 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p55 G) → (p235 G) → (¬p237 G) → (p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1284 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p55 G) → (p237 G) → (¬p239 G) → (p220 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1287 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p55 G) → (p239 G) → (¬p241 G) → (p222 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1295 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p56 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1296 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p56 G) → (p227 G) → (¬p229 G) → (p226 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1298 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p56 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1299 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p56 G) → (p229 G) → (¬p231 G) → (p228 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1301 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p56 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1302 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p56 G) → (p231 G) → (¬p233 G) → (p230 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1304 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p56 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1310 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p57 G) → (p235 G) → (¬p237 G) → (p226 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1313 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p57 G) → (p237 G) → (¬p239 G) → (p228 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1316 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p57 G) → (p239 G) → (¬p241 G) → (p230 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1319 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p57 G) → (p241 G) → (¬p243 G) → (p232 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1324 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p58 G) → (p235 G) → (¬p237 G) → (p234 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1327 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p58 G) → (p237 G) → (¬p239 G) → (p236 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1333 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p58 G) → (p241 G) → (¬p243 G) → (p240 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1336 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p58 G) → (p243 G) → (p242 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=9) (k:=1) (l:=8) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=9) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=8) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1338 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p59 G) → (p152 G) → (¬p155 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1352 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p60 G) → (¬p165 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1355 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p60 G) → (p165 G) → (¬p167 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1369 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p61 G) → (¬p175 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1372 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p61 G) → (p175 G) → (¬p177 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1375 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p61 G) → (p177 G) → (¬p179 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1385 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p62 G) → (¬p185 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1388 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p62 G) → (p185 G) → (¬p187 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1400 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p63 G) → (¬p195 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1403 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p63 G) → (p195 G) → (¬p197 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1414 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p64 G) → (¬p205 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1427 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p65 G) → (¬p215 G) → (p253 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h1456 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p68 G) → (¬p165 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1459 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p68 G) → (p254 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1462 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p68 G) → (p255 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1465 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p68 G) → (p256 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1468 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p68 G) → (p257 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1473 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p69 G) → (p254 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1474 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p69 G) → (p175 G) → (¬p177 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1475 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p69 G) → (p177 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1476 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p69 G) → (p255 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1477 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p69 G) → (p177 G) → (¬p179 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1478 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p69 G) → (p179 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1479 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p69 G) → (p256 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1481 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p69 G) → (p181 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1482 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p69 G) → (p257 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1487 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p70 G) → (¬p254 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1489 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p70 G) → (p185 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1490 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p70 G) → (p255 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1491 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p70 G) → (p185 G) → (¬p187 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1492 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p70 G) → (p187 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1493 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p70 G) → (p256 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1494 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p70 G) → (p187 G) → (¬p189 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1495 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p70 G) → (p189 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1496 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p70 G) → (p257 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1497 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p70 G) → (p189 G) → (¬p191 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1503 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p71 G) → (¬p255 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1504 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p71 G) → (¬p195 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1505 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p71 G) → (p195 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1506 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p71 G) → (p256 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1507 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p71 G) → (p195 G) → (¬p197 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1508 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p71 G) → (p197 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1509 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p71 G) → (p257 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1510 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p71 G) → (p197 G) → (¬p199 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1511 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p71 G) → (p199 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1518 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p72 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1520 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p72 G) → (p205 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1522 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p72 G) → (p205 G) → (¬p207 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1523 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p72 G) → (p207 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1526 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p72 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1532 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p73 G) → (¬p257 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1534 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p73 G) → (p215 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1547 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p74 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h1566 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p76 G) → (p259 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1569 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p76 G) → (p260 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1572 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p76 G) → (p261 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1575 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p76 G) → (p262 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1581 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p77 G) → (p185 G) → (¬p187 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1583 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p77 G) → (p260 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1586 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p77 G) → (p261 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1589 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p77 G) → (p262 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1590 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p77 G) → (p191 G) → (¬p193 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1598 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p78 G) → (p195 G) → (¬p197 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1599 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p78 G) → (p197 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1600 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p78 G) → (p261 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1601 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p78 G) → (p197 G) → (¬p199 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1602 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p78 G) → (p199 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1603 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p78 G) → (p262 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1604 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p78 G) → (p199 G) → (¬p201 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1612 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p79 G) → (p205 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1613 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p79 G) → (p261 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1614 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p79 G) → (p205 G) → (¬p207 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1615 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p79 G) → (p207 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1616 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p79 G) → (p262 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1617 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p79 G) → (p207 G) → (¬p209 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1618 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p79 G) → (p209 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1627 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p80 G) → (p215 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1629 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p80 G) → (p215 G) → (¬p217 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1630 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p80 G) → (p217 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1633 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p80 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1639 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p81 G) → (¬p262 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h1641 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p81 G) → (p225 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1659 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p83 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1662 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p83 G) → (p264 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1665 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p83 G) → (p265 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1668 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p83 G) → (p266 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1671 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p83 G) → (p267 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1677 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p84 G) → (p195 G) → (¬p197 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1679 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p84 G) → (p265 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1680 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p84 G) → (p197 G) → (¬p199 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1681 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p84 G) → (p199 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1682 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p84 G) → (p266 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p84 G) → (p199 G) → (¬p201 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1685 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p84 G) → (p267 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1686 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p84 G) → (p201 G) → (¬p203 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1692 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p85 G) → (p205 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1694 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p85 G) → (p205 G) → (¬p207 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1695 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p85 G) → (p207 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1696 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p85 G) → (p266 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1697 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p85 G) → (p207 G) → (¬p209 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1698 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p85 G) → (p209 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1699 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p85 G) → (p267 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1700 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p85 G) → (p209 G) → (¬p211 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1701 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p85 G) → (p211 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1706 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p86 G) → (¬p265 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1708 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p86 G) → (p215 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1710 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p86 G) → (p215 G) → (¬p217 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1711 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p86 G) → (p217 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1712 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p86 G) → (p267 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1713 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p86 G) → (p217 G) → (¬p219 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1714 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p86 G) → (p219 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1717 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p86 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1723 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p87 G) → (p225 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1725 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p87 G) → (p225 G) → (¬p227 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1726 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p87 G) → (p227 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1729 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p87 G) → (p229 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1739 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p88 G) → (p235 G) → (¬p237 G) → (p268 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=9) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1747 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p89 G) → (p269 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1750 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p89 G) → (p270 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1753 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p89 G) → (p271 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1754 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (¬p89 G) → (p201 G) → (¬p203 G) → (p271 G) → (¬p272 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1756 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p89 G) → (p272 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1758 {s : Nat} (G : Grid 3 10 s) (cap : s≤17) :
    (p89 G) → (p273 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case03x10K17

