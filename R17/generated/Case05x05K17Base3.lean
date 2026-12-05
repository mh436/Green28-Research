import Case05x05K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K17

theorem h939 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (p152 G) → (¬p154 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h940 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p154 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h941 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p153 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h942 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (p154 G) → (¬p156 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h943 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p156 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h944 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p155 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h945 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (p156 G) → (¬p158 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h946 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p158 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h947 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h948 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (p158 G) → (¬p160 G) → (p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h949 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p160 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h950 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p159 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h951 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (p160 G) → (¬p162 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h952 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p162 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h953 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p161 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h954 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (p162 G) → (¬p164 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h955 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p164 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h956 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p163 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h957 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p18 G) → (p164 G) → (¬p166 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h959 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p18 G) → (p165 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h962 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (¬p168 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h965 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (p168 G) → (¬p170 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h968 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (p170 G) → (¬p172 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h971 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (p172 G) → (¬p174 G) → (p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h974 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (p174 G) → (¬p176 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h977 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (p176 G) → (¬p178 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h980 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (p178 G) → (¬p180 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h983 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p19 G) → (p180 G) → (¬p182 G) → (p165 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h985 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (¬p168 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h988 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p168 G) → (¬p170 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h991 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p170 G) → (¬p172 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h994 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p172 G) → (¬p174 G) → (p171 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h997 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p174 G) → (¬p176 G) → (p173 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1000 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p176 G) → (¬p178 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1003 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p178 G) → (¬p180 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1006 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p180 G) → (¬p182 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1009 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p20 G) → (p182 G) → (p181 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1010 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1011 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p21 G) → (p114 G) → (¬p117 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v3

theorem h1012 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p117 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1013 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p191 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1015 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p120 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1016 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p192 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1018 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p123 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1019 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p193 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1021 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p126 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1022 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p194 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1024 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p129 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1025 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p195 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1027 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p132 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1028 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p196 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1031 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p197 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1033 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p21 G) → (p198 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1034 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p22 G) → (¬p136 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1035 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p136 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1036 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p191 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1037 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p22 G) → (p136 G) → (¬p138 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1038 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p138 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1039 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p192 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1040 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p22 G) → (p138 G) → (¬p140 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1041 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p140 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1042 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p193 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1044 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p142 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1045 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p194 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1047 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p144 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1048 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p195 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1050 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p146 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1051 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p196 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1053 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p148 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1054 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p197 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1057 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p22 G) → (p198 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1059 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (¬p191 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1060 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p23 G) → (¬p152 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1061 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p152 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1062 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p192 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1063 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p23 G) → (p152 G) → (¬p154 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1064 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p154 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1065 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p193 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1066 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p23 G) → (p154 G) → (¬p156 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1067 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p156 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1068 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p194 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1070 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p158 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1071 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p195 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1073 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p160 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1074 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p196 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1075 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p23 G) → (p160 G) → (¬p162 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1076 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p162 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1077 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p197 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1079 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p23 G) → (p164 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1085 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p24 G) → (¬p168 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1097 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p24 G) → (p174 G) → (¬p176 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1106 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (¬p136 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1107 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p25 G) → (p136 G) → (¬p138 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1108 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p138 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1109 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p199 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1110 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p25 G) → (p138 G) → (¬p140 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1111 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p140 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1112 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p200 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1113 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p25 G) → (p140 G) → (¬p142 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1114 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p142 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1115 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p201 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1116 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p25 G) → (p142 G) → (¬p144 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1117 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p144 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1118 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p202 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1119 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p25 G) → (p144 G) → (¬p146 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1120 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p146 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1121 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p203 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1122 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p25 G) → (p146 G) → (¬p148 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1123 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p148 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1124 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p204 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1127 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p205 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1129 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p25 G) → (p206 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1130 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (¬p152 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1131 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p152 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1132 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p199 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1133 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (p152 G) → (¬p154 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1134 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p154 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1135 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p200 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1136 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (p154 G) → (¬p156 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1137 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p156 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1138 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p201 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1139 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (p156 G) → (¬p158 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1140 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p158 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1141 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p202 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1142 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (p158 G) → (¬p160 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1143 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p160 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1144 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p203 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1145 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (p160 G) → (¬p162 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1146 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p162 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1147 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p204 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1148 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (p162 G) → (¬p164 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1149 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p164 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1150 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p205 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1151 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p26 G) → (p164 G) → (¬p166 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1152 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p166 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1153 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p26 G) → (p206 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1156 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p27 G) → (¬p168 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1159 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p27 G) → (p168 G) → (¬p170 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1162 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p27 G) → (p170 G) → (¬p172 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1165 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p27 G) → (p172 G) → (¬p174 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1168 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p27 G) → (p174 G) → (¬p176 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1171 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p27 G) → (p176 G) → (¬p178 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1174 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p27 G) → (p178 G) → (¬p180 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1179 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (¬p152 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1180 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p28 G) → (p152 G) → (¬p154 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1181 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p154 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1182 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p207 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1183 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p28 G) → (p154 G) → (¬p156 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1184 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p156 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1185 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p208 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1186 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p28 G) → (p156 G) → (¬p158 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1187 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p158 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1188 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p209 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1189 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p28 G) → (p158 G) → (¬p160 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1190 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p160 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1191 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p210 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1192 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p28 G) → (p160 G) → (¬p162 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1193 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p162 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1194 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p211 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1195 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p28 G) → (p162 G) → (¬p164 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1196 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p164 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1197 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p212 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1198 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p28 G) → (p164 G) → (¬p166 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1200 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p213 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1202 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p28 G) → (p214 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1203 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (¬p168 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1206 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p168 G) → (¬p170 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1209 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p170 G) → (¬p172 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1212 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p172 G) → (¬p174 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1215 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p174 G) → (¬p176 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1218 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p176 G) → (¬p178 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1221 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p178 G) → (¬p180 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1224 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p180 G) → (¬p182 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1227 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p29 G) → (p182 G) → (p214 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1229 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p168 G) → (¬p170 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v3

theorem h1232 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p170 G) → (¬p172 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1235 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p172 G) → (¬p174 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1238 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p174 G) → (¬p176 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1241 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p176 G) → (¬p178 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1244 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p178 G) → (¬p180 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1247 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p180 G) → (¬p182 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1250 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p30 G) → (p182 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1252 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=2) G v0.symm (level_lo (i:=3) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v1

theorem h1253 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (¬p117 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1256 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p231 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1259 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p232 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1261 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p126 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1262 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p233 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1265 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p234 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1268 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p235 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1271 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p236 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1273 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p31 G) → (p237 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1275 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (¬p136 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1276 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p32 G) → (p136 G) → (¬p138 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1277 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p138 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1278 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p231 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1279 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p32 G) → (p138 G) → (¬p140 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1280 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p140 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1281 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p232 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p32 G) → (p140 G) → (¬p142 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1283 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p142 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1284 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p233 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p32 G) → (p142 G) → (¬p144 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1286 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p144 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1287 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p234 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1288 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p32 G) → (p144 G) → (¬p146 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1289 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p146 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1290 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p235 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1291 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p32 G) → (p146 G) → (¬p148 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1293 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p236 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1296 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p237 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1298 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p32 G) → (p238 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1299 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p33 G) → (¬p152 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1300 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p152 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1301 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p231 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1302 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p33 G) → (p152 G) → (¬p154 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1303 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p154 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1304 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p232 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1305 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p33 G) → (p154 G) → (¬p156 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1306 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p156 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1307 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p233 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1308 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p33 G) → (p156 G) → (¬p158 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1309 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p158 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1310 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p234 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1311 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p33 G) → (p158 G) → (¬p160 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1312 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p160 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1313 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p235 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1314 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p33 G) → (p160 G) → (¬p162 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1315 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p162 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1316 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p236 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1317 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p33 G) → (p162 G) → (¬p164 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1318 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p164 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1319 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p237 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1322 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (p33 G) → (p238 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1325 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p34 G) → (¬p168 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1328 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p34 G) → (p168 G) → (¬p170 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1331 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p34 G) → (p170 G) → (¬p172 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1334 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p34 G) → (p172 G) → (¬p174 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1337 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p34 G) → (p174 G) → (¬p176 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1340 {s : Nat} (G : Grid 5 5 s) (cap : s≤17) :
    (¬p34 G) → (p176 G) → (¬p178 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case05x05K17

